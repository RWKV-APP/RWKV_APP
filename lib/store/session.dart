part of 'p.dart';

/// Where an export goes.
enum SessionExportTarget { share, folder }

/// What to export.
enum SessionExportKind { markdown, json, debugTrace, bundle, allSessions }

/// Session recording and research exports (`glitter.session/1.0`).
///
/// Local only and optional: recording can be switched off in the export
/// sheet. Data lives in `glitter_sessions.sqlite`; the chat database and the
/// journal are not changed. See docs/SESSION_EXPORT_SCHEMA.md.
class _Session {
  SessionDatabase? _db;
  SessionService? _service;
  Future<void> _queue = Future<void>.value();
  Future<RwkvVocab?>? _vocab;

  /// Response message IDs with a request recorded in this app run.
  final Set<int> _recorded = <int>{};

  late final ready = qs(false);

  /// Record session data for new requests. On by default; off stops new
  /// records only (existing ones stay until their conversation is deleted).
  late final recordingEnabled = qs(true);
  late final exporting = qs(false);
  late final exportTarget = qs(SessionExportTarget.share);

  /// Session of the open conversation, if it has one yet.
  late final currentSessionId = qs<String?>(null);
  late final currentSegmentCount = qs(0);
  late final currentRequestCount = qs(0);

  /// Token probability inspector (schema 1.1). Off by default; needs session
  /// recording. The native library is not touched until it is switched on.
  late final tokenProbeEnabled = qs(false);
  late final tokenProbeTopK = qs(kProbeDefaultTopK);

  /// Assistant message IDs with at least one stored capture.
  late final probeMessages = qs<Set<int>>(const {});

  /// Native capture sequence number seen when each response was sent.
  final Map<int, int> _probeSeqAtSend = {};
}

extension _$Session on _Session {
  Future<void> _init() async {
    final SessionDatabase db = SessionDatabase();
    _db = db;
    _service = SessionService(db);
    recordingEnabled.q = (await db.meta("recording_enabled")) != "false";
    tokenProbeTopK.q = (int.tryParse(await db.meta("token_probe_top_k") ?? "") ?? kProbeDefaultTopK).clamp(1, kProbeMaxTopK);
    tokenProbeEnabled.q = (await db.meta("token_probe_enabled")) == "true";
    if (tokenProbeEnabled.q) _applyProbeConfig();
    P.interp.syncCapture();
    probeMessages.q = await db.messagesWithTokenProbes();
    ready.q = true;
    P.conversation.currentCreatedAtUS.lv(_refreshCurrent, fireImmediately: true);
  }

  Future<void> _close() async {
    final SessionDatabase? db = _db;
    if (db == null) return;
    await _queue;
    _db = null;
    _service = null;
    ready.q = false;
    await db.close();
  }

  /// Runs session writes one after another, so a completion never overtakes
  /// the request it completes. Failures are logged and never reach the chat.
  void _enqueue(Future<void> Function() job) {
    _queue = _queue.then((_) => job()).catchError((Object e) {
      qqe("session: $e");
    });
  }

  int get _conversationId => P.msg.msgNode.q.createAtInUS;

  /// The native inspector while capture is on, else null.
  TokenProbeNative? get _probe => tokenProbeEnabled.q && recordingEnabled.q ? TokenProbeNative.instance : null;

  void _applyProbeConfig() {
    final TokenProbeNative? native = TokenProbeNative.instance;
    if (native == null) return;
    native.setConfig(enabled: tokenProbeEnabled.q && recordingEnabled.q, topK: tokenProbeTopK.q);
  }

