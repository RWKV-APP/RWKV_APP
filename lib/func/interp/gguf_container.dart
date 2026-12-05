// Dart imports:
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

/// A minimal reader for GGUF containers (version 2 and 3), used for two
/// things: glitter-interp artifacts (`.giart`, a GGUF container whose
/// `general.architecture` is `glitter-interp`) and the header of the loaded
/// model, to compute its identity (see `gguf_identity.dart`).
///
/// Read-only: it never writes to the file it reads.

/// GGUF metadata value types.
abstract final class GgufType {
  static const int uint8 = 0;
  static const int int8 = 1;
  static const int uint16 = 2;
  static const int int16 = 3;
  static const int uint32 = 4;
  static const int int32 = 5;
  static const int float32 = 6;
  static const int bool_ = 7;
  static const int string = 8;
  static const int array = 9;
  static const int uint64 = 10;
  static const int int64 = 11;
  static const int float64 = 12;
}

/// ggml tensor types: name, block size (elements) and block size (bytes),
/// as in gguf-py's `GGML_QUANT_SIZES`.
abstract final class GgmlType {
  static const Map<int, (String, int, int)> table = {
    0: ("F32", 1, 4),
    1: ("F16", 1, 2),
    2: ("Q4_0", 32, 18),
    3: ("Q4_1", 32, 20),
    6: ("Q5_0", 32, 22),
    7: ("Q5_1", 32, 24),
    8: ("Q8_0", 32, 34),
    9: ("Q8_1", 32, 40),
    10: ("Q2_K", 256, 84),
    11: ("Q3_K", 256, 110),
    12: ("Q4_K", 256, 144),
    13: ("Q5_K", 256, 176),
    14: ("Q6_K", 256, 210),
    15: ("Q8_K", 256, 292),
    16: ("IQ2_XXS", 256, 66),
    17: ("IQ2_XS", 256, 74),
    18: ("IQ3_XXS", 256, 98),
    19: ("IQ1_S", 256, 50),
    20: ("IQ4_NL", 32, 18),
    21: ("IQ3_S", 256, 110),
    22: ("IQ2_S", 256, 82),
    23: ("IQ4_XS", 256, 136),
    24: ("I8", 1, 1),
    25: ("I16", 1, 2),
    26: ("I32", 1, 4),
    27: ("I64", 1, 8),
    28: ("F64", 1, 8),
    29: ("IQ1_M", 256, 56),
    30: ("BF16", 1, 2),
    34: ("TQ1_0", 256, 54),
    35: ("TQ2_0", 256, 66),
    39: ("MXFP4", 32, 17),
  };

  static const int f32 = 0;
  static const int f16 = 1;

  static String name(int type) => table[type]?.$1 ?? "type_$type";
}

/// One metadata value with its GGUF type (floats keep their width, which
/// matters when a value is re-serialized).
final class GgufValue {
  final int type;

  /// For arrays, the element type.
  final int? elementType;

  /// int, double, bool, String, or List of those.
  final Object value;

  const GgufValue(this.type, this.value, {this.elementType});

  String? get asString => value is String ? value as String : null;
  int? get asInt => value is int ? value as int : null;
  double? get asDouble => value is double ? value as double : (value is int ? (value as int).toDouble() : null);
  List<Object>? get asList => value is List ? (value as List).cast<Object>() : null;
}

final class GgufTensorInfo {
  final String name;

  /// ggml `ne` order (fastest-varying dimension first), as gguf-py's `shape`.
  final List<int> dims;
  final int type;

  /// Offset relative to the start of the tensor data section.
  final int offset;

  const GgufTensorInfo({required this.name, required this.dims, required this.type, required this.offset});

  int get elements => dims.fold(1, (int a, int b) => a * b);

  /// Bytes of tensor data (gguf-py `n_bytes`), or null for an unknown type.
  int? get nBytes {
    final (String, int, int)? t = GgmlType.table[type];
    if (t == null) return null;
    return elements * t.$3 ~/ t.$2;
  }
}

final class GgufHeader {
  final int version;
  final Map<String, GgufValue> kv;
  final List<GgufTensorInfo> tensors;
  final int alignment;

  /// Absolute file offset of the tensor data section.
  final int dataOffset;

  const GgufHeader({required this.version, required this.kv, required this.tensors, required this.alignment, required this.dataOffset});

  String? string(String key) => kv[key]?.asString;
  int? integer(String key) => kv[key]?.asInt;

