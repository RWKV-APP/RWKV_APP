// Dart imports:
import 'dart:ffi';
import 'dart:io';
import 'dart:typed_data';

/// Binding to the token probability inspector's C functions in Glitter's
/// own `librwkv_mobile.so` (`tools/logi/glitter_probe.h`). The adapter loads
/// the same library in its isolate; `dlopen` returns the same handle, so the
/// switch and ring buffer are shared within the process.
///
/// Everything returns a safe default when the library or a symbol is
/// missing (other platforms, an upstream library without the patch).
final class TokenProbeNative {
  TokenProbeNative._(
    this._setConfig,
    this._latestSeq,
    this._fetch,
    this.abiVersion,
    this._malloc,
    this._free, [
    this._setResidLayer,
    this._fetchResid,
  ]);

  final int Function(int, int) _setConfig;
  final int Function() _latestSeq;
  final int Function(int, Pointer<Uint8>, int) _fetch;
  final int abiVersion;
  final Pointer<Void> Function(int) _malloc;
  final void Function(Pointer<Void>) _free;

  /// Residual capture (SAE viewer); null in libraries built before it.
  final int Function(int)? _setResidLayer;
  final int Function(int, Pointer<Uint8>, int)? _fetchResid;

  static TokenProbeNative? _instance;
  static bool _tried = false;

  /// The native library was already opened (nothing is loaded by asking).
  static bool get isLoaded => _instance != null;

  /// Null when the native side has no inspector.
  static TokenProbeNative? get instance {
    if (_tried) return _instance;
    _tried = true;
    try {
      if (!Platform.isAndroid) return null;
      final DynamicLibrary lib = DynamicLibrary.open("librwkv_mobile.so");
      final int abi = lib.lookupFunction<Int32 Function(), int Function()>("glitter_probe_abi_version")();
      int Function(int)? setResid;
      int Function(int, Pointer<Uint8>, int)? fetchResid;
      if (lib.providesSymbol("glitter_probe_set_resid_layer") && lib.providesSymbol("glitter_probe_fetch_resid")) {
        setResid = lib.lookupFunction<Int32 Function(Int32), int Function(int)>("glitter_probe_set_resid_layer");
        fetchResid = lib.lookupFunction<Int64 Function(Int64, Pointer<Uint8>, Int64), int Function(int, Pointer<Uint8>, int)>(
          "glitter_probe_fetch_resid",
        );
      }
      _instance = TokenProbeNative._(
        lib.lookupFunction<Int32 Function(Int32, Int32), int Function(int, int)>("glitter_probe_set_config"),
        lib.lookupFunction<Int64 Function(), int Function()>("glitter_probe_latest_seq"),
        lib.lookupFunction<Int64 Function(Int64, Pointer<Uint8>, Int64), int Function(int, Pointer<Uint8>, int)>("glitter_probe_fetch"),
        abi,
        DynamicLibrary.process().lookupFunction<Pointer<Void> Function(IntPtr), Pointer<Void> Function(int)>("malloc"),
        DynamicLibrary.process().lookupFunction<Void Function(Pointer<Void>), void Function(Pointer<Void>)>("free"),
        setResid,
        fetchResid,
      );
    } catch (_) {
      _instance = null;
    }
    return _instance;
  }

  void setConfig({required bool enabled, required int topK}) => _setConfig(enabled ? 1 : 0, topK);

  /// Sequence number of the newest capture (0 = none).
  int latestSeq() => _latestSeq();

  /// This library can copy the residual stream for the SAE viewer.
  bool get hasResidCapture => _setResidLayer != null && _fetchResid != null;

  /// Block whose output residual is captured for new replies; -1 turns it off.
  void setResidLayer(int layer) => _setResidLayer?.call(layer);

  /// The residual blob of capture [seq]: null when gone, unsupported, or when
  /// residual capture was off for that call.
  Uint8List? fetchResid(int seq) {
    final int Function(int, Pointer<Uint8>, int)? f = _fetchResid;
    if (f == null) return null;
    return _read((Pointer<Uint8> buf, int cap) => f(seq, buf, cap));
  }

  /// The capture's blob, or null when it is no longer in the ring buffer.
  Uint8List? fetch(int seq) => _read((Pointer<Uint8> buf, int cap) => _fetch(seq, buf, cap));

  Uint8List? _read(int Function(Pointer<Uint8>, int) call) {
    for (int attempt = 0; attempt < 3; attempt++) {
      final int need = call(nullptr, 0);
      if (need < 0) return null;
      final Pointer<Uint8> buf = _malloc(need == 0 ? 1 : need).cast<Uint8>();
      if (buf == nullptr) return null;
      try {
        final int got = call(buf, need);
        if (got < 0) return null;
        // The capture may have grown between the two calls (still generating); retry.
        if (got == need) return Uint8List.fromList(buf.asTypedList(need));
      } finally {
        _free(buf.cast<Void>());
      }
    }
    return null;
  }
}
