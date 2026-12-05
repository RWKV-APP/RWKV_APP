part of 'p.dart';

/// How far the loaded model's identity is.
enum InterpModelState {
  /// No local model, or a remote runtime.
  none,

  /// The loaded model isn't a GGUF (the residual capture is llama.cpp only).
  notGguf,

  /// Fingerprint being computed in the background.
  hashing,
  ready,
  failed,
}

/// SAE feature viewer (schema 1.2): imported `.giart` artifacts, the loaded
/// model's identity, and the residual capture switch.
///
/// Artifacts and their example snippets are copied into app storage
/// (`<support>/interp/`). Model files are only ever read. The capture is off
/// by default, is a pure copy inside the runtime and never changes compute.
class _Interp {
  InterpLibrary? _library;

  late final ready = qs(false);

  /// Residual capture for new replies (needs token probability capture).
  late final captureEnabled = qs(false);

  /// Layer the runtime copies (l_out-N), or -1 while capture is off.
  late final captureLayer = qs(-1);

  late final artifacts = qs<List<InterpArtifact>>(const []);
  late final transferredOptIn = qs<Set<String>>(const {});
  late final importing = qs(false);

  /// Assistant message IDs with a stored residual capture.
  late final residMessages = qs<Set<int>>(const {});

  late final modelState = qs(InterpModelState.none);
  late final modelIdentity = qs<GgufIdentity?>(null);

  /// Basename of the loaded model file (display only).
  late final modelFileName = qs<String?>(null);

  /// identityCacheKey of the loaded model file.
  String? _modelKey;
  int _identityRun = 0;

  final Map<String, Sae> _saes = {};
  final Map<String, InterpExamples?> _examples = {};
}

extension _$Interp on _Interp {
  Future<void> _init() async {
    final Directory support = await getApplicationSupportDirectory();
    final InterpLibrary lib = InterpLibrary(Directory(join(support.path, "interp")));
    await lib.load();
    _library = lib;
    captureEnabled.q = lib.index.captureEnabled;
    transferredOptIn.q = {...lib.index.transferredOptIn};
    artifacts.q = await lib.list();
    _applyCapture();
    ready.q = true;
    P.rwkvModel.latest.lv(_refreshModelIdentity, fireImmediately: true);
    unawaited(_loadResidMessages());
  }

  Future<void> _loadResidMessages() async {
    for (int i = 0; i < 50 && P.session._db == null; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
    final SessionDatabase? db = P.session._db;
    if (db != null) residMessages.q = await db.messagesWithResid();
  }

  /// The layer new captures copy: the newest artifact's site, else 6.
  int get _wantedLayer {
    for (final InterpArtifact a in artifacts.q) {
      final int? l = a.info.siteLayer;
      if (l != null) return l;
    }
    return 6;
  }

  void _applyCapture() {
    final bool on = captureEnabled.q && P.session.tokenProbeEnabled.q && P.session.recordingEnabled.q;
    captureLayer.q = on ? _wantedLayer : -1;
    if (!captureEnabled.q && !TokenProbeNative.isLoaded) return;
    TokenProbeNative.instance?.setResidLayer(captureLayer.q);
  }

  Future<void> _refreshModelIdentity() async {
    final int run = ++_identityRun;
    final FileInfo? info = P.rwkvModel.latest.q;
    if (info == null || P.albatrossRuntime.enabled.q) {
      _setModel(InterpModelState.none, null, null, null);
      return;
    }
    final String? path = P.journal._modelPath(info);
    if (path == null || !path.toLowerCase().endsWith(".gguf")) {
      _setModel(InterpModelState.notGguf, null, null, path == null ? null : basename(path));
      return;
    }
    final ({int size, int mtimeMs})? stamp = await fileStamp(path);
    if (run != _identityRun) return;
    if (stamp == null) {
      _setModel(InterpModelState.failed, null, null, basename(path));
      return;
    }
    final String key = identityCacheKey(path, stamp.size, stamp.mtimeMs);
    final GgufIdentity? cached = _library?.index.identities[key];
    if (cached != null) {
      _setModel(InterpModelState.ready, cached, key, basename(path));
      return;
    }
    _setModel(InterpModelState.hashing, null, key, basename(path));
    try {
      final GgufIdentity id = await ggufIdentityOfFile(path);
      final InterpLibrary? lib = _library;
      if (lib != null) {
        lib.index.identities[key] = id;
        await lib.save();
      }
      if (run != _identityRun) return;
      _setModel(InterpModelState.ready, id, key, basename(path));
    } catch (e) {
      qqe("interp: model fingerprint failed: $e");
      if (run == _identityRun) _setModel(InterpModelState.failed, null, key, basename(path));
    }
  }

  void _setModel(InterpModelState state, GgufIdentity? id, String? key, String? fileName) {
    modelState.q = state;
    modelIdentity.q = id;
    modelFileName.q = fileName;
    _modelKey = key;
  }

  /// Recorded with every capture: which model file it came from and, when
  /// known by then, that file's identity.
  Map<String, Object?> _captureModelIdentity() => {
    "state": modelState.q.name,
    "file_name": modelFileName.q,
    "cache_key": _modelKey,
    "identity": modelIdentity.q?.toJson(),
  };

  Future<Sae> _sae(InterpArtifact a) async {
    final Sae? have = _saes[a.sha256];
    if (have != null) return have;
    final Sae sae = await Isolate.run(() => Sae.load(File(a.path).readAsBytesSync()));
    _saes[a.sha256] = sae;
    return sae;
  }
}

/// Public methods
extension $Interp on _Interp {
  Map<String, GgufIdentity> get identityCache => _library?.index.identities ?? const {};