  GgufTensorInfo? tensor(String name) {
    for (final GgufTensorInfo t in tensors) {
      if (t.name == name) return t;
    }
    return null;
  }
}

class GgufFormatException extends FormatException {
  const GgufFormatException(super.message);
}

/// Random access to the bytes being parsed.
abstract interface class GgufSource {
  int get length;
  Uint8List read(int offset, int length);
}

final class GgufBytesSource implements GgufSource {
  final Uint8List bytes;
  const GgufBytesSource(this.bytes);

  @override
  int get length => bytes.length;

  @override
  Uint8List read(int offset, int length) {
    if (offset < 0 || length < 0 || offset + length > bytes.length) {
      throw const GgufFormatException("GGUF: read past the end of the file");
    }
    return Uint8List.sublistView(bytes, offset, offset + length);
  }
}

/// Reads from an open file with a sliding window.
final class GgufFileSource implements GgufSource {
  final RandomAccessFile file;
  @override
  final int length;
  static const int _window = 1 << 20;
  Uint8List _buf = Uint8List(0);
  int _bufStart = 0;

  GgufFileSource(this.file) : length = file.lengthSync();

  @override
  Uint8List read(int offset, int len) {
    if (offset < 0 || len < 0 || offset + len > length) {
      throw const GgufFormatException("GGUF: read past the end of the file");
    }
    if (offset >= _bufStart && offset + len <= _bufStart + _buf.length) {
      return Uint8List.sublistView(_buf, offset - _bufStart, offset - _bufStart + len);
    }
    final int want = len > _window ? len : _window;
    file.setPositionSync(offset);
    _buf = file.readSync(want > length - offset ? length - offset : want);
    _bufStart = offset;
    if (_buf.length < len) throw const GgufFormatException("GGUF: short read");
    return Uint8List.sublistView(_buf, 0, len);
  }
}

class _Cursor {
  final GgufSource src;
  int pos = 0;
  _Cursor(this.src);

  ByteData _take(int n) {
    final Uint8List b = src.read(pos, n);
    pos += n;
    return ByteData.sublistView(b);
  }

  int u8() => _take(1).getUint8(0);
  int i8() => _take(1).getInt8(0);
  int u16() => _take(2).getUint16(0, Endian.little);
  int i16() => _take(2).getInt16(0, Endian.little);
  int u32() => _take(4).getUint32(0, Endian.little);
  int i32() => _take(4).getInt32(0, Endian.little);
  int u64() {
    final ByteData d = _take(8);
    final int lo = d.getUint32(0, Endian.little), hi = d.getUint32(4, Endian.little);
    if (hi >= 0x80000000) throw const GgufFormatException("GGUF: 64-bit value out of range");
    return hi * 0x100000000 + lo;
  }

  int i64() => _take(8).getInt64(0, Endian.little);
  double f32() => _take(4).getFloat32(0, Endian.little);
  double f64() => _take(8).getFloat64(0, Endian.little);

  String str() {
    final int n = u64();
    if (n > 1 << 26) throw const GgufFormatException("GGUF: string too long");
    final Uint8List b = src.read(pos, n);
    pos += n;
    return utf8.decode(b, allowMalformed: true);
  }

  /// Raw bytes of a string value (for hashing token lists byte-exactly).
  Uint8List strBytes() {
    final int n = u64();
    if (n > 1 << 26) throw const GgufFormatException("GGUF: string too long");
    final Uint8List b = Uint8List.fromList(src.read(pos, n));
    pos += n;
    return b;
  }

  Object scalar(int type) => switch (type) {
    GgufType.uint8 => u8(),
    GgufType.int8 => i8(),
    GgufType.uint16 => u16(),
    GgufType.int16 => i16(),
    GgufType.uint32 => u32(),
    GgufType.int32 => i32(),
    GgufType.float32 => f32(),
    GgufType.bool_ => u8() != 0,
    GgufType.string => str(),
    GgufType.uint64 => u64(),
    GgufType.int64 => i64(),
    GgufType.float64 => f64(),
    _ => throw GgufFormatException("GGUF: unknown value type $type"),
  };
}

