// Dart imports:
import 'dart:convert';

/// Which chat area a conversation belongs to.
///
/// Ordinary Chat and Learning keep separate conversations and separate
/// "current conversation" slots, so moving between them never replaces the
/// other area's open conversation.
enum ChatSpace {
  chat,
  learning;

  static ChatSpace fromName(String? name) {
    for (final ChatSpace space in ChatSpace.values) {
      if (space.name == name) return space;
    }
    return ChatSpace.chat;
  }
}

/// Kind of training example kept in the Training Journal.
enum JournalExampleType {
  /// A saved exchange (optionally with a corrected response) for supervised fine-tuning.
  sft,

  /// A Logi response that received a reward annotation.
  reward,

  /// A chosen / rejected pair for preference training.
  preference;

  static JournalExampleType fromName(String? name) {
    for (final JournalExampleType type in JournalExampleType.values) {
      if (type.name == name) return type;
    }
    return JournalExampleType.sft;
  }
}

/// Where a reward annotation came from.
enum RewardSourceKind {
  /// The star toggle in the composer was on while a praise message was sent.
  /// The praise message ID is the source.
  praise,

  /// The star on a Logi message was tapped directly.
  direct;

  static RewardSourceKind fromName(String? name) {
    for (final RewardSourceKind kind in RewardSourceKind.values) {
      if (kind.name == name) return kind;
    }
    return RewardSourceKind.direct;
  }
}

/// Default reward value. The trainer decides how to weight it.
const double kDefaultRewardValue = 1.0;

/// A reward annotation is metadata on one Logi response. It never changes the
/// message text and is never sent to the model.
final class RewardAnnotation {
  final String id;
  final int conversationId;
  final int targetMessageId;
  final RewardSourceKind sourceKind;
  final int? sourceMessageId;
  final double value;
  final String? reason;
  final int createdAtMs;
  final int updatedAtMs;

  const RewardAnnotation({
    required this.id,
    required this.conversationId,
    required this.targetMessageId,
    required this.sourceKind,
    required this.sourceMessageId,
    required this.value,
    required this.reason,
    required this.createdAtMs,
    required this.updatedAtMs,
  });

  /// One annotation per (target message, source key). Re-applying the same
  /// source updates the existing row instead of adding another.
  static String sourceKeyFor(RewardSourceKind kind, int? sourceMessageId) {
    if (kind == RewardSourceKind.praise) return "praise:$sourceMessageId";
    return "direct";
  }

  String get sourceKey => sourceKeyFor(sourceKind, sourceMessageId);

  RewardAnnotation copyWith({double? value, String? reason, bool clearReason = false, int? updatedAtMs}) {
    return RewardAnnotation(
      id: id,
      conversationId: conversationId,
      targetMessageId: targetMessageId,
      sourceKind: sourceKind,
      sourceMessageId: sourceMessageId,
      value: value ?? this.value,
      reason: clearReason ? null : (reason ?? this.reason),
      createdAtMs: createdAtMs,
      updatedAtMs: updatedAtMs ?? this.updatedAtMs,
    );
  }
}

/// One message of the context that preceded a target response.
final class JournalContextMessage {
  /// "system", "user" or "assistant".
  final String role;

  /// Exactly the text the model received for this turn when a generation
  /// record exists, otherwise the text rebuilt from the message tree.
  final String content;

  /// Local message ID (milliseconds timestamp) when the turn maps to a stored message.
  final int? messageId;

  const JournalContextMessage({required this.role, required this.content, this.messageId});

  Map<String, Object?> toJson() => {"role": role, "content": content, "message_id": messageId};

  factory JournalContextMessage.fromJson(Map<String, dynamic> json) {
    return JournalContextMessage(
      role: json["role"] as String,
      content: json["content"] as String,
      messageId: json["message_id"] as int?,
    );
  }
}

/// What the app recorded at the moment it asked the model for a response.
///
/// Recording this is not "including" anything in training: it is local
/// provenance kept so a later journal example can describe exactly what the
/// model saw. Nothing goes into the journal without an explicit action.
final class GenerationRecord {
  final int messageId;
  final int conversationId;
  final ChatSpace space;

  /// The history strings exactly as handed to the runtime (user / assistant
  /// alternate, starting with user).
  final List<String> modelInput;

  /// Local message IDs aligned with [modelInput], when they could be mapped.
  final List<int?> modelInputMessageIds;

  /// The prompt string last sent with SetPrompt (`"System: ...\n\n"` or `<EOD>`).
  final String? rawPrompt;