  /// Reads this response's capture from the native ring buffer: the first
  /// capture started after [seqBefore] (taken when the request was sent).
  Future<({Uint8List? blob, String? reason, Map<String, Object?> meta, Uint8List? resid})> _fetchProbe(int? seqBefore) async {
    final TokenProbeNative? native = TokenProbeNative.instance;
    if (native == null) {
      return (
        blob: null,
        reason: "this build's native library has no token probability inspector",
        meta: const <String, Object?>{},
        resid: null,
      );
    }
    if (seqBefore == null) {
      return (blob: null, reason: "capture was switched on after this request was sent", meta: const <String, Object?>{}, resid: null);
    }
    final int target = seqBefore + 1;
    for (int attempt = 0; attempt < 30; attempt++) {
      final int latest = native.latestSeq();
      if (latest >= target) {
        final Uint8List? blob = native.fetch(target);
        if (blob == null) {
          return (blob: null, reason: "the runtime no longer held this request's capture", meta: const <String, Object?>{}, resid: null);
        }
        final TokenProbeCapture c = TokenProbeCapture.parse(blob);
        if (c.status != ProbeStatus.inProgress) {
          // The residual rows of the same call, when SAE capture was on (null otherwise).
          final Uint8List? resid = native.hasResidCapture ? native.fetchResid(target) : null;
          return (
            blob: blob,
            reason: null,
            meta: <String, Object?>{
              "native_seq": c.seq,
              "native_seq_at_send": seqBefore,
              "native_latest_seq_at_read": latest,
              "resid_capture_requested": P.interp.captureLayer.q >= 0,
              if (resid != null) "model_identity": P.interp._captureModelIdentity(),
            },
            resid: resid,
          );
        }
      }
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
    return (blob: null, reason: "the runtime made no finished capture for this request", meta: const <String, Object?>{}, resid: null);
  }

  Future<void> _refreshCurrent() async {
    final SessionService? service = _service;
    if (service == null) return;
    try {
      final SessionData? data = await service.load(_conversationId);
      currentSessionId.q = data?.session.sessionId;
      currentSegmentCount.q = data?.segments.length ?? 0;
      currentRequestCount.q = data?.requests.length ?? 0;
    } catch (e) {
      qqe("session: refresh failed: $e");
    }
  }

  /// Called right before the chat sends [history] to the runtime.
  void _recordRequest({
    required RequestKind kind,
    required int? responseMessageId,
    required List<String>? history,
    required int batchSize,
    bool multiRoute = false,
  }) {
    if (!recordingEnabled.q || _service == null) return;
    final int conversationId = _conversationId;
    final int nowMs = DateTime.now().millisecondsSinceEpoch;
    final List<Message> before = [
      for (final Message m in P.msg.list.q)
        if (m.id != responseMessageId && m.type == MessageType.text) m,
    ];
    final List<int?>? ids = history == null
        ? null
        : before.length == history.length
        ? [for (final Message m in before) m.id]
        : List<int?>.filled(history.length, null);
    final String rawPrompt = P.journal._currentRawPrompt();
    final Map<String, Object?> sampling = P.journal._currentSampling();
    final bool webSearch = P.chat.webSearchMode.q != WebSearchMode.off;
    final bool remote = P.albatrossRuntime.enabled.q;
    final int epoch = P.journal._stateEpoch;
    final String build = P.app.buildNumber.q;
    final List<String>? input = history == null ? null : List<String>.unmodifiable(history);
    if (responseMessageId != null) _recorded.add(responseMessageId);
    final TokenProbeNative? probe = _probe;
    if (probe != null && responseMessageId != null && !remote && batchSize == 1 && !multiRoute) {
      _probeSeqAtSend[responseMessageId] = probe.latestSeq();
    }
    _enqueue(() async {
      final SessionService? service = _service;
      if (service == null) return;
      final Map<String, Object?> info = await P.journal._currentModelInfo();
      final ModelIdentity model = ModelIdentity.fromModelInfo(info);
      final RequestRecord record = await service.recordRequest(
        conversationId: conversationId,
        kind: kind,
        responseMessageId: responseMessageId,
        model: model,
        systemPrompt: rawPrompt,
        sampling: sampling,
        payload: buildRequestPayload(
          modelInput: input,
          modelInputMessageIds: ids,
          rawPrompt: rawPrompt,
          sampling: sampling,
          model: model,
          batchSize: batchSize,
          multiRoute: multiRoute,
          webSearch: webSearch,
          remoteRuntime: remote,
          stateEpoch: epoch,
          appBuild: build,
        ),
        nowMs: nowMs,
        appBuild: build,
      );
      if (model.hashable) P.journal._ensureModelHash(info);
      if (record.conversationId == _conversationId) await _refreshCurrent();
    });
  }

  /// Called when a response has its final text.
  void _noteCompleted({
    required int messageId,
    required RequestStatus status,
    required String responseText,
    double? prefillSpeed,
    double? decodeSpeed,
    double? peakDecodeSpeed,
  }) {
    if (!recordingEnabled.q || _service == null) return;
    if (!_recorded.contains(messageId)) return;
    final int nowMs = DateTime.now().millisecondsSinceEpoch;
    final int epoch = P.journal._stateEpoch;
    final bool remote = P.albatrossRuntime.enabled.q;
    final bool batch = effectiveBatchFor(P.msg.pool.q[messageId]);
    // Ask for the native trace now, before the next request can replace it.
    final Future<String>? stateInfo = remote || batch ? null : P.rwkvDebug._requestLatestRawStateInfo();
    final bool probeOn = _probe != null;
    final int? probeSeqBefore = _probeSeqAtSend.remove(messageId);
    final Future<({Uint8List? blob, String? reason, Map<String, Object?> meta, Uint8List? resid})>? probeFetch =
        probeOn && !remote && !batch ? _fetchProbe(probeSeqBefore) : null;
    _enqueue(() async {
      final SessionService? service = _service;
      if (service == null) return;
      final RequestRecord? pending = await service.db.latestRequestForMessage(messageId);
      if (pending == null) return;
      NativeTokenTrace? trace;
      String? traceNull;
      if (remote) {
        traceNull = "a remote runtime generated this response; no native trace exists";
      } else if (batch || pending.payload["multi_route"] == true || (pending.payload["batch_size"] as int? ?? 1) > 1) {
        traceNull = "the native trace covers single-chat requests only (this was a batch or multi-route request)";
      } else {
        final String info = await (stateInfo ?? Future<String>.value(""));
        final List<NativeTokenTrace> all = parseNativeTokenTraces(info);
        if (all.isEmpty) {
          traceNull = "the runtime reported no Glitter token trace (only Logi-*.gguf models are traced)";
        } else {
          final TraceRecord? previous = await service.db.latestTraceOfKind(kTraceKindNative);
          if (previous != null && previous.payload["raw"] == all.last.raw) {
            traceNull = "the runtime's latest trace was unchanged since the previous capture, so it may belong to an earlier request";
          } else {
            trace = all.last;
          }
        }
      }
      ({Uint8List? blob, String? reason, Map<String, Object?> meta, Uint8List? resid})? probe;
      String? probeNull;
      if (!probeOn) {
        probeNull = "token probability capture was off for this request";
      } else if (probeFetch == null) {
        probeNull = remote
            ? "a remote runtime generated this response; no capture exists"
            : "token probability capture covers single-chat requests only (this was a batch or multi-route request)";
      } else {
        try {
          probe = await probeFetch;
          probeNull = probe.reason;
        } catch (e) {
          probeNull = "the runtime's capture could not be read: $e";
        }
      }
      final RequestRecord? done = await service.completeForMessage(
        messageId,
        status: status,
        nowMs: nowMs,
        completion: {
          "response_text_at_completion": responseText,
          "response_chars": responseText.length,
          "prefill_speed_tokens_per_s": prefillSpeed,
          "decode_speed_tokens_per_s": decodeSpeed,
          "peak_decode_speed_tokens_per_s": peakDecodeSpeed,
          "state_epoch_at_completion": epoch,
          "native_trace_null_reason": traceNull,
          "token_probe_null_reason": probeNull,
        },
      );
      if (done == null) return;
      if (trace != null) {
        await service.addTrace(done, kind: kTraceKindNative, payload: trace.toJson(), nowMs: nowMs);
      }
      final Uint8List? blob = probe?.blob;
      if (blob != null) {
        final TokenProbeCapture capture = TokenProbeCapture.parse(blob);
        final RwkvVocab? vocab = await _loadVocab();
        final bool? textMatch = probeMatchesResponse(capture, vocab, responseText);
        Uint8List? resid = probe?.resid;
        try {
          if (resid != null) ResidCapture.parse(resid);
        } on FormatException {
          resid = null;
        }
        await service.addTokenProbe(
          done,
          blob: blob,
          resid: resid,
          nowMs: nowMs,
          meta: {
            ...probe!.meta,
            "response_text_match": textMatch,
            "response_text_match_null_reason": textMatch == null ? "the tokenizer vocabulary could not be loaded" : null,
            "generated_ids_match_native_trace": trace == null ? null : _listEquals(trace.decodeIds, capture.generatedIds),
            "generated_ids_match_null_reason": trace == null ? "no native token trace for this request (Logi-*.gguf only)" : null,
          },
        );
        probeMessages.q = {...probeMessages.q, messageId};
        if (resid != null) P.interp.residMessages.q = {...P.interp.residMessages.q, messageId};
      }
      if (done.conversationId == _conversationId) await _refreshCurrent();
    });
  }

  bool _listEquals(List<int> a, List<int> b) {
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  bool effectiveBatchFor(Message? m) {
    if (m == null) return false;
    if ((m.batchSlotLabels?.length ?? 0) > 1) return true;
    return getIsBatchContent(m.content);
  }

  void _forgetConversation(int conversationId) {
    _enqueue(() async {
      await _service?.forgetConversation(conversationId);
      final SessionDatabase? db = _db;
      if (db != null) {
        probeMessages.q = await db.messagesWithTokenProbes();
        P.interp.residMessages.q = await db.messagesWithResid();
      }
      if (conversationId == _conversationId) await _refreshCurrent();
    });
  }

  Future<RwkvVocab?> _loadVocab() {
    return _vocab ??= () async {
      try {
        final String source = await rootBundle.loadString("assets/config/chat/rwkv_vocab_v20230424.txt");
        return await Isolate.run(() => RwkvVocab.parse(source));
      } catch (e) {
        qqe("session: vocabulary unavailable: $e");
        return null;
      }
    }();
  }

  Future<StoredConversation?> _storedConversation(int conversationId) async {
    final ConversationData? conv = await P.app._db.findConvByCreateAtInUS(conversationId);
    if (conv == null) return null;
    final MsgNode node = MsgNode.fromJson(conv.data, createAtInUS: conversationId);
    final List<Message> messages = await P.app._db.getMessagesByIds(node.allMsgIdsFromRoot);
    return StoredConversation(
      conversationId: conversationId,
      title: conv.title,
      updatedAtUS: conv.updatedAtUS,
      treeJson: conv.data,
      messages: messages,
      space: P.journal.learningConversationIds.q.contains(conversationId) ? "learning" : "chat",
    );
  }

  Future<SessionExportContext> _context(List<SessionData> sessions) async {
    final Map<String, String> hashes = {};
    final Set<String> pending = {};
    final JournalDatabase? journalDb = P.journal._db;
    for (final SessionData d in sessions) {
      for (final SegmentRecord s in d.segments) {
        final ModelIdentity m = s.model;
        if (!m.hashable || hashes.containsKey(m.key)) continue;
        final String? h = await journalDb?.modelHash(path: m.path!, size: m.size!, mtimeMs: m.mtimeMs!);
        if (h != null) {
          hashes[m.key] = h;
          continue;
        }
        final ({int size, int mtimeMs})? stamp = await fileStamp(m.path!);
        if (stamp != null && stamp.size == m.size && stamp.mtimeMs == m.mtimeMs) {
          P.journal._ensureModelHash(m.toJson());
          pending.add(m.key);
        }
      }
    }
    return SessionExportContext(
      app: {
        "name": "RWKV Glitter",
        "application_id": "com.ruya.rwkvglitter",
        "version": P.app.version.q,
        "build_number": P.app.buildNumber.q,
        "platform": Platform.operatingSystem,
      },
      exportedAt: DateTime.now().toUtc(),
      modelHashes: hashes,
      hashesPending: pending,
      vocab: await _loadVocab(),
    );
  }

  Future<File> _writeTemp(String name, List<int> bytes) async {
    final Directory dir = Directory(join((await getTemporaryDirectory()).path, "glitter-session-exports"));
    await dir.create(recursive: true);
    final File f = File(join(dir.path, name));
    await f.writeAsBytes(bytes, flush: true);
    return f;
  }

  String _stamp(DateTime t) {
    String two(int v) => v.toString().padLeft(2, "0");
    return "${t.year}${two(t.month)}${two(t.day)}-${two(t.hour)}${two(t.minute)}${two(t.second)}";
  }

  Future<void> _deliver(List<File> files, {required String mimeType, required String subject}) async {
    if (exportTarget.q == SessionExportTarget.share) {
      await SharePlus.instance.share(
        ShareParams(
          files: [for (final File f in files) XFile(f.path, mimeType: mimeType)],
          subject: subject,
          title: subject,
        ),
      );
      return;
    }
    final (String, String)? target = await P.remote._pickExportDirectory();
    if (target == null) return;
    final (String dir, String display) = target;
    for (final File f in files) {
      final String name = basename(f.path);
      if (P.remote._isAndroidDocumentTreeTarget(dir)) {
        await P.remote._exportFileToAndroidDocumentTree(sourceFile: f, targetDirectory: dir, fileName: name);
      } else {
        await P.remote._copyFileForExport(sourceFile: f, targetFile: File(join(dir, name)));
      }
    }
    Alert.success("${SessionStrings.exported}\n\n$display");
  }
}

/// Public methods
extension $Session on _Session {
  Future<void> setRecordingEnabled(bool value) async {
    recordingEnabled.q = value;
    await _db?.putMeta("recording_enabled", value ? "true" : "false");
    if (tokenProbeEnabled.q) _applyProbeConfig();
    P.interp.syncCapture();
  }

  /// Switches the token probability inspector. Turning it on loads the
  /// native binding; when the library has no inspector the switch stays off.
  Future<void> setTokenProbeEnabled(bool value) async {
    if (value && TokenProbeNative.instance == null) {
      Alert.info(TokenProbeStrings.unavailable);
      return;
    }
    tokenProbeEnabled.q = value;
    await _db?.putMeta("token_probe_enabled", value ? "true" : "false");
    _applyProbeConfig();
    P.interp.syncCapture();
  }

  Future<void> setTokenProbeTopK(int value) async {
    tokenProbeTopK.q = value.clamp(1, kProbeMaxTopK);
    await _db?.putMeta("token_probe_top_k", "${tokenProbeTopK.q}");
    if (tokenProbeEnabled.q) _applyProbeConfig();
  }

  /// Stored captures for an assistant message (newest last).
  Future<List<TokenProbeRecord>> tokenProbesForMessage(int messageId) async {
    await _queue;
    return await _db?.tokenProbesForMessage(messageId) ?? const [];
  }

  Future<RwkvVocab?> loadVocab() => _loadVocab();

  Future<void> showTokenProbeSheet(BuildContext context, Message msg) async {
    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: TokenProbeColors.of(context).sheet,
      builder: (BuildContext _) => TokenProbeSheet(messageId: msg.id),
    );
  }

  Future<void> showExportSheet(BuildContext context) async {
    await _refreshCurrent();
    if (!context.mounted) return;
    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      builder: (BuildContext _) => const SessionExportSheet(),
    );
  }

