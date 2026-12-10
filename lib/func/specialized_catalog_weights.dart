// Exact, provider-verified identities of the specialized packages in the build catalogs.
// Keep the section and download identity together. Some SoCs share one binary.
const _repository = 'mollysama/rwkv-mobile-models/resolve/main/';
typedef _Package = ({String section, double size, int bytes, String sha256, Set<String> names});
const _packages = <String, _Package>{
  'WebRWKV/rwkv7-g1c-1.5B-MiSS-Roleplay-260116-ctx8192-nf4.prefab': (
    section: 'roleplay', size: 1.5, bytes: 1355373863,
    sha256: '55422b3388921d207b52bc859b978ca6004eba354316e444d4fb64d16899b2be',
    names: {'RWKV7-G1c-Roleplay 1.5B', 'RWKV7-G1c-Roleplay 1.5B (WebRWKV)'},
  ),
  'WebRWKV/rwkv7-g1c-2.9B-MiSS-Roleplay-260115-ctx8192-nf4.prefab': (
    section: 'roleplay', size: 2.9, bytes: 2315788799,
    sha256: '4fe5d3259a43f4b618c6183f10db80489d39488d7ab7e61e03f29589006fe3f3',
    names: {'RWKV7-G1c-Roleplay 2.9B', 'RWKV7-G1c-Roleplay 2.9B (WebRWKV)'},
  ),
  'gguf/rwkv7-g1c-1.5B-MiSS-Roleplay-260116-ctx8192-q4_k_m.gguf': (
    section: 'roleplay', size: 1.5, bytes: 990052512,
    sha256: 'fca43a5348ce471464af015589bf124becb3f2fb00e7200ecf81ed90785adfee',
    names: {'RWKV7-G1c-Roleplay 1.5B'},
  ),
  'gguf/rwkv7-g1c-2.9B-MiSS-Roleplay-260115-ctx8192-q4_k_m.gguf': (
    section: 'roleplay', size: 2.9, bytes: 1875793856,
    sha256: 'f1396c9fc86f9d20fdc7d974d1343d24355e4d7a7e5dd8e800352af0e92f9b68',
    names: {'RWKV7-G1c-Roleplay 2.9B'},
  ),
  'mtk_np9/260621/rwkv7-g1c-1.5B-MiSS-Roleplay-260116-ctx8192-MT6993-static-asym-a16w8-sumconvtree-fusev1-splitffnv4.rmpack': (
    section: 'roleplay', size: 1.5, bytes: 1950052352,
    sha256: '1b42e1cdf7cadf7f70eddd397e033902ac724106a509dba5f9a00f3efdb1a883',
    names: {'RWKV7-G1c-Roleplay 1.5B (Dimension 9500)'},
  ),
  'mtk_np9/260621/rwkv7-g1c-2.9B-MiSS-Roleplay-260115-ctx8192-MT6993-static-asym-a16w4-mixed-vsq32t8-sumconvtree-fusev1-splitffnv4.rmpack': (
    section: 'roleplay', size: 2.9, bytes: 2566324224,
    sha256: '194f994553f89ccaed1f13c6968cfa12210d629b39654594f79ec782e25df277',
    names: {'RWKV7-G1c-Roleplay 2.9B (Dimension 9500)'},
  ),
  'multimodal/sparktts/2.42-260118/rwkv7-0.1B-g1-respark-voice-tunable_ipa-a16w8-8elite.rmpack': (
    section: 'tts', size: 0.1, bytes: 223969280,
    sha256: '42d06fbb18f7fc73a7a77b3adb98b68becf300142a02f6d1ab93e433bad8f6ef',
    names: {'RWKV7 SparkTTS 0.1B (8 Elite) 🇨🇳🇺🇸🇯🇵'},
  ),
  'multimodal/sparktts/2.42-260118/rwkv7-0.1B-g1-respark-voice-tunable_ipa-a16w8-8elitegen5.rmpack': (
    section: 'tts', size: 0.1, bytes: 224112640,
    sha256: 'bc0037a9d4859a7e7fd894545db6fa7b910af84bd59334cc31e61a7e19833894',
    names: {'RWKV7 SparkTTS 0.1B (8 Elite Gen5) 🇨🇳🇺🇸🇯🇵'},
  ),
  'multimodal/sparktts/2.42-260118/rwkv7-0.1B-g1-respark-voice-tunable_ipa-a16w8-8gen2.rmpack': (
    section: 'tts', size: 0.1, bytes: 224714752,
    sha256: '4d727828cadc8f3f32e00fbfb798259f2eb79402d93924b879e48ff8acd14597',
    names: {'RWKV7 SparkTTS 0.1B (8 Gen 2) 🇨🇳🇺🇸🇯🇵'},
  ),
  'multimodal/sparktts/2.42-260118/rwkv7-0.1B-g1-respark-voice-tunable_ipa-a16w8-8gen3.rmpack': (
    section: 'tts', size: 0.1, bytes: 224710656,
    sha256: 'f6d9902c349c47b094dd50252911acbdef629c8de7964d49197aa53f3a942e78',
    names: {'RWKV7 SparkTTS 0.1B (8 Gen 3) 🇨🇳🇺🇸🇯🇵'},
  ),
  'multimodal/sparktts/2.42-260118/rwkv7-0.1B-g1-respark-voice-tunable_ipa-a16w8-8gen5.rmpack': (
    section: 'tts', size: 0.1, bytes: 223981568,
    sha256: 'e9558b09f7d50af880824ffd5160df443ea94ca2ccc60259af6034fa9548289b',
    names: {'RWKV7 SparkTTS 0.1B (8 Gen 5) 🇨🇳🇺🇸🇯🇵'},
  ),
  'multimodal/sparktts/2.42-260118/rwkv7-0.1B-g1-respark-voice-tunable_ipa-a16w8-8sgen3.rmpack': (
    section: 'tts', size: 0.1, bytes: 224776192,
    sha256: '7bfa17c467befcfc3bd4ab1ed82eba490fbb98a07195a4dfeeec6e748fe4f1e4',
    names: {'RWKV7 SparkTTS 0.1B (7+ Gen 3) 🇨🇳🇺🇸🇯🇵', 'RWKV7 SparkTTS 0.1B (8s Gen 3 & 7+ Gen 3) 🇨🇳🇺🇸🇯🇵', 'RWKV7 SparkTTS 0.1B (8s Gen 3) 🇨🇳🇺🇸🇯🇵'},
  ),
  'multimodal/sparktts/2.42-260118/rwkv7-0.1B-g1-respark-voice-tunable_ipa-a16w8-nocustomop-x2elite.rmpack': (
    section: 'tts', size: 0.1, bytes: 231309312,
    sha256: 'b0852ed9c543e5af5712ef341dadd774eea02beb89a6e1e60ce215326392badb',
    names: {'RWKV7 SparkTTS 0.1B (X2 Elite) 🇨🇳🇺🇸🇯🇵'},
  ),
  'multimodal/sparktts/2.42-260118/rwkv7-0.1B-g1-respark-voice-tunable_ipa-a16w8-nocustomop-xelite.rmpack': (
    section: 'tts', size: 0.1, bytes: 230985728,
    sha256: '49a5e9a59f0e5498256eb3369fd639b41bfd3065fdd6675bc179b0a7081ce42e',
    names: {'RWKV7 SparkTTS 0.1B (X Elite) 🇨🇳🇺🇸🇯🇵'},
  ),
  'multimodal/sparktts/2.42-260118/rwkv7-0.4B-g1-respark-voice-tunable_ipa-a16w8-8elite.rmpack': (
    section: 'tts', size: 0.4, bytes: 502743040,
    sha256: '18b2e8c3cb90111892d1313cda9274f3f374682d80bf5ba7dfd650ced2a4d299',
    names: {'RWKV7 SparkTTS 0.4B (8 Elite) 🇨🇳🇺🇸🇯🇵'},
  ),
  'multimodal/sparktts/2.42-260118/rwkv7-0.4B-g1-respark-voice-tunable_ipa-a16w8-8elitegen5.rmpack': (
    section: 'tts', size: 0.4, bytes: 503140352,
    sha256: '2e94aa65700a74935ed0be098d90fdffda0d453100ae97feb7349222c6fe3431',
    names: {'RWKV7 SparkTTS 0.4B (8 Elite Gen5) 🇨🇳🇺🇸🇯🇵'},
  ),
  'multimodal/sparktts/2.42-260118/rwkv7-0.4B-g1-respark-voice-tunable_ipa-a16w8-8gen2.rmpack': (
    section: 'tts', size: 0.4, bytes: 504598528,
    sha256: '5330177817793da2d0c92ea58faf40afcf32742cdc9e611f258d36472ff7eb2b',
    names: {'RWKV7 SparkTTS 0.4B (8 Gen 2) 🇨🇳🇺🇸🇯🇵'},
  ),
  'multimodal/sparktts/2.42-260118/rwkv7-0.4B-g1-respark-voice-tunable_ipa-a16w8-8gen3.rmpack': (
    section: 'tts', size: 0.4, bytes: 504598528,
    sha256: 'ba20c67d89fc787956b3a961c11ba4473f3ca3278db7a16d1d61d5de7964ddd4',
    names: {'RWKV7 SparkTTS 0.4B (8 Gen 3) 🇨🇳🇺🇸🇯🇵'},
  ),
  'multimodal/sparktts/2.42-260118/rwkv7-0.4B-g1-respark-voice-tunable_ipa-a16w8-8gen5.rmpack': (
    section: 'tts', size: 0.4, bytes: 502738944,
    sha256: '76417c6397cd560992050d904e1b43777ff1efc0177cc088127f7cbe51a2aa6e',
    names: {'RWKV7 SparkTTS 0.4B (8 Gen 5) 🇨🇳🇺🇸🇯🇵'},
  ),
  'multimodal/sparktts/2.42-260118/rwkv7-0.4B-g1-respark-voice-tunable_ipa-a16w8-8sgen3.rmpack': (
    section: 'tts', size: 0.4, bytes: 504664064,
    sha256: '09c761615b8f3279318ea996f09ba8f3686f3b83c2c0a56bec137a04a5000dfb',
    names: {'RWKV7 SparkTTS 0.4B (7+ Gen 3) 🇨🇳🇺🇸🇯🇵', 'RWKV7 SparkTTS 0.4B (8s Gen 3 & 7+ Gen 3) 🇨🇳🇺🇸🇯🇵', 'RWKV7 SparkTTS 0.4B (8s Gen 3) 🇨🇳🇺🇸🇯🇵'},
  ),
  'multimodal/sparktts/2.42-260118/rwkv7-0.4B-g1-respark-voice-tunable_ipa-a16w8-nocustomop-x2elite.rmpack': (
    section: 'tts', size: 0.4, bytes: 521506816,
    sha256: 'ede54d4292b230820685be66e5139615842340f43d9cc58804156944b8b98c79',
    names: {'RWKV7 SparkTTS 0.4B (X2 Elite) 🇨🇳🇺🇸🇯🇵'},
  ),
  'multimodal/sparktts/2.42-260118/rwkv7-0.4B-g1-respark-voice-tunable_ipa-a16w8-nocustomop-xelite.rmpack': (
    section: 'tts', size: 0.4, bytes: 520499200,
    sha256: 'feecbadfab39b0bd2fcf734072175a619e6de203e2d045f2df33c809c3272e6d',
    names: {'RWKV7 SparkTTS 0.4B (X Elite) 🇨🇳🇺🇸🇯🇵'},
  ),
  'multimodal/sparktts/rwkv7-0.1B-g1-respark-voice-tunable-ipa-f16.st': (
    section: 'tts', size: 0.1, bytes: 420157752,
    sha256: '4136957bbb6335e26a0e4c073d9d87858fa9e85293be600ecfe2243e9fe6bf12',
    names: {'RWKV7 SparkTTS 0.1B 🇨🇳🇺🇸🇯🇵'},
  ),
  'multimodal/sparktts/rwkv7-0.1B-g1-respark-voice-tunable-ipa-q8_0.gguf': (
    section: 'tts', size: 0.1, bytes: 233002304,
    sha256: '0de871ed5ee4a51f9d61d82f333811748e444c937cb26d1cbdbec133eec50f50',
    names: {'RWKV7 SparkTTS 0.1B 🇨🇳🇺🇸🇯🇵'},
  ),
  'multimodal/sparktts/rwkv7-0.4B-g1-respark-voice-tunable_ipa-f16.st': (
    section: 'tts', size: 0.4, bytes: 952345792,
    sha256: '80efdc213f5e280a5a59a0a72efb0640ad5fe963326ba796b36ff38848dc0a08',
    names: {'RWKV7 SparkTTS 0.4B 🇨🇳🇺🇸🇯🇵'},
  ),
  'multimodal/sparktts/rwkv7-0.4B-g1-respark-voice-tunable_ipa-q8_0.gguf': (
    section: 'tts', size: 0.4, bytes: 528865856,
    sha256: '6c5d591b80d0f0015b34df475c7e141eaa62293a3934c03824f194fd3f6ec31b',
    names: {'RWKV7 SparkTTS 0.4B 🇨🇳🇺🇸🇯🇵'},
  ),
  'qnn/2.42-260118/rwkv7-g1c-1.5B-MiSS-Roleplay-260116-ctx8192-a16w8-8elite.rmpack': (
    section: 'roleplay', size: 1.5, bytes: 1698222080,
    sha256: '6aff6cc15323189501d144e6023a6312d061d6f7330a8256a63cebf81267b99b',
    names: {'RWKV7-G1c-Roleplay 1.5B (8 Elite)'},
  ),
  'qnn/2.42-260118/rwkv7-g1c-1.5B-MiSS-Roleplay-260116-ctx8192-a16w8-8elitegen5.rmpack': (
    section: 'roleplay', size: 1.5, bytes: 1703571456,
    sha256: '1b0d0736f2de47f3f718facf18806567448adc90d85d9b5e0a39f074a26a7863',
    names: {'RWKV7-G1c-Roleplay 1.5B (8 Elite Gen5)'},
  ),
  'qnn/2.42-260118/rwkv7-g1c-1.5B-MiSS-Roleplay-260116-ctx8192-a16w8-8gen2.rmpack': (
    section: 'roleplay', size: 1.5, bytes: 1700376576,
    sha256: '1deeb8886ed7e9f0900f8972e0016248f990a886fe1eb6ad35dea63e728d1bb1',
    names: {'RWKV7-G1c-Roleplay 1.5B (8 Gen 2)'},
  ),
  'qnn/2.42-260118/rwkv7-g1c-1.5B-MiSS-Roleplay-260116-ctx8192-a16w8-8gen3.rmpack': (
    section: 'roleplay', size: 1.5, bytes: 1700425728,
    sha256: 'f1943aada0c5d9997aa0356c5090db9987058a9f9d666da07fd8e2f7b974aa1b',
    names: {'RWKV7-G1c-Roleplay 1.5B (8 Gen 3)'},
  ),
  'qnn/2.42-260118/rwkv7-g1c-1.5B-MiSS-Roleplay-260116-ctx8192-a16w8-8gen5.rmpack': (
    section: 'roleplay', size: 1.5, bytes: 1694769152,
    sha256: '51d93cb4886d07456124248d7140e6a5654d4fc25162cb4d086c4012b8deff4d',
    names: {'RWKV7-G1c-Roleplay 1.5B (8 Gen 5)'},
  ),
  'qnn/2.42-260118/rwkv7-g1c-1.5B-MiSS-Roleplay-260116-ctx8192-a16w8-8sgen3.rmpack': (
    section: 'roleplay', size: 1.5, bytes: 1700425728,
    sha256: 'da76ceaa2c3929c12fe0e7d1139e9824133186efcaaec48b05a0245be5f6e657',
    names: {'RWKV7-G1c-Roleplay 1.5B (7+ Gen 3)', 'RWKV7-G1c-Roleplay 1.5B (8s Gen 3 & 7+ Gen 3)', 'RWKV7-G1c-Roleplay 1.5B (8s Gen 3)'},
  ),
  'qnn/2.42-260118/rwkv7-g1c-1.5B-MiSS-Roleplay-260116-ctx8192-a16w8-nocustomop-xelite.rmpack': (
    section: 'roleplay', size: 1.5, bytes: 1713008640,
    sha256: 'e3e2038871a9b55f329e263493ff6f20ae85cd9e7e2e7fc78722ad2b0bd38a29',
    names: {'RWKV7-G1c-Roleplay 1.5B (X Elite)'},
  ),
  'qnn/2.42-260118/rwkv7-g1c-2.9B-MiSS-Roleplay-260115-ctx8192-a16w4-8elite.rmpack': (
    section: 'roleplay', size: 2.9, bytes: 2028412928,
    sha256: '09f9b8279915a52c3b8a2950f74e9e94642d1e913b1f5121e068af27e1dcb95a',
    names: {'RWKV7-G1c-Roleplay 2.9B (8 Elite)'},
  ),
  'qnn/2.42-260118/rwkv7-g1c-2.9B-MiSS-Roleplay-260115-ctx8192-a16w4-8elitegen5.rmpack': (
    section: 'roleplay', size: 2.9, bytes: 2025586688,
    sha256: '6920db12bb74b70ad59b0fc531b599eef1305915014cfafaa284cb385d0d12c4',
    names: {'RWKV7-G1c-Roleplay 2.9B (8 Elite Gen5)'},
  ),
  'qnn/2.42-260118/rwkv7-g1c-2.9B-MiSS-Roleplay-260115-ctx8192-a16w4-8gen2.rmpack': (
    section: 'roleplay', size: 2.9, bytes: 2026184704,
    sha256: '2ccdb65ee9ddf41339eee4dbcb8307ca077f31493a31e8264cd88b53cd2fe02b',
    names: {'RWKV7-G1c-Roleplay 2.9B (8 Gen 2)'},
  ),
  'qnn/2.42-260118/rwkv7-g1c-2.9B-MiSS-Roleplay-260115-ctx8192-a16w4-8gen3.rmpack': (
    section: 'roleplay', size: 2.9, bytes: 2026328064,
    sha256: 'e4da89ece9f0c4a52d072c7bfef7769ef87bbedabceb01bb0af340072d6d6428',
    names: {'RWKV7-G1c-Roleplay 2.9B (8 Gen 3)'},
  ),
  'qnn/2.42-260118/rwkv7-g1c-2.9B-MiSS-Roleplay-260115-ctx8192-a16w4-8gen5.rmpack': (
    section: 'roleplay', size: 2.9, bytes: 2028335104,
    sha256: 'bf9bf78028512c4dce82b3d2405944bf0f08cf9384d5a140c1e8602dacd1a591',
    names: {'RWKV7-G1c-Roleplay 2.9B (8 Gen 5)'},
  ),
  'qnn/2.42-260118/rwkv7-g1c-2.9B-MiSS-Roleplay-260115-ctx8192-a16w4-8sgen3.rmpack': (
    section: 'roleplay', size: 2.9, bytes: 2027405312,
    sha256: '61a7a295cd5141e92b9101fe39b0616bbf853148c314da47d727de4148df7066',
    names: {'RWKV7-G1c-Roleplay 2.9B (7+ Gen 3)', 'RWKV7-G1c-Roleplay 2.9B (8s Gen 3 & 7+ Gen 3)', 'RWKV7-G1c-Roleplay 2.9B (8s Gen 3)'},
  ),
  'qnn/2.42-260118/rwkv7-g1c-2.9B-MiSS-Roleplay-260115-ctx8192-a16w4-nocustomop-x2elite.rmpack': (
    section: 'roleplay', size: 2.9, bytes: 2087030784,
    sha256: '23cd926a092bc766ac8586350850b6c621c5bee07b6aaa5443280e34c618209d',
    names: {'RWKV7-G1c-Roleplay 2.9B (X2 Elite)'},
  ),
  'qnn/2.42-260118/rwkv7-g1c-2.9B-MiSS-Roleplay-260115-ctx8192-a16w4-nocustomop-xelite.rmpack': (
    section: 'roleplay', size: 2.9, bytes: 2079379456,
    sha256: '02bcf20c3a0bb777a339772bdc3beff8ea6c5ac81257535d3c2a783bf04408dd',
    names: {'RWKV7-G1c-Roleplay 2.9B (X Elite)'},
  ),
};

// A specialized model with a changed URL must not fall back to generic non-G entries.
bool? specializedCatalogDecision(String section, Map<String, dynamic> row) {
  final url = row['url'];
  final path = url is String && url.startsWith(_repository) ? url.substring(_repository.length) : '';
  final identity = '${row['name']} ${row['fileName']} $url'.toLowerCase();
  final tags = row['tags'];
  final speechCore = tags is List && tags.contains('spark') && tags.contains('core');
  final package = _packages[path];
  if (package == null) {
    if (speechCore || row['name'].toString().toLowerCase().contains('sparktts') || identity.contains('g1-respark') ||
        identity.contains('miss-roleplay') || identity.contains('g1c-roleplay')) return false;
    return null;
  }
  if (package.section != section) return false;
  final fileName = row['fileName'];
  final digest = row['sha256'];
  return package.names.contains(row['name']) &&
      row['modelSize'] == package.size &&
      row['fileSize'] == package.bytes &&
      (fileName == null || fileName == path.split('/').last) &&
      (digest == null || digest == package.sha256);
}