/// Parses the header. With [rawArrays], arrays of strings named there are
/// also returned as raw bytes in [rawStringArrays] (for byte-exact hashing).
GgufHeader parseGgufHeader(GgufSource src, {Set<String> rawArrays = const {}, Map<String, List<Uint8List>>? rawStringArrays}) {
  final _Cursor c = _Cursor(src);
  if (src.length < 24) throw const GgufFormatException("Not a GGUF file (too short)");
  final int magic = c.u32();
  if (magic != 0x46554747) throw const GgufFormatException("Not a GGUF file (bad magic)");
  final int version = c.u32();
  if (version < 2 || version > 3) throw GgufFormatException("Unsupported GGUF version $version");
  final int nTensors = c.u64();
  final int nKv = c.u64();
  if (nTensors > 1 << 20 || nKv > 1 << 20) throw const GgufFormatException("GGUF: implausible header counts");
  final Map<String, GgufValue> kv = {};
  for (int i = 0; i < nKv; i++) {
    final String key = c.str();
    final int type = c.u32();
    if (type == GgufType.array) {
      final int et = c.u32();
      final int n = c.u64();
      if (n > 1 << 24) throw const GgufFormatException("GGUF: array too long");
      if (et == GgufType.string && rawArrays.contains(key) && rawStringArrays != null) {
        final List<Uint8List> raw = [for (int j = 0; j < n; j++) c.strBytes()];
        rawStringArrays[key] = raw;
        kv[key] = GgufValue(type, List<Object>.filled(0, 0), elementType: et);
        continue;
      }
      if (et == GgufType.array) throw const GgufFormatException("GGUF: nested arrays are not supported");
      final List<Object> list = [for (int j = 0; j < n; j++) c.scalar(et)];
      kv[key] = GgufValue(type, list, elementType: et);
    } else {
      kv[key] = GgufValue(type, c.scalar(type));
    }
  }
  final List<GgufTensorInfo> tensors = [];
  for (int i = 0; i < nTensors; i++) {
    final String name = c.str();
    final int nd = c.u32();
    if (nd > 8) throw const GgufFormatException("GGUF: too many tensor dimensions");
    final List<int> dims = [for (int j = 0; j < nd; j++) c.u64()];
    final int type = c.u32();
    final int offset = c.u64();
    tensors.add(GgufTensorInfo(name: name, dims: dims, type: type, offset: offset));
  }
  final int alignment = kv["general.alignment"]?.asInt ?? 32;
  if (alignment <= 0) throw const GgufFormatException("GGUF: bad alignment");
  final int pad = (alignment - c.pos % alignment) % alignment;
  final int dataOffset = c.pos + pad;
  for (final GgufTensorInfo t in tensors) {
    final int? n = t.nBytes;
    if (n != null && dataOffset + t.offset + n > src.length) {
      throw GgufFormatException("GGUF: tensor ${t.name} runs past the end of the file");
    }
  }
  return GgufHeader(version: version, kv: kv, tensors: tensors, alignment: alignment, dataOffset: dataOffset);
}

/// IEEE half to double.
double halfToDouble(int h) {
  final int s = (h >> 15) & 1, e = (h >> 10) & 0x1f, m = h & 0x3ff;
  double v;
  if (e == 0) {
    v = m / 1024.0 * 6.103515625e-05; // subnormal: m * 2^-24
  } else if (e == 31) {
    v = m == 0 ? double.infinity : double.nan;
  } else {
    v = (1 + m / 1024.0) * _pow2(e - 15);
  }
  return s == 1 ? -v : v;
}

double _pow2(int e) {
  double r = 1;
  if (e >= 0) {
    for (int i = 0; i < e; i++) {
      r *= 2;
    }
  } else {
    for (int i = 0; i < -e; i++) {
      r /= 2;
    }
  }
  return r;
}

final Float64List _halfTable = () {
  final Float64List t = Float64List(65536);
  for (int i = 0; i < 65536; i++) {
    t[i] = halfToDouble(i);
  }
  return t;
}();

/// A tensor's values as float32 (F32 and F16 only).
Float32List readTensorF32(GgufSource src, GgufHeader h, GgufTensorInfo t) {
  final int n = t.elements;
  final Uint8List raw = src.read(h.dataOffset + t.offset, t.nBytes ?? 0);
  final ByteData d = ByteData.sublistView(raw);
  final Float32List out = Float32List(n);
  if (t.type == GgmlType.f32) {
    for (int i = 0; i < n; i++) {
      out[i] = d.getFloat32(i * 4, Endian.little);
    }
  } else if (t.type == GgmlType.f16) {
    for (int i = 0; i < n; i++) {
      out[i] = _halfTable[d.getUint16(i * 2, Endian.little)];
    }
  } else {
    throw GgufFormatException("Tensor ${t.name} is ${GgmlType.name(t.type)}; only F32 and F16 are supported");
  }
  return out;
}