  /// Exports the open conversation's session.
  Future<void> exportCurrent(SessionExportKind kind) async {
    if (kind == SessionExportKind.allSessions) return exportAll();
    final SessionService? service = _service;
    if (service == null || exporting.q) return;
    if (P.rwkvGeneration.generating.q) {
      Alert.info(SessionStrings.waitForGeneration);
      return;
    }
    exporting.q = true;
    try {
      await _queue;
      final int conversationId = _conversationId;
      final StoredConversation? conv = await _storedConversation(conversationId);
      if (conv == null || conv.messages.isEmpty) {
        Alert.info(SessionStrings.nothingToExport);
        return;
      }
      final int nowMs = DateTime.now().millisecondsSinceEpoch;
      await service.ensureSession(conversationId, nowMs: nowMs, appBuild: P.app.buildNumber.q, createdBy: "export");
      final SessionData data = (await service.load(conversationId))!;
      await _refreshCurrent();
      final SessionExportContext ctx = await _context([data]);
      final Map<String, Uint8List> files = buildSessionFiles(conv, data, ctx);
      final String base = "glitter-session-${data.session.sessionId.substring(0, 8)}-${_stamp(DateTime.now())}";
      switch (kind) {
        case SessionExportKind.markdown:
          await _deliver([await _writeTemp("$base.md", files[kFileConversationMd]!)], mimeType: "text/markdown", subject: conv.title);
        case SessionExportKind.json:
          await _deliver(
            [await _writeTemp("$base.json", files[kFileConversationJson]!)],
            mimeType: "application/json",
            subject: conv.title,
          );
        case SessionExportKind.debugTrace:
          await _deliver(
            [await _writeTemp("$base.debug-trace.json", files[kFileDebugTrace]!)],
            mimeType: "application/json",
            subject: conv.title,
          );
        case SessionExportKind.bundle:
          final Uint8List zip = buildBundleZip(
            sessions: [
              BundleSession(
                sessionId: data.session.sessionId,
                conversationId: conversationId,
                title: conv.title,
                directory: "",
                files: files,
                tensors: buildSessionTensors(data),
              ),
            ],
            bundleType: "session",
            ctx: ctx,
          );
          await _deliver([await _writeTemp("$base.zip", zip)], mimeType: "application/zip", subject: conv.title);
        case SessionExportKind.allSessions:
          break;
      }
    } catch (e, st) {
      qqe("session: export failed: $e");
      Sentry.captureException(e, stackTrace: st);
      Alert.error(SessionStrings.exportFailed);
    } finally {
      exporting.q = false;
    }
  }

