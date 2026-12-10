import 'package:zone/gen/l10n.dart';
import 'package:zone/model/file_info.dart';

final _variantSuffix = RegExp(r'\s+\(([^()]+)\)$');

String? modelPickerBackend(FileInfo file) => switch (file.backend) {
  .coreml => 'Core ML',
  .mlx => 'MLX',
  .webRwkv => 'WebRWKV',
  .qnn => 'QNN',
  .mtkNeuropilot7 => 'MediaTek NP7',
  .mtkNeuropilot9 => 'MediaTek NP9',
  .palm => 'Palm CPU',
  .llamacpp when file.hasEffectiveTag('gpu') => 'llama.cpp · GPU',
  .llamacpp when file.hasEffectiveTag('cpu') => 'llama.cpp · CPU',
  final backend => backend?.asArgument,
};

Set<String> modelPickerHardware(Iterable<FileInfo> files, S s) {
  final labels = <String>{};
  for (final file in files) {
    if (file.hasEffectiveTag('gpu') || file.backend == .mlx || file.backend == .webRwkv) labels.add(s.model_picker_gpu);
    if (file.hasEffectiveTag('cpu') || file.backend == .palm) labels.add(s.model_picker_cpu);
    if (file.hasEffectiveTag('npu') ||
        file.backend == .coreml ||
        file.backend == .qnn ||
        file.backend == .mtkNeuropilot7 ||
        file.backend == .mtkNeuropilot9) {
      labels.add(s.model_picker_npu);
    }
  }
  return labels;
}

String modelPickerParameterLabel(double size) => '${size.toString().replaceFirst(RegExp(r'\.0$'), '')}B';

String modelPickerGroupName(FileInfo file) {
  final match = _variantSuffix.firstMatch(file.name);
  if (match == null) return file.name;

  final suffix = match[1]!.trim().toLowerCase().replaceAll(' ', '');
  final backendMatches = switch (file.backend) {
    .coreml => suffix == 'coreml',
    .mlx => suffix == 'mlx',
    .webRwkv => suffix == 'webrwkv',
    .palm => suffix == 'palmcpu' || suffix.startsWith('palmcpu,'),
    _ => false,
  };
  final socMatches = file.socLimitations.any((soc) => soc.toLowerCase().replaceAll(' ', '') == suffix);
  if (backendMatches || socMatches) return file.name.substring(0, match.start);
  return file.name;
}

String modelPickerSummary(FileInfo file, S s) => [
  if (file.isReasoning) s.reason,
  if (file.supportsBatchInference) s.batch_inference,
  ?modelPickerBackend(file),
  if (file.quantization?.trim().toUpperCase() case final quantization? when quantization.isNotEmpty) quantization,
].join(' · ');
