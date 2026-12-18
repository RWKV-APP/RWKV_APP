import 'dart:ffi';
import 'dart:io';

import 'package:ffi/ffi.dart';
import 'package:rwkv_mobile_flutter/rwkv.dart';
import 'package:zone/model/file_info.dart';

enum AppleDecode {
  mlx(''),
  metal('rwkv-metal-v1://'),
  speculative('rwkv-metal-spec-v1://');

  const AppleDecode(this.prefix);
  final String prefix;

  static AppleDecode defaultFor({required bool available, required int? recommendation}) {
    if (available && recommendation == 1) return metal;
    return mlx;
  }

  static AppleDecode get initialMode => defaultFor(available: _query != null, recommendation: _recommend?.call());
  static final _sha256 = RegExp(r'^[0-9a-fA-F]{64}$');

  // Catalog metadata is a prefilter. Native code validates the downloaded layout.
  static bool candidate(FileInfo? file) {
    if (file == null || file.fromLocalModelFile || file.backend != Backend.mlx) return false;
    if (file.modelSize != 2.9 || !_sha256.hasMatch(file.sha256 ?? '')) return false;
    return const {'W6', 'INT6'}.contains(file.quantization?.trim().toUpperCase());
  }

  // Old native packages must receive an unchanged MLX directory.
  static final _library = _open();
  static final _query = _bind();
  static final _recommend = _bindDefault();

  static DynamicLibrary? _open() {
    if (!Platform.isIOS && !Platform.isMacOS) return null;
    try {
      return Platform.isIOS ? DynamicLibrary.process() : DynamicLibrary.open('librwkv_mobile.dylib');
    } on ArgumentError {
      return null;
    }
  }

  static int Function()? _bindDefault() {
    try {
      return _library?.lookupFunction<Int32 Function(), int Function()>('rwkvmobile_apple_q6_default_v1');
    } on ArgumentError {
      return null;
    }
  }

  static int Function(int)? _bind() {
    try {
      return _library?.lookupFunction<Int32 Function(Int32), int Function(int)>('rwkvmobile_apple_q6_mode_v1');
    } on ArgumentError {
      return null;
    }
  }

  // Older packages can still run plain Metal but cannot read a downloaded draft.
  static final draftRoot = _draftRoot();

  static Directory? _draftRoot() {
    try {
      final getPath = _library?.lookupFunction<Pointer<Utf8> Function(), Pointer<Utf8> Function()>('rwkvmobile_apple_q6_draft_cache_v1');
      final path = getPath?.call();
      if (path == null || path == nullptr) return null;
      final root = path.toDartString();
      return root.startsWith('/') && root.endsWith('/RWKVChat/AppleDraft-v1') ? Directory(root) : null;
    } on ArgumentError {
      return null;
    }
  }

  static bool supports(FileInfo? file) => candidate(file) && _query != null && _recommend != null;
  static AppleDecode current(int id) => switch (_query?.call(id)) {
    1 => metal,
    2 => speculative,
    _ => mlx,
  };

  String path(String directory, {required bool supported, required bool multiple}) =>
      !supported || multiple ? directory : '$prefix$directory';
}
