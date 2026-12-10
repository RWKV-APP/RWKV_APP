import 'dart:convert';

import 'package:http/http.dart' as http;

Future<String?> fetchModelDownloadCountry(http.Client client, Uri location) async {
  try {
    final response = await client.get(location).timeout(const Duration(seconds: 3));
    if (response.statusCode != 200) return null;
    final body = jsonDecode(response.body);
    if (body case {'countryCode': final String code}) {
      final country = code.trim().toUpperCase();
      if (country != 'XX' && RegExp(r'^[A-Z]{2}$').hasMatch(country)) return country;
    }
  } on Exception {
    // Offline and unknown regions use the system region until the next attempt.
  }
  return null;
}

enum FileDownloadSource {
  aifasthub,
  hfmirror,
  modelscope,
  huggingface,
  github,
  googleapis;

  String get prefix => switch (this) {
    aifasthub => 'https://aifasthub.com/',
    hfmirror => 'https://hf-mirror.com/',
    modelscope => 'https://modelscope.cn/',
    huggingface => 'https://huggingface.co/',
    github => 'https://github.com/',
    googleapis => 'https://googleapis.com/',
  };

  String get suffix => switch (this) {
    aifasthub => '?download=true',
    hfmirror => '?download=true',
    modelscope => '',
    huggingface => '',
    github => '',
    googleapis => '',
  };

  String get displayName => switch (this) {
    modelscope => 'ModelScope',
    huggingface => 'Hugging Face',
    aifasthub => 'AIFastHub',
    hfmirror => 'HF Mirror',
    github => 'GitHub',
    googleapis => 'Google APIs',
  };

  static List<FileDownloadSource> forCountry(String? countryCode) => countryCode?.trim().toUpperCase() == 'CN'
      ? const [modelscope, huggingface, aifasthub, hfmirror]
      : const [huggingface, modelscope, aifasthub, hfmirror];

  String transformRaw(String raw) => switch (this) {
    modelscope =>
      raw
          .replaceFirst('mollysama/rwkv-mobile-models/resolve/main/', 'models/RWKV/rwkv-mobile-models/resolve/master/')
          .replaceFirst('HaloWang/rwkv-weights/resolve/main/', 'models/HaloWang1991/rwkv-weights/resolve/master/'),
    _ => raw,
  };

  String resolveUrl(String raw) {
    if (raw.startsWith('http://') || raw.startsWith('https://')) return raw;
    return '$prefix${transformRaw(raw)}$suffix';
  }
}
