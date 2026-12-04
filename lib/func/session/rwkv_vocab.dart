// Dart imports:
import 'dart:convert';
import 'dart:typed_data';

/// Decoder for the RWKV World vocabulary file the native runtime loads as its
/// tokenizer (`assets/config/chat/rwkv_vocab_v20230424.txt`, one
/// `<id> <python literal> <byte length>` per line).
///
/// Used only by session exports, to turn the native token trace back into
/// text and check it against the evaluated prompt. It never encodes.
final class RwkvVocab {
  final Map<int, Uint8List> _bytes;

  RwkvVocab._(this._bytes);

  int get length => _bytes.length;

  Uint8List? bytesOf(int id) => _bytes[id];

  /// Parses the vocabulary. Throws [FormatException] on a line whose decoded
  /// byte length does not match its declared length.
  static RwkvVocab parse(String source) {
    final Map<int, Uint8List> out = {};
    for (final String rawLine in const LineSplitter().convert(source)) {
      final String line = rawLine.trimRight();
      if (line.isEmpty) continue;
      final int first = line.indexOf(" ");
      final int last = line.lastIndexOf(" ");
      if (first <= 0 || last <= first) throw FormatException("bad vocab line", line);
      final int id = int.parse(line.substring(0, first));
      final int declared = int.parse(line.substring(last + 1));
      final Uint8List bytes = _literalBytes(line.substring(first + 1, last));
      if (bytes.length != declared) throw FormatException("vocab length mismatch for $id", line);
      out[id] = bytes;
    }
    return RwkvVocab._(out);
  }

  /// Concatenated bytes of [ids], decoded as UTF-8. Unknown IDs (such as 0,
  /// the end-of-text token) contribute nothing and are reported.
  ({String text, List<int> unknownIds}) decode(List<int> ids) {
    final BytesBuilder b = BytesBuilder(copy: false);
    final List<int> unknown = [];
    for (final int id in ids) {
      final Uint8List? t = _bytes[id];
      if (t == null) {
        unknown.add(id);
        continue;
      }
      b.add(t);
    }
    return (text: utf8.decode(b.takeBytes(), allowMalformed: true), unknownIds: unknown);
  }
}

Uint8List _literalBytes(String literal) {
  bool isBytes = false;
  String s = literal;
  if (s.startsWith("b'") || s.startsWith('b"')) {
    isBytes = true;
    s = s.substring(1);
  }
  if (s.length < 2 || s[0] != s[s.length - 1] || (s[0] != "'" && s[0] != '"')) {
    throw FormatException("bad literal", literal);
  }
  final String body = s.substring(1, s.length - 1);
  final BytesBuilder out = BytesBuilder(copy: false);
  void addCodePoint(int cp) {
    if (isBytes) {
      if (cp > 0xff) throw FormatException("non-byte in bytes literal", literal);
      out.addByte(cp);
    } else {
      out.add(utf8.encode(String.fromCharCode(cp)));
    }
  }

  int i = 0;
  final List<int> runes = body.runes.toList();
  while (i < runes.length) {
    final int c = runes[i];
    if (c != 0x5c) {
      addCodePoint(c);
      i++;
      continue;
    }
    if (i + 1 >= runes.length) throw FormatException("dangling escape", literal);
    final String e = String.fromCharCode(runes[i + 1]);
    int hex(int n) {
      final String h = String.fromCharCodes(runes.sublist(i + 2, i + 2 + n));
      return int.parse(h, radix: 16);
    }

    switch (e) {
      case "\\":
        addCodePoint(0x5c);
        i += 2;
      case "'":
        addCodePoint(0x27);
        i += 2;
      case '"':
        addCodePoint(0x22);
        i += 2;
      case "n":
        addCodePoint(0x0a);
        i += 2;
      case "r":
        addCodePoint(0x0d);
        i += 2;
      case "t":
        addCodePoint(0x09);
        i += 2;
      case "a":
        addCodePoint(0x07);
        i += 2;
      case "b":
        addCodePoint(0x08);
        i += 2;
      case "f":
        addCodePoint(0x0c);
        i += 2;
      case "v":
        addCodePoint(0x0b);
        i += 2;
      case "0":
        addCodePoint(0);
        i += 2;
      case "x":
        addCodePoint(hex(2));
        i += 4;
      case "u":
        addCodePoint(hex(4));
        i += 6;
      case "U":
        addCodePoint(hex(8));
        i += 10;
      default:
        throw FormatException("unknown escape \\$e", literal);
    }
  }
  return out.takeBytes();
}
