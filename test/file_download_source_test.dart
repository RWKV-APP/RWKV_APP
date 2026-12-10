import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

// Flutter imports:
import 'package:flutter_test/flutter_test.dart';

// Project imports:
import 'package:zone/model/file_download_source.dart';
import 'package:zone/store/p.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('a manual choice survives a later change to the detected region', () {
    final remote = P.remote;
    remote.downloadSources.q = FileDownloadSource.forCountry('US');
    expect(remote.downloadSource.q, FileDownloadSource.huggingface);
    remote.downloadSources.q = FileDownloadSource.forCountry('CN');
    expect(remote.downloadSource.q, FileDownloadSource.modelscope);
    remote.chooseDownloadSource(.hfmirror);
    remote.downloadSources.q = FileDownloadSource.forCountry('US');
    expect(remote.downloadSource.q, FileDownloadSource.hfmirror);
    expect(remote.downloadSources.q.first, FileDownloadSource.huggingface);
  });

  test('both official providers come before mirrors and the first resolves the regional download URL', () {
    const raw = 'HaloWang/rwkv-weights/resolve/main/model.gguf';
    for (final (country, expected, second, host) in [
      ('cn', FileDownloadSource.modelscope, FileDownloadSource.huggingface, 'modelscope.cn'),
      ('US', FileDownloadSource.huggingface, FileDownloadSource.modelscope, 'huggingface.co'),
      ('HK', FileDownloadSource.huggingface, FileDownloadSource.modelscope, 'huggingface.co'),
      (null, FileDownloadSource.huggingface, FileDownloadSource.modelscope, 'huggingface.co'),
    ]) {
      final sources = FileDownloadSource.forCountry(country);
      expect(sources, [expected, second, FileDownloadSource.aifasthub, FileDownloadSource.hfmirror]);
      expect(Uri.parse(sources.first.resolveUrl(raw)).host, host);
    }
  });

  test('location honors a known network country and leaves local fallback available on failure', () async {
    final uri = Uri.https('example.invalid', '/location');
    for (final (status, payload, expected) in [
      (200, '{"countryCode":"CN"}', 'CN'),
      (200, '{"countryCode":"us"}', 'US'),
      (200, '{"countryCode":"","isMainlandChina":false}', null),
      (200, '{"countryCode":"XX"}', null),
      (200, 'invalid', null),
      (503, '{"countryCode":"CN"}', null),
    ]) {
      final client = MockClient((request) async {
        expect(request.url, uri);
        return http.Response(payload, status);
      });
      expect(await fetchModelDownloadCountry(client, uri), expected);
    }
    final offline = MockClient((_) async => throw http.ClientException('offline'));
    expect(await fetchModelDownloadCountry(offline, uri), isNull);
  });

  group('FileDownloadSource.resolveUrl', () {
    test('passes through local HTTP URLs for Debug model serving', () {
      const raw = 'http://127.0.0.1:8765/rwkv7-g1i-1.5b.gguf';

      expect(FileDownloadSource.huggingface.resolveUrl(raw), raw);
      expect(FileDownloadSource.modelscope.resolveUrl(raw), raw);
    });

    test('keeps source-specific handling for repository-relative paths', () {
      const raw = 'mollysama/rwkv-mobile-models/resolve/main/gguf/model.gguf';

      expect(FileDownloadSource.huggingface.resolveUrl(raw), 'https://huggingface.co/$raw');
      expect(
        FileDownloadSource.modelscope.resolveUrl(raw),
        'https://modelscope.cn/models/RWKV/rwkv-mobile-models/resolve/master/gguf/model.gguf',
      );
    });

    test('maps formal weights between Hugging Face and ModelScope', () {
      const raw = 'HaloWang/rwkv-weights/resolve/main/artifacts/rwkv7/chat/1.5b/model.gguf';

      expect(FileDownloadSource.huggingface.resolveUrl(raw), 'https://huggingface.co/$raw');
      expect(FileDownloadSource.hfmirror.resolveUrl(raw), 'https://hf-mirror.com/$raw?download=true');
      expect(FileDownloadSource.aifasthub.resolveUrl(raw), 'https://aifasthub.com/$raw?download=true');
      expect(
        FileDownloadSource.modelscope.resolveUrl(raw),
        'https://modelscope.cn/models/HaloWang1991/rwkv-weights/resolve/master/artifacts/rwkv7/chat/1.5b/model.gguf',
      );
    });
  });
}