  /// Switches the residual capture. Turning it on also turns on token
  /// probability capture, which it rides on.
  Future<void> setCaptureEnabled(bool value) async {
    if (value) {
      final TokenProbeNative? native = TokenProbeNative.instance;
      if (native == null || !native.hasResidCapture) {
        Alert.info(InterpStrings.captureUnavailable);
        return;
      }
      if (!P.session.recordingEnabled.q) await P.session.setRecordingEnabled(true);
      if (!P.session.tokenProbeEnabled.q) await P.session.setTokenProbeEnabled(true);
    }
    captureEnabled.q = value;
    final InterpLibrary? lib = _library;
    if (lib != null) {
      lib.index.captureEnabled = value;
      await lib.save();
    }
    _applyCapture();
  }

  /// Called by the session store when recording or token capture changes.
  void syncCapture() => _applyCapture();

  Future<void> setTransferredOptIn(String sha, bool value) async {
    final Set<String> next = {...transferredOptIn.q};
    value ? next.add(sha) : next.remove(sha);
    transferredOptIn.q = next;
    final InterpLibrary? lib = _library;
    if (lib == null) return;
    lib.index.transferredOptIn
      ..clear()
      ..addAll(next);
    await lib.save();
  }

  /// Picks `.giart` and `.giart-examples` files with the system file picker
  /// (Storage Access Framework on Android) and copies them into app storage.
  Future<void> pickAndImport() async {
    final InterpLibrary? lib = _library;
    if (lib == null || importing.q) return;
    // Any type: Android has no MIME type for these extensions; the files are checked by content.
    final file_picker.FilePickerResult? result = await file_picker.FilePicker.pickFiles(allowMultiple: true);
    if (result == null || result.files.isEmpty) return;
    importing.q = true;
    final List<String> done = [];
    final List<String> failed = [];
    try {
      for (final file_picker.PlatformFile f in result.files) {
        final String? path = f.path;
        if (path == null) {
          failed.add("${f.name}: the file could not be read");
          continue;
        }
        try {
          done.add(await lib.importFile(path, f.name, nowMs: DateTime.now().millisecondsSinceEpoch));
        } on FormatException catch (e) {
          failed.add("${f.name}: ${e.message}");
        } catch (e) {
          qqe("interp: import failed: $e");
          failed.add("${f.name}: import failed");
        }
      }
      _examples.clear();
      artifacts.q = await lib.list();
      _applyCapture();
    } finally {
      importing.q = false;
    }
    if (failed.isNotEmpty) {
      Alert.error([...done, ...failed].join("\n"));
    } else if (done.isNotEmpty) {
      Alert.success(done.join("\n"));
    }
  }

  Future<void> deleteArtifact(InterpArtifact a) async {
    final InterpLibrary? lib = _library;
    if (lib == null) return;
    await lib.delete(a.sha256);
    _saes.remove(a.sha256);
    _examples.remove(a.sha256);
    transferredOptIn.q = {...lib.index.transferredOptIn};
    artifacts.q = await lib.list();
    _applyCapture();
  }

  GiartVerdict verdictForLoadedModel(InterpArtifact a) => classifyGiart(a.info, modelIdentity.q);

  Future<Sae> loadSae(InterpArtifact a) => _sae(a);

  Future<InterpExamples?> loadExamples(InterpArtifact a) async {
    if (_examples.containsKey(a.sha256)) return _examples[a.sha256];
    final String? p = a.examplesPath;
    InterpExamples? ex;
    if (p != null) {
      try {
        final InterpExamples parsed = await Isolate.run(() => InterpExamples.parse(File(p).readAsBytesSync()));
        ex = parsed.giartSha256 == a.sha256 ? parsed : null;
      } catch (e) {
        qqe("interp: examples unreadable: $e");
        ex = null;
      }
    }
    _examples[a.sha256] = ex;
    return ex;
  }

  Future<void> showArtifactsScreen(BuildContext context) async {
    await Navigator.of(context).push(MaterialPageRoute<void>(builder: (BuildContext _) => const InterpArtifactsPage()));
  }

  Future<void> showFeatureSheet(BuildContext context, Message msg) async {
    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: TokenProbeColors.of(context).sheet,
      builder: (BuildContext _) => SaeFeatureSheet(messageId: msg.id),
    );
  }
}