  final Map<String, Object?> model;
  final String templateId;
  final String tokenizerId;
  final Map<String, Object?> sampling;
  final int batchSize;
  final bool multiRoute;
  final bool webSearch;
  final bool remoteRuntime;
  final int stateEpoch;
  final int continuationCount;
  final int createdAtMs;
  final String appBuild;

  const GenerationRecord({
    required this.messageId,
    required this.conversationId,
    required this.space,
    required this.modelInput,
    required this.modelInputMessageIds,
    required this.rawPrompt,
    required this.model,
    required this.templateId,
    required this.tokenizerId,
    required this.sampling,
    required this.batchSize,
    required this.multiRoute,
    required this.webSearch,
    required this.remoteRuntime,
    required this.stateEpoch,
    required this.continuationCount,
    required this.createdAtMs,
    required this.appBuild,
  });

  GenerationRecord withContinuation() {
    return GenerationRecord(
      messageId: messageId,
      conversationId: conversationId,
      space: space,
      modelInput: modelInput,
      modelInputMessageIds: modelInputMessageIds,
      rawPrompt: rawPrompt,
      model: model,
      templateId: templateId,
      tokenizerId: tokenizerId,
      sampling: sampling,
      batchSize: batchSize,
      multiRoute: multiRoute,
      webSearch: webSearch,
      remoteRuntime: remoteRuntime,
      stateEpoch: stateEpoch,
      continuationCount: continuationCount + 1,
      createdAtMs: createdAtMs,
      appBuild: appBuild,
    );
  }

  Map<String, Object?> toJson() => {
    "message_id": messageId,
    "conversation_id": conversationId,
    "space": space.name,
    "model_input": modelInput,
    "model_input_message_ids": modelInputMessageIds,
    "raw_prompt": rawPrompt,
    "model": model,
    "template_id": templateId,
    "tokenizer_id": tokenizerId,
    "sampling": sampling,
    "batch_size": batchSize,
    "multi_route": multiRoute,
    "web_search": webSearch,
    "remote_runtime": remoteRuntime,
    "state_epoch": stateEpoch,
    "continuation_count": continuationCount,
    "created_at_ms": createdAtMs,
    "app_build": appBuild,
  };

  String encode() => jsonEncode(toJson());

  factory GenerationRecord.fromJson(Map<String, dynamic> json) {
    return GenerationRecord(
      messageId: json["message_id"] as int,
      conversationId: json["conversation_id"] as int,
      space: ChatSpace.fromName(json["space"] as String?),
      modelInput: [for (final dynamic e in (json["model_input"] as List<dynamic>? ?? const <dynamic>[])) e as String],
      modelInputMessageIds: [for (final dynamic e in (json["model_input_message_ids"] as List<dynamic>? ?? const <dynamic>[])) e as int?],
      rawPrompt: json["raw_prompt"] as String?,
      model: Map<String, Object?>.from(json["model"] as Map? ?? const <String, Object?>{}),
      templateId: json["template_id"] as String? ?? "unknown",
      tokenizerId: json["tokenizer_id"] as String? ?? "unknown",
      sampling: Map<String, Object?>.from(json["sampling"] as Map? ?? const <String, Object?>{}),
      batchSize: json["batch_size"] as int? ?? 1,
      multiRoute: json["multi_route"] as bool? ?? false,
      webSearch: json["web_search"] as bool? ?? false,
      remoteRuntime: json["remote_runtime"] as bool? ?? false,
      stateEpoch: json["state_epoch"] as int? ?? 0,
      continuationCount: json["continuation_count"] as int? ?? 0,
      createdAtMs: json["created_at_ms"] as int? ?? 0,
      appBuild: json["app_build"] as String? ?? "",
    );
  }

  static GenerationRecord decode(String raw) => GenerationRecord.fromJson(jsonDecode(raw) as Map<String, dynamic>);
}

/// Immutable copy of everything needed to reproduce one example. Taken when
/// the example is created, so later edits to the chat never change it.
final class JournalSnapshot {
  final ChatSpace space;
  final String? conversationTitle;
  final List<JournalContextMessage> context;
  final String originalResponse;

  /// The System line the model actually used (Logi: the prompt only when it starts with "System:").
  final String? systemPrompt;

  /// The prompt string the app had sent with SetPrompt.
  final String? rawPrompt;

  final Map<String, Object?> model;
  final String templateId;
  final String tokenizerId;
  final Map<String, Object?> sampling;

  /// "generation_record", "message_decode_params" or "current_config_at_snapshot".
  final String samplingSource;

  final Map<String, Object?> provenance;
  final int takenAtMs;

  const JournalSnapshot({
    required this.space,
    required this.conversationTitle,
    required this.context,
    required this.originalResponse,
    required this.systemPrompt,
    required this.rawPrompt,
    required this.model,
    required this.templateId,
    required this.tokenizerId,
    required this.sampling,
    required this.samplingSource,
    required this.provenance,
    required this.takenAtMs,
  });