  /// Exports every stored conversation (Chat and Learning), one folder per session.
  Future<void> exportAll() async {
    final SessionService? service = _service;
    if (service == null || exporting.q) return;
    if (P.rwkvGeneration.generating.q) {
      Alert.info(SessionStrings.waitForGeneration);
      return;
    }
    exporting.q = true;
    try {
      await _queue;
      final List<ConversationData> convs = await P.app._db.select(P.app._db.conversation).get();
      final List<(StoredConversation, SessionData)> items = [];
      final int nowMs = DateTime.now().millisecondsSinceEpoch;
      for (final ConversationData c in convs) {
        final StoredConversation? conv = await _storedConversation(c.createdAtUS);
        if (conv == null || conv.messages.isEmpty) continue;
        await service.ensureSession(c.createdAtUS, nowMs: nowMs, appBuild: P.app.buildNumber.q, createdBy: "export");
        items.add((conv, (await service.load(c.createdAtUS))!));
      }
      if (items.isEmpty) {
        Alert.info(SessionStrings.nothingToExport);
        return;
      }
      final SessionExportContext ctx = await _context([for (final (StoredConversation, SessionData) i in items) i.$2]);
      final List<BundleSession> sessions = [
        for (final (StoredConversation conv, SessionData data) in items)
          BundleSession(
            sessionId: data.session.sessionId,
            conversationId: conv.conversationId,
            title: conv.title,
            directory: "sessions/${data.session.sessionId}",
            files: buildSessionFiles(conv, data, ctx),
            tensors: buildSessionTensors(data),
          ),
      ];
      final Uint8List zip = buildBundleZip(sessions: sessions, bundleType: "all_sessions", ctx: ctx);
      await _deliver(
        [await _writeTemp("glitter-all-sessions-${_stamp(DateTime.now())}.zip", zip)],
        mimeType: "application/zip",
        subject: SessionStrings.allSessions,
      );
    } catch (e, st) {
      qqe("session: export all failed: $e");
      Sentry.captureException(e, stackTrace: st);
      Alert.error(SessionStrings.exportFailed);
    } finally {
      exporting.q = false;
    }
  }
}
