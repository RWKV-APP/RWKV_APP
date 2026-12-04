// Dart imports:
import 'dart:convert';
import 'dart:io';

// Package imports:
import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

// Project imports:
import 'package:zone/db/session_db.dart';
import 'package:zone/func/journal/journal_ids.dart';
import 'package:zone/func/session/session_export.dart';
import 'package:zone/func/session/session_service.dart';
import 'package:zone/model/session.dart';

import 'session_fixtures.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  group("session IDs", () {
    test("same conversation keeps its session ID across restarts; others get their own", () async {
      final Directory dir = Directory.systemTemp.createTempSync("session_ids");
      final File file = File("${dir.path}/glitter_sessions.sqlite");

      SessionDatabase db = SessionDatabase(NativeDatabase(file));
      SessionService service = SessionService(db);
      final SessionRecord a = await service.ensureSession(1000, nowMs: 10, appBuild: "1013");
      final SessionRecord again = await service.ensureSession(1000, nowMs: 20, appBuild: "1014");
      final SessionRecord b = await service.ensureSession(2000, nowMs: 30, appBuild: "1013");
      expect(again.sessionId, a.sessionId);
      expect(again.createdAtMs, 10);
      expect(b.sessionId, isNot(a.sessionId));
      expect(RegExp(r"^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$").hasMatch(a.sessionId), isTrue);
      await db.close();

      db = SessionDatabase(NativeDatabase(file));
      service = SessionService(db);
      expect((await service.ensureSession(1000, nowMs: 99, appBuild: "1015")).sessionId, a.sessionId);
      expect((await service.ensureSession(2000, nowMs: 99, appBuild: "1015")).sessionId, b.sessionId);
      expect(await db.allSessions(), hasLength(2));
      await db.close();
      dir.deleteSync(recursive: true);
    });

    test("requests recorded after a restart join the same session and segment", () async {
      final Directory dir = Directory.systemTemp.createTempSync("session_restart");
      final File file = File("${dir.path}/glitter_sessions.sqlite");
      SessionDatabase db = SessionDatabase(NativeDatabase(file));
      final RequestRecord first = await recordResponse(
        SessionService(db),
        conversationId: 1000,
        responseId: 1002,
        history: ["Hi Logi!"],
        ids: [1001],
        nowMs: 1002,
      );
      await db.close();
      db = SessionDatabase(NativeDatabase(file));
      final RequestRecord second = await recordResponse(
        SessionService(db),
        conversationId: 1000,
        responseId: 1004,
        history: ["Hi Logi!", "Hi!", "Count to three"],
        ids: [1001, 1002, 1003],
        nowMs: 1004,
      );
      expect(second.sessionId, first.sessionId);
      expect(second.segmentId, first.segmentId);
      expect(second.requestId, isNot(first.requestId));
      final SessionData data = (await SessionService(db).load(1000))!;
      expect(data.requests.map((RequestRecord r) => r.requestId), [first.requestId, second.requestId]);
      await db.close();
      dir.deleteSync(recursive: true);
    });
  });

  group("model segments", () {
    test("a new segment starts whenever the model changes, and the old one ends at its last activity", () async {
      final SessionService service = memoryService();
      final RequestRecord r1 = await recordResponse(service, conversationId: 1, responseId: 11, history: ["a"], ids: [10], nowMs: 100);
      final RequestRecord r2 = await recordResponse(
        service,
        conversationId: 1,
        responseId: 13,
        history: ["a", "b", "c"],
        ids: [10, 11, 12],
        nowMs: 200,
      );
      final RequestRecord r3 = await recordResponse(
        service,
        conversationId: 1,
        responseId: 15,
        history: ["a", "b", "c", "d", "e"],
        ids: [10, 11, 12, 13, 14],
        nowMs: 300,
        model: kLogiB,
      );
      final RequestRecord r4 = await recordResponse(service, conversationId: 1, responseId: 17, history: ["g"], ids: [16], nowMs: 400);

      expect(r2.segmentId, r1.segmentId);
      expect(r3.segmentId, isNot(r1.segmentId));
      expect(r4.segmentId, isNot(r3.segmentId));
      expect(r4.segmentId, isNot(r1.segmentId), reason: "switching back to an earlier model is a new segment, not a merge");

      final List<SegmentRecord> segs = (await service.load(1))!.segments;
      expect(segs.map((SegmentRecord s) => s.ordinal), [1, 2, 3]);
      expect(segs.map((SegmentRecord s) => s.model.fileName), ["Logi-13r3-Q8_0.gguf", "Logi-14-Q8_0.gguf", "Logi-13r3-Q8_0.gguf"]);
      expect(segs[0].endedAtMs, 200);
      expect(segs[0].endReason, kSegmentEndModelChanged);
      expect(segs[1].startedAtMs, 300);
      expect(segs[1].endedAtMs, 300);
      expect(segs[2].open, isTrue);
      expect(segs[0].systemPrompt, kSystem);
      expect(segs[0].sampling["preset"], "fixed");
    });

    test("same file with a new size or mtime is a different model; settings changes stay in the segment but are flagged", () async {
      final SessionService service = memoryService();
      final RequestRecord r1 = await recordResponse(service, conversationId: 1, responseId: 11, history: ["a"], ids: [10], nowMs: 100);
      final RequestRecord r2 = await recordResponse(
        service,
        conversationId: 1,
        responseId: 13,
        history: ["a", "b", "c"],
        ids: [10, 11, 12],
        nowMs: 200,
        sampling: const {"preset": "custom", "temperature": 0.7},
      );
      expect(r2.segmentId, r1.segmentId);
      const ModelIdentity replaced = ModelIdentity(
        name: "Logi 13r3",
        fileName: "Logi-13r3-Q8_0.gguf",
        path: "/models/Logi-13r3-Q8_0.gguf",
        size: 1234,
        mtimeMs: 555,
      );
      final RequestRecord r3 = await recordResponse(
        service,
        conversationId: 1,
        responseId: 15,
        history: ["x"],
        ids: [14],
        nowMs: 300,
        model: replaced,
      );
      expect(r3.segmentId, isNot(r1.segmentId));

      final SessionData data = (await service.load(1))!;
      final Map<String, Object?> doc = buildDebugTraceDocument(
        StoredConversation(
          conversationId: 1,
          title: "t",
          updatedAtUS: null,
          treeJson: linearTree(1, []).toJson(),
          messages: const [],
          space: "chat",
        ),
        data,
        ctxAt(1000),
      );
      final List segs = doc["segments"] as List;
      expect((segs[0] as Map)["config_varies_within_segment"], isTrue);
      expect((segs[1] as Map)["config_varies_within_segment"], isFalse);
    });
  });

  group("no cross-session leakage", () {
    test("interleaved conversations keep separate sessions, segments, requests and traces", () async {
      final SessionService service = memoryService();
      final RequestRecord a1 = await recordResponse(
        service,
        conversationId: 1,
        responseId: 11,
        history: ["alpha question"],
        ids: [10],
        nowMs: 100,
      );
      final RequestRecord b1 = await recordResponse(
        service,
        conversationId: 2,
        responseId: 21,
        history: ["beta question"],
        ids: [20],
        nowMs: 110,
        model: kLogiB,
      );
      final RequestRecord a2 = await recordResponse(
        service,
        conversationId: 1,
        responseId: 13,
        history: ["alpha question", "A", "more"],
        ids: [10, 11, 12],
        nowMs: 120,
      );
      await service.addTrace(b1, kind: kTraceKindNative, payload: const {"raw": "cached prefix IDs:\nlast sampled ID: 0\n"}, nowMs: 130);
      await service.completeForMessage(
        11,
        status: RequestStatus.completed,
        completion: const {"response_text_at_completion": "A"},
        nowMs: 140,
      );

      expect(a1.sessionId, a2.sessionId);
      expect(b1.sessionId, isNot(a1.sessionId));
      expect(a2.segmentId, a1.segmentId, reason: "conversation 2 switching model must not split conversation 1");

      final SessionData one = (await service.load(1))!;
      final SessionData two = (await service.load(2))!;
      expect(one.requests.every((RequestRecord r) => r.sessionId == one.session.sessionId), isTrue);
      expect(one.requests.map((RequestRecord r) => r.requestId), [a1.requestId, a2.requestId]);
      expect(one.traces, isEmpty);
      expect(one.segments, hasLength(1));
      expect(two.requests.single.requestId, b1.requestId);
      expect(two.traces.single.requestId, b1.requestId);
      expect(two.traces.single.segmentId, b1.segmentId);

      final StoredConversation conv1 = StoredConversation(
        conversationId: 1,
        title: "alpha",
        updatedAtUS: null,
        treeJson: linearTree(1, [10, 11, 12, 13]).toJson(),
        messages: [user(10, "alpha question"), bot(11, "A"), user(12, "more"), bot(13, "B")],
        space: "chat",
      );
      final String exported = [
        for (final List<int> bytes in buildSessionFiles(conv1, one, ctxAt(1000)).values) utf8.decode(bytes),
      ].join("\n");
      expect(exported.contains(two.session.sessionId), isFalse);
      expect(exported.contains(b1.requestId), isFalse);
      expect(exported.contains(b1.segmentId), isFalse);
      expect(exported.contains("beta question"), isFalse);
      expect(exported.contains("Logi-14"), isFalse);
    });

    test("records of another session are ignored even if handed to the exporter", () async {
      final SessionService service = memoryService();
      await recordResponse(service, conversationId: 1, responseId: 11, history: ["alpha"], ids: [10], nowMs: 100);
      final RequestRecord foreign = await recordResponse(
        service,
        conversationId: 2,
        responseId: 11,
        history: ["beta"],
        ids: [10],
        nowMs: 110,
      );
      final SessionData one = (await service.load(1))!;
      final SessionData mixed = SessionData(
        session: one.session,
        segments: one.segments,
        requests: [...one.requests, foreign],
        traces: one.traces,
      );
      final StoredConversation conv1 = StoredConversation(
        conversationId: 1,
        title: "alpha",
        updatedAtUS: null,
        treeJson: linearTree(1, [10, 11]).toJson(),
        messages: [user(10, "alpha"), bot(11, "A")],
        space: "chat",
      );
      final Map<String, Object?> doc = buildConversationDocument(conv1, mixed, ctxAt(1000));
      final Map botMsg = (doc["messages"] as List)[1] as Map;
      expect((botMsg["requests"] as List), hasLength(1));
      expect(botMsg["request_id"], isNot(foreign.requestId));
    });

    test("deleting a conversation forgets only its session", () async {
      final SessionService service = memoryService();
      await recordResponse(service, conversationId: 1, responseId: 11, history: ["a"], ids: [10], nowMs: 100);
      await recordResponse(service, conversationId: 2, responseId: 21, history: ["b"], ids: [20], nowMs: 110);
      await service.forgetConversation(1);
      expect(await service.load(1), isNull);
      expect((await service.load(2))!.requests, hasLength(1));
    });
  });

  group("completion", () {
    test("completes the newest request for a message (continuations included)", () async {
      final SessionService service = memoryService();
      final RequestRecord first = await recordResponse(service, conversationId: 1, responseId: 11, history: ["a"], ids: [10], nowMs: 100);
      await service.completeForMessage(
        11,
        status: RequestStatus.paused,
        completion: const {"response_text_at_completion": "On"},
        nowMs: 150,
      );
      final RequestRecord cont = await service.recordRequest(
        conversationId: 1,
        kind: RequestKind.continuation,
        responseMessageId: 11,
        model: kLogiA,
        systemPrompt: kSystem,
        sampling: kFixed,
        payload: const {
          "model_input": ["a"],
        },
        nowMs: 200,
        appBuild: "1013",
      );
      final RequestRecord? done = await service.completeForMessage(
        11,
        status: RequestStatus.completed,
        completion: const {"response_text_at_completion": "One, two, three!"},
        nowMs: 260,
      );
      expect(done!.requestId, cont.requestId);
      expect(done.completedAtMs, 260);
      final RequestRecord? paused = await service.db.request(first.requestId);
      expect(paused!.status, RequestStatus.paused);
      expect(paused.completedAtMs, 150);
      expect(await service.completeForMessage(999, status: RequestStatus.completed, completion: const {}, nowMs: 1), isNull);
    });

    test("version-5 message UUIDs are stable per session", () {
      const String session = "aaaaaaaa-0000-4000-8000-000000000001";
      expect(sessionMessageUuid(session, 11), sessionMessageUuid(session, 11));
      expect(sessionMessageUuid(session, 11), isNot(sessionMessageUuid("bbbbbbbb-0000-4000-8000-000000000001", 11)));
      expect(sessionMessageUuid(session, 11), uuidV5(session, "message:11"));
    });
  });
}
