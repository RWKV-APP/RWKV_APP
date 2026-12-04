// Dart imports:
import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

// Package imports:
import 'package:crypto/crypto.dart';

final Random _secure = Random.secure();

String _format(Uint8List b) {
  final String hex = [for (final int x in b) x.toRadixString(16).padLeft(2, "0")].join();
  return "${hex.substring(0, 8)}-${hex.substring(8, 12)}-${hex.substring(12, 16)}-${hex.substring(16, 20)}-${hex.substring(20, 32)}";
}

Uint8List _parse(String uuid) {
  final String hex = uuid.replaceAll("-", "");
  final Uint8List out = Uint8List(16);
  for (int i = 0; i < 16; i++) {
    out[i] = int.parse(hex.substring(i * 2, i * 2 + 2), radix: 16);
  }
  return out;
}

/// Random (version 4) UUID.
String uuidV4() {
  final Uint8List b = Uint8List(16);
  for (int i = 0; i < 16; i++) {
    b[i] = _secure.nextInt(256);
  }
  b[6] = (b[6] & 0x0f) | 0x40;
  b[8] = (b[8] & 0x3f) | 0x80;
  return _format(b);
}

/// Name-based (version 5, SHA-1) UUID. The same namespace and name always
/// give the same UUID.
String uuidV5(String namespace, String name) {
  final List<int> input = [..._parse(namespace), ...utf8.encode(name)];
  final List<int> digest = sha1.convert(input).bytes;
  final Uint8List b = Uint8List.fromList(digest.sublist(0, 16));
  b[6] = (b[6] & 0x0f) | 0x50;
  b[8] = (b[8] & 0x3f) | 0x80;
  return _format(b);
}

/// Stable UUID for a conversation, derived from the install namespace and the
/// conversation's local key (its creation time in microseconds).
String conversationUuid(String namespace, int conversationId) => uuidV5(namespace, "conversation:$conversationId");

/// Stable UUID for a message, derived from the install namespace and the
/// message's local ID (its creation time in milliseconds).
String messageUuid(String namespace, int messageId) => uuidV5(namespace, "message:$messageId");