  Map<String, Object?> toJson() => {
    "space": space.name,
    "conversation_title": conversationTitle,
    "context": [for (final JournalContextMessage m in context) m.toJson()],
    "original_response": originalResponse,
    "system_prompt": systemPrompt,
    "raw_prompt": rawPrompt,
    "model": model,
    "template_id": templateId,
    "tokenizer_id": tokenizerId,
    "sampling": sampling,
    "sampling_source": samplingSource,
    "provenance": provenance,
    "taken_at_ms": takenAtMs,
  };

  String encode() => jsonEncode(toJson());

  factory JournalSnapshot.fromJson(Map<String, dynamic> json) {
    return JournalSnapshot(
      space: ChatSpace.fromName(json["space"] as String?),
      conversationTitle: json["conversation_title"] as String?,
      context: [
        for (final dynamic e in (json["context"] as List<dynamic>? ?? const <dynamic>[]))
          JournalContextMessage.fromJson(Map<String, dynamic>.from(e as Map)),
      ],
      originalResponse: json["original_response"] as String? ?? "",
      systemPrompt: json["system_prompt"] as String?,
      rawPrompt: json["raw_prompt"] as String?,
      model: Map<String, Object?>.from(json["model"] as Map? ?? const <String, Object?>{}),
      templateId: json["template_id"] as String? ?? "unknown",
      tokenizerId: json["tokenizer_id"] as String? ?? "unknown",
      sampling: Map<String, Object?>.from(json["sampling"] as Map? ?? const <String, Object?>{}),
      samplingSource: json["sampling_source"] as String? ?? "unknown",
      provenance: Map<String, Object?>.from(json["provenance"] as Map? ?? const <String, Object?>{}),
      takenAtMs: json["taken_at_ms"] as int? ?? 0,
    );
  }

  static JournalSnapshot decode(String raw) => JournalSnapshot.fromJson(jsonDecode(raw) as Map<String, dynamic>);
}

/// One reviewable entry in the Training Journal.
final class JournalExample {
  final String id;
  final JournalExampleType type;
  final int targetMessageId;
  final int conversationId;
  final bool included;

  /// Created as a side effect of a reward (not by "Save to Journal").
  final bool autoCreated;

  /// The user changed something in the journal editor.
  final bool edited;

  final JournalSnapshot snapshot;
  final String? correctedResponse;

  /// When null, the exported reward value is the largest linked annotation value.
  final double? rewardValue;
  final String? rewardReason;
  final String? chosen;
  final String? rejected;
  final String? note;
  final int createdAtMs;
  final int updatedAtMs;

  const JournalExample({
    required this.id,
    required this.type,
    required this.targetMessageId,
    required this.conversationId,
    required this.included,
    required this.autoCreated,
    required this.edited,
    required this.snapshot,
    required this.correctedResponse,
    required this.rewardValue,
    required this.rewardReason,
    required this.chosen,
    required this.rejected,
    required this.note,
    required this.createdAtMs,
    required this.updatedAtMs,
  });

  /// The response a trainer should learn: the correction when there is one.
  String get targetResponse {
    final corrected = correctedResponse;
    if (corrected != null && corrected.trim().isNotEmpty) return corrected;
    return snapshot.originalResponse;
  }

  JournalExample copyWith({
    bool? included,
    bool? edited,
    String? correctedResponse,
    bool clearCorrectedResponse = false,
    double? rewardValue,
    bool clearRewardValue = false,
    String? rewardReason,
    bool clearRewardReason = false,
    String? chosen,
    bool clearChosen = false,
    String? rejected,
    bool clearRejected = false,
    String? note,
    bool clearNote = false,
    int? updatedAtMs,
  }) {
    return JournalExample(
      id: id,
      type: type,
      targetMessageId: targetMessageId,
      conversationId: conversationId,
      included: included ?? this.included,
      autoCreated: autoCreated,
      edited: edited ?? this.edited,
      snapshot: snapshot,
      correctedResponse: clearCorrectedResponse ? null : (correctedResponse ?? this.correctedResponse),
      rewardValue: clearRewardValue ? null : (rewardValue ?? this.rewardValue),
      rewardReason: clearRewardReason ? null : (rewardReason ?? this.rewardReason),
      chosen: clearChosen ? null : (chosen ?? this.chosen),
      rejected: clearRejected ? null : (rejected ?? this.rejected),
      note: clearNote ? null : (note ?? this.note),
      createdAtMs: createdAtMs,
      updatedAtMs: updatedAtMs ?? this.updatedAtMs,
    );
  }
}
