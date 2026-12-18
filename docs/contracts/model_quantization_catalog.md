# Model Quantization Catalog Contract

This document owns the RWKV App meaning of model quantization work. It governs
how a source checkpoint becomes an artifact that the application can discover,
download, select, and run. Exact live model rows remain in
`remote/latest.json`; this document does not duplicate that mutable matrix.

## SPEC-RWKV-UNCATALOGUED-GGUF-IMPORT — Confirmed Local Import

The native “Import weight file” picker preserves catalogued-file admission.
When configuration has not loaded, import reports that condition separately
from a missing catalog entry. An uncatalogued `.gguf` must first pass the
existing GGUF metadata reader and RWKV architecture recognition rule;
unreadable, malformed and non-RWKV headers are rejected.

Each eligible uncatalogued file requires its own localized confirmation,
showing the complete filename. Simplified Chinese copy is:

- Title: `强制导入未收录模型？`
- Message: `此文件已识别为 RWKV GGUF，但未收录在应用配置单中。强制导入后可能无法加载或正常运行，应用不保证其可用性。是否继续？`
- Actions: `取消`, `强制导入`

Cancellation skips only that file, continues the batch and is not a failure.
Replacing an existing filename requires separate overwrite confirmation;
force-import consent never authorizes overwrite. The shared importer defaults
`allowUncataloguedGguf` to false and revalidates unknown files when enabled.
Both path-backed and bytes-only selections are supported. Temporary files are
cleaned on cancellation, success and failure. Replacement bytes are written
and validated before replacing the original; a failed write preserves it.

The current model directory remains the source of truth. Import adds no
catalog row, database or remote endpoint. Rescanning after import and startup
recovers uncatalogued RWKV GGUF files as `本地模型（未验证）` in weight management
and the chat selector, with existing export, delete and local GGUF load paths.
Desktop listings deduplicate by path. Catalog platform exclusions remain in
effect. Import success means only that the file was saved; it does not promise
runtime compatibility. A failed engine load displays an error and terminates
loading state. Desktop drag/drop, folder addition and ZIP extraction retain
their existing interactions.

Validation covers catalogued and uncatalogued files, invalid headers,
bytes-only input, per-file confirmation/cancellation, mixed batches, separate
overwrite cancellation, failed replacement, rescan/restart, deduplication and
deletion. Android acceptance uses the canonical visible `debug (halo)` App
flow from file selection through chat-page generation and restart recovery;
macOS checks the same import entry and desktop deduplication. Preserve the
screenshot sequence, complete output and actual loaded file identity. These
checks neither judge answer accuracy nor accept other platforms.

## SPEC-RWKV-QUANTIZATION-CATALOG-CONTROL — Catalog-Driven Quantization

For an RWKV App quantization request, inspect the live
`remote/latest.json` and its application consumers before selecting a converter,
backend, output format, or working node. The file is the core application model
catalog and the initial worklist for quantized artifacts, not incidental release
metadata.

### Chat release and equivalent consumer replacement

All published Chat catalogs and bundled fallbacks use G1n for the primary
models and only G1d for 0.1B and 0.4B. Keep RWKV7 and RWKV7a variants
within their original platform and chip limits. Validate the displayed identity, declared size,
download basename and explicit filename independently. Reject stale cached
Chat lists before use and load the bundled fallback. Changes to the Chat
generation must preserve every independent model list. The release manifest
must identify the Chat artifacts and their digests on both mirrors. Check
the build snapshot against the default catalog and compare the packaged
catalog bytes with that validated source before distribution.

The roleplay and TTS catalogs also admit
only their enumerated MiSS-Roleplay G1c and ReSpark speech-core artifacts,
respectively. Match the provider path, name, model size, byte length and any
supplied filename or digest. These packages are never eligible for Chat. An unavailable compatible package
leaves that consumer slot empty. Preserve independent model families in
their own sections. Publish and rollback use the same admission rule.
Verify the unfiltered response at every published build boundary. Coverage
parity is measured separately by size, backend, platform, SoC and variant.

Build 762 initially bundles the two formally verified G1k 1.5B Android NPU
artifacts for Snapdragon 8 Gen 3 and Dimensity 9500. Its fallback catalog and
build-specific snapshot carry `configBuild: 762`. Additional completed G1k
cohorts use the existing remote-configuration update path; they do not require
rebuilding or replacing an already signed App package.

For every additional cohort, verify complete publisher bytes, then identical
formal ModelScope and Hugging Face identities before exposing its rows. Within
each model family and task, a supported platform/SoC consumer shows only the
newest generation for the same model size and inference backend. Quantization
labels do not create an exception for older generations. Order G revisions by
their numeric series and alphabetical suffix, and explicitly dated revisions
by their model revision date, never their upload date. Translation, Neko,
Roleplay and vision components retain their distinct model identities.
Apply this rule to every model section, backend and device. Trim superseded
platform/SoC slots; remove a row when no supported consumer remains. A newer
chip-specific package replaces only devices it actually supports. Debug-only
artifacts do not retire a released consumer. If remaining compatibility cannot
be expressed without overlapping generations, reject publication and require
explicit remaining platform/SoC consumers. The App applies the same newest-
generation selection after device eligibility filtering. Normalize publication
inputs with `tools/bin/model_catalog_generations.dart`; `tools/deploy_latest_json.py`
rejects catalogs that still contain superseded consumers before connecting.
Both use the shared App policy. Apply cleanup to every
currently published build catalog as well as the local fallback catalogs;
archived release versions and weight bytes remain available for provenance.
Existing backend/platform support is retained;
publication does not claim new device, ANE or answer-quality acceptance. The
published G1k tensor-state CoreML CPU/GPU cohort exposes 1.5B and 2.9B
on macOS and iOS 18 or newer, using the same artifact bytes and digests.
Its 7.2B and 13.3B packages remain macOS-only. Every CoreML 7.2B model is
excluded from iOS catalog visibility across all generations and model sections.
Every 13.3B model is excluded from iOS
catalog visibility across all generations, backends and model sections.
Remove `ios` from each such row and remove the row if no supported platform remains.
New G1k CoreML consumers replace matching older G1j and G1i consumers. Catalog visibility
does not establish iPhone runtime, memory, performance or Neural Engine acceptance;
the large models remain subject to each device's available memory.

The complete G1k build-762 catalog includes the published W6 MLX packages for
1.5B, 2.9B, 7.2B and 13.3B. The first three retain their macOS and iOS consumer
scopes; 13.3B remains macOS-only. Each published size replaces both G1j and G1i
MLX rows in the current catalog. Complete-release verification checks this
required backend coverage and the absence of replaced rows, rather than only
counting artifacts already listed in the release manifest. A publication in
progress exposes only independently verified formal packages and records its
remaining required coverage. Catalog removal preserves historical build
snapshots and archived provider payloads.

Its `model_config` rows declare the current artifact matrix through fields such
as model size, quantization, application backend, supported platforms, SoC
limits, URL, file size, digest, tags, date, and debug visibility. The app bundles
this file as its fallback configuration and can replace it with the fetched
remote configuration. `FileInfo` parsing and remote-store filtering then use
the rows for model visibility, compatibility, local-file recognition, download
identity, and integrity metadata.

Exclude MediaTek-specific 7.2B and 13.3B model entries from the active
download catalogs, including the online `latest.json`, all published build
configurations, and the bundled fallback for future releases. This includes
MTK backends and MediaTek-only SoC rows. Preserve generic model entries,
other vendors, and other sizes. Apply the exclusion to catalog rows so
existing app versions pick up the change through their usual config refresh.

Every maintained `chat.model_config` row must declare at least one platform.
When a platform update leaves `platforms: []`, remove the entire model row
from the catalog instead of retaining an entry without a consumer.

From build 755, a remote or cached configuration replaces the bundled catalog
only when its integer `configBuild` equals the running App build number. An
unversioned, older, or future-build response is ignored and the matching bundled
catalog remains usable. This prevents a server's older `latest.json` fallback
from removing the current release's models. Publishing build-755 configuration
requires the same marker in `755.json` and `latest.json`; preserve the previously
published catalog as `754.json` before changing the server's latest fallback.

The catalog `quantization` field is a user-facing weight label, but named
technical formats remain distinguishable from generic weight-width aliases.
Every bundled build catalog and the `latest.json` fallback apply the following
normalization boundary:

- preserve named formats such as `Q4_K_M`, `NF4`, `Q6_K`, `Q8_0`, `LUT4`,
  `LUT6`, `LUT8`, `FP16`, and `BF16`, using their conventional uppercase spelling
- use `W4` for generic `INT4`, `4-Bit`, `w4a16`, `a16w4`, and equivalent
  activation/weight-order aliases
- use `W6` for generic `INT6`, `6-Bit`, `w6a16`, `a16w6`, and equivalent aliases
- use `W8` for generic `INT8`, `8-Bit`, `w8a16`, `a16w8`, and equivalent aliases
- keep existing `W4`, `W6`, and `W8` values unchanged
- preserve previously unseen technical format names until an explicit product
  ruling adds a display alias

Do not infer a `Wn` label solely from a digit embedded in a named format.
`Q6_K` and `Q8_0` retain their GGUF scheme identities, and `LUT6` does not imply
`W6`. G1f and G1i Core ML mixed INT4/LUT6 artifacts display `W4` because their
approved primary projection weight label is W4; that model-specific decision
does not convert standalone LUT formats into generic W labels. Artifact
filenames, URLs, immutable manifests, conversion records, and runtime evidence
continue to retain their exact technical schemes.

Capability tags are executable catalog contracts, not descriptive labels. In
particular, the VL `thinking` tag is governed by
`SPEC-RWKV-VL-THINKING-CAPABILITY`: only a VL cohort verified to support the
configured on/off prefixes may carry it, every required row in that cohort must
carry it, and the See UI derives both control visibility and the model-list
`Thinking` capability tag from the loaded or listed core row.

A catalog `backend` identifies the intended application consumer. Conversion
libraries, accelerators, and host compute are implementation choices selected
only after the required catalog rows are known. Existing MNN entries for other
models do not make MNN a default quantization target. CUDA availability on a
conversion host does not make CUDA an RWKV App output or catalog target unless
an explicit product requirement and consumer path say so.

The current contents of `remote/latest.json` are runtime data. Adding a local or
debug row is evidence of intended availability only; it does not by itself prove
that the artifact was produced, uploaded, downloadable, loadable, accepted on a
declared platform, or approved for release.

Catalog platform values name real consumer operating systems. `macos_debug` is
not a valid product platform and must not appear in current or retained catalog
JSON or in platform-filtering code. Debug or experimental state, when genuinely
needed, uses separate lifecycle metadata and never creates a synthetic
operating-system name.

Build 765 carries the already published build-763 model matrix forward, with
`configBuild: 765` in its bundled fallback and build snapshot. It retains all
217 model rows and the 40 formal G1k artifacts, including the accepted CoreML
1.5B and 2.9B macOS/iOS artifacts and macOS-only 7.2B and 13.3B artifacts.
Earlier-generation and retired VL rows already removed from the current
catalog remain removed. This is catalog continuity, not new model acceptance.

### Verified Weight Discovery, Download, And Load Flow

The application resolves catalog weights through the following path:

1. `P.app.syncConfig()` first loads the sandbox copy, or the bundled
   `remote/latest.json` when no sandbox copy exists. Unless remote configuration
   is disabled, it then requests `GET <Config.domain>/get-demo-config`, replaces
   the active configuration with a successful response, persists that response,
   and re-runs model discovery and local-file checks. The default
   `Config.domain` is `https://api.rwkv.halowang.cloud`.
2. `P.remote.syncAvailableModels()` parses each demo's `model_config` rows through
   `FileInfo.fromJSON()`. The catalog URL path basename becomes the local file
   name; backend, platform, SoC, debug visibility, declared byte size, optional
   digest, and other row metadata determine visibility and downstream behavior.
   When the local-model scanner de-duplicates an exact GGUF file name against
   catalog rows, only rows that support the current operating system may hide
   that local file. A catalog row limited to other platforms must not make a
   manually supplied local GGUF disappear from the current platform's picker.
3. Relative catalog URLs are resolved by the user-selected download source. The
   reviewed catalog uses Hugging Face-style relative namespaces. The legacy
   `mollysama/rwkv-mobile-models/resolve/main/...` namespace maps to
   `models/RWKV/rwkv-mobile-models/resolve/master/...` on ModelScope. Formal G1i
   rows use `HaloWang/rwkv-weights/resolve/main/...` and map to
   `models/HaloWang1991/rwkv-weights/resolve/master/...` on ModelScope. Hugging
   Face uses the relative path unchanged, while AIFastHub or HF Mirror apply
   their own host and download suffix. Chinese locales default to ModelScope;
   other locales default to Hugging Face. The UI can select ModelScope,
   AIFastHub, HF Mirror, or Hugging Face.
4. Absolute `http://` or `https://` catalog URLs bypass the selected source and
   are used unchanged. Such rows must therefore be reviewed as direct endpoints,
   not assumed to inherit the selected mirror's transport or namespace policy.
5. `P.remote.getFile()` creates an `rwkv_downloader` task from the resolved URL
   to the model target path and supplies the row's declared byte size as the
   accepted size. A custom desktop model directory overrides the default.
   Otherwise Windows uses `<executable directory>/models` unless sandbox mode is
   enabled, macOS and Linux use `<documents>/models`, and mobile uses
   `<documents>/rwkv_chat_models`.
6. Starting chat passes the local model path, the catalog backend, and the
   bundled `assets/config/chat/rwkv_vocab_v20230424.txt` tokenizer through a
   typed `LoadRWKVModel` request to the local `rwkv_mobile_flutter` adapter. The
   adapter selects the backend-specific native load call, reports progress and
   terminal `LoadModelSteps`, and returns a non-negative model ID only after the
   native runtime reports a successful load.

In compact form, the owned flow is:

```text
bundled or cached catalog -> remote config override -> FileInfo/filtering
-> selected mirror or direct absolute URL -> rwkv_downloader -> local model file
-> LoadRWKVModel -> rwkv_mobile_flutter isolate -> native backend -> model ID
```

The catalog and download path currently establish local presence by declared
byte size, not content identity. `FileInfo` parses an optional `sha256`, but the
inspected download and local-file checks do not enforce it. Downloader
initialization also currently enables `allowAllSsl`; successful HTTPS transfer
must therefore not be represented as certificate-verified artifact provenance.
Download completion, runtime load completion, representative generation, and
real-device acceptance remain separate evidence states.

## SPEC-RWKV-PALM-RUNTIME — Palm As An Optional Bundled Backend

Palm is an optional CPU inference backend selected by the catalog value `palm`.
It is compiled into the ordinary RWKV Chat native runtime artifacts for
Android, iOS, macOS, Windows, and Linux. Palm remains independently selectable;
it is not an implicit fallback for models that declare another backend, and it
is not downloaded or replaced as executable code after App installation.

Palm `.mollm` packages remain external model resources and follow the existing
catalog, download, local-file, and `LoadRWKVModel` flow. Model bytes must not be
bundled into an App package. One exact `.mollm` artifact may be shared across
platform rows only when its URL, byte size, SHA-256, package format, and model
semantics are identical and loading plus generation are accepted separately on
each claimed platform.

The initial backend is CPU-only. Architecture-specific SIMD dispatch may change
performance, but it does not change model identity. Apple Metal, CUDA, Vulkan,
QNN, CANN, and other accelerator paths remain separate capabilities and must
not be inferred from Palm CPU availability.

Palm model visibility also requires the installed native library to enumerate
the `palm` backend. On Android and Linux ARM64 that enumeration is gated by the
CPU's dot-product and FP16 arithmetic support. Unsupported devices must not be
offered Palm as a runnable model.

## G1J 4.8.0 Distribution Scope

The 4.8.0 G1J target cohort contains 45 distinct artifacts from the 20260831
context-16384 1.5B, 2.9B, 7.2B and 13.3B checkpoints. Its quantization choices
are fixed per generation, model size, backend and compatible SoC target:

| Backend | 1.5B | 2.9B | 7.2B | 13.3B |
| --- | --- | --- | --- | --- |
| llama.cpp | Q6_K | Q4_K_M | Q4_K_M | Q4_K_M |
| WebRWKV | NF4 | NF4 | NF4 | NF4 |
| MLX | INT6 | INT6 | INT6 | INT6 |
| CoreML | INT4/LUT6 mixed, 1 chunk | INT4/LUT6 mixed, 2 chunks | INT4/LUT6 mixed, 2 chunks, CPU/GPU Decode | Deferred |
| Palm CPU | W4MixG128, calibrated clipping, ctx256 | W4MixG128, calibrated clipping, ctx256 | Excluded | Excluded |
| QNN | A16W8, 11 artifacts | A16W4 LPBQ b32, 10 artifacts | A16W4 LPBQ b32, 4 artifacts | Excluded |
| MTK NP7 / MT6989 | A16W8 | Excluded | Excluded | Excluded |
| MTK NP9 / MT6993 | A16W8 | A16W4 VSQ32T8 | Deferred | Deferred |

Generic catalog labels remain `W4`, `W6` and `W8`; artifact identities retain
the full technical recipe. The 13.3B rows exclude iOS, and CoreML 7.2B remains
macOS-only. Other existing G1i platform and SoC mappings provide the intended
consumer scope; they do not transfer G1i runtime acceptance to G1J. Compatible
SoC aliases may share one artifact without creating an additional quantization
choice. Existing G1i rows remain available outside the Windows, Android, and
Linux supersession scopes below while G1J promotion and consumer verification
are incomplete.
Build-754 configuration retains its legacy G1i cohort.

This is an explicitly scoped partial release. MTK NP9 7.2B and 13.3B are
deferred, so those devices receive no G1J NP9 artifact for those sizes in this
cohort. Existing 1.5B NP7/NP9 and 2.9B NP9 targets remain included. CoreML 13.3B,
larger Palm variants, and QNN 13.3B are not added. The original Palm W4,
Palm W8, the damaged G1J 2.9B / 8 Gen 3 W4 file, its W8 experiment, and
G1J 2.9B Q8_0 are not selected.
The selected 8 Gen 3 repair retains the W4 recipe.

The repaired Palm 1.5B and 2.9B weights replace all Palm W8 rows in build 755
and `latest.json`. Their public names and quantization labels use `W4`;
calibrated clipping remains technical recipe metadata. The repair preserves
the W4MixG128 graph and bit-width allocation and uses new `r20260910` artifact
basenames so cached original W4 files cannot satisfy the new catalog entries.
The existing 4.8.0 runtime loads these external weights without an App update.
Windows chat-page acceptance covers readable responses without prompt echo or
gibberish; it does not evaluate semantic accuracy or establish acceptance on
other platforms. Both formal providers must contain the exact verified bytes
before either current catalog exposes the replacement.

`release.json.weights.artifacts` records all 45 target identities and their
intended catalog mappings. `weights.artifactCount` counts selected artifacts,
not successful uploads or JSON rows. A target with no populated distribution
URL has `distribution: null` and remains outside `remote/latest.json` until
its exact bytes are uploaded and verified; its absence blocks cohort
completion without silently deleting the target. The selected repair digest
is `65a26f52ad7a06a22d1214f6b828fe0a4792df6a1df4835c517eed2c5796f98b`.
The formal catalog contains all 45 distinct files, including the selected
repair artifact; the two shared 7+ Gen 3 mappings make 47 G1J catalog rows.

G1J formal publication includes ModelScope and Hugging Face. Each selected
artifact is published at the same relative path with the same size and SHA-256
on both formal repositories before its catalog row enables both providers.
Formal rows use the existing source-selectable
`HaloWang/rwkv-weights/resolve/main/` schema and preserve the exact size and
SHA-256; release metadata retains the independently verified immutable
provider revisions. Unpromoted artifacts retain populated absolute ModelScope
TMP URLs at immutable revisions with `availableIn: ["modelscope"]` until both
formal mirrors are verified. A TMP URL is not formal promotion.
All provider uploads use complete verified local publisher files. Existing
Apple-format weight bytes may be distributed, but macOS, iOS and iPadOS
platform validation is outside this publication. Catalog preparation and
publication do not establish runtime acceptance of every artifact on every
listed platform.

### Additional PALM G1J Prerelease Weights

The later PALM G1J W4 cohort adds 7.2B and 13.3B to `latest.json` through
verified immutable ModelScope TMP URLs. The 7.2B row supports Android, Windows,
Linux and macOS; the 13.3B row supports Windows, Linux and macOS. Neither row
declares iOS, and 13.3B does not declare Android. These entries use the same
W4MixG128 calibrated-clipping precision allocation as the smaller PALM models.
They remain separate from the frozen 45-artifact formal 4.8.0 cohort and its
build-755 catalog. Their TMP availability does not establish formal promotion
or platform runtime acceptance. Adding these entries does not require changing
the build-755 snapshot or the original release manifest.

### Windows G1J Supersession

For build 755 and the current `latest.json`, G1J replaces every Windows G1i
consumer slot with an available G1J counterpart of the same model size,
backend, quantization, and supported SoC scope. This covers llama.cpp and
WebRWKV at 1.5B, 2.9B, 7.2B, and 13.3B, plus QNN at 1.5B, 2.9B, and 7.2B
for the Snapdragon X Elite and X2 Elite SoC groups.

Remove `windows` from shared G1i platform lists and remove Windows-only G1i
rows when no consumer remains. Preserve other platforms, G1J artifact
identities, and build-754 or older compatibility catalogs. Publish both
`latest.json` and `755.json` so build-specific configuration selection applies
the same replacement. Remote weight artifacts retain their existing identities.
This catalog visibility change does not assert new device acceptance.

### Android G1i Removal

Build 755 and the current `latest.json` omit every Android G1i chat consumer
slot. Remove `android` from shared platform lists, and remove the entire chat
row when its platform list becomes empty. This includes all Android G1i QNN
and MediaTek rows and the Android scope of the shared llama.cpp rows.

Keep the Windows G1J supersession in effect and preserve the remaining macOS
and iOS consumers; Linux follows the removal rule below. Existing G1J rows retain their complete identities
and platform scopes. Publish `latest.json` and `755.json` together; build 754
and earlier compatibility catalogs retain their legacy cohorts.

### Linux G1i Removal

Build 755 and the current `latest.json` omit every Linux G1i chat consumer
slot. Remove `linux` from the shared llama.cpp rows for 1.5B, 2.9B, 7.2B, and
13.3B, preserving their supported Apple consumers. Remove the entire chat row
if its platform list becomes empty. Keep the Windows and Android removals in
effect, retain existing G1J identities and consumer scopes, and publish both
current configuration files. Build 754 and earlier compatibility catalogs
retain their legacy Linux G1i cohorts.

## SPEC-RWKV-QUANTIZATION-DELIVERY — Artifact Publication And App Acceptance

Quantization delivery proceeds against an explicit catalog cohort:

1. identify the exact source checkpoint and its digest
2. define the intended `latest.json` rows, including model size, quantization,
   application backend, platform or SoC limits, and debug or release visibility
3. produce the artifact cohort with a reproducible conversion recipe and record
   file identities, sizes, and digests
4. synchronize each intended catalog row without silently adding unrelated
   formats or backends
5. validate JSON parsing, `FileInfo` mapping, platform and SoC filtering, local
   recognition, download identity, file size and digest behavior
6. record catalog publication and device runtime acceptance as independent
   states; when download, loading, generation, or performance acceptance is
   claimed for a platform or device, verify it through the canonical App's
   visible user-facing UI under
   `SPEC-RWKV-CHAT-VISIBLE-UI-E2E-ACCEPTANCE`

Uploading artifacts, deploying a new remote catalog, or promoting debug rows to
release visibility are separate distribution actions and require explicit
authorization. Exact-device visible-UI acceptance is not a prerequisite for an
explicitly authorized artifact or catalog publication when immutable artifact
identity, size and digest, formal distribution sources, catalog parsing and
filtering, and compatibility with the already released application/runtime
contract are verified. Publication alone is not application, download,
runtime, generation, device, or performance acceptance, and no such claim may
be made until its independent acceptance is complete.

`remote/latest.json` is the core catalog, but specialized consumers can require
additional application mappings. For example, a VL model row may also require
the mappings governed by `docs/architecture/vl-model-update-guide.md`. Those
additional surfaces must be checked when the selected cohort needs them.

## G1i Formal Supersession Policy

G1i is the formal catalog generation for equivalent G1h slots and for the
specifically approved G1g slot below. A replacement must not change the
application consumer contract: model size, quantization, backend, artifact
shape, platform and, when applicable, SoC limitation must match.

Promoting a G1i row uses only real product platform names and declares only the
consumer operating systems that the App intentionally supports for that model
size and backend. Reusing exact weight bytes across Apple consumers does not
require every Mac-compatible model to appear on iPhone or iPad. Do not hide an
approved platform behind a Debug-only pseudo-platform, and do not add `ios`
solely because the same artifact lineage is used on macOS. Record load,
generation, performance, cache, memory, and device limitations as separate
runtime evidence. Remove the corresponding G1h row when its complete
compatibility scope is replaced. When one G1h row also covers platforms not
declared for G1i, narrow the G1h platform list to the unmatched scope instead
of removing the row. Retain G1h rows for unique backends, platforms or SoCs
until an equivalent G1i artifact and consumer contract are available.

The identified earlier-generation replacements include the G1g 1.5B, 2.9B,
and 7.2B Apple MLX `W6` rows plus the G1g 7.2B Android QNN `W4` RMPacks for
Snapdragon 8 Gen 3 and 8s Gen 3. The artifact filenames retain their exact
six-bit MLX and `a16w4` schemes. The formal G1i rows occupy those complete
slots, so the duplicate G1g rows are removed. Other G1g rows remain available
when they target a SoC or consumer slot not declared by an equivalent formal
G1i row.

The current G1i Apple catalog exposes the non-QNN llama.cpp, WebRWKV, and MLX
rows for 1.5B, 2.9B, and 7.2B on both macOS and iOS. G1i 13.3B is intentionally
unsupported on iPhone and iPad, so its non-QNN Apple catalog scope includes
`macos` and excludes `ios`. Legacy G1i mobile Snapdragon QNN rows are
Android-only, and legacy Snapdragon X Elite and X2 Elite QNN rows target
Windows; both scopes are removed from build 755 and the current `latest.json`
under the supersession rules above. Catalog visibility is the user-facing selection contract and is not a
claim that every declared size or backend has passed runtime or performance
acceptance on every Apple device. Those outcomes remain separately recorded and
never justify inventing `macos_debug`, adding an unsupported iOS entry, or
silently removing an approved platform.

The legacy Android G1i QNN catalog exposes 1.5B for Snapdragon 8 Elite Gen5,
8 Gen 5, 8 Elite, 8 Gen 3, 8s Gen 3, 7+ Gen 3, 8 Gen 2, 8+ Gen 1, 888, and
778. It exposes 2.9B for the same set except 778. Where an approved artifact
has identical bytes for more than one compatible SoC, each SoC keeps its own
catalog row and shares the immutable URL, size, and SHA-256 identity.

The legacy Windows G1i QNN catalog exposes 1.5B and 2.9B for Snapdragon X
Elite, X Plus, and X1 through the X Elite artifact, and for Snapdragon X2 Elite
Extreme, X2 Elite, and X2 Plus through the X2 Elite artifact. These rows replace
the equivalent G1h Windows QNN slots. Their formal artifact publication and
catalog visibility do not claim exact-device runtime or performance acceptance.

The earlier Windows G1i 7.2B QNN test cohort was exposed to those same
Snapdragon X and X2 SoC groups through the online `latest.json` while its bytes
remain in `HaloWang1991/rwkv-weights-tmp`. Each such row must use the exact
anonymous HTTPS ModelScope resolve URL at a 40-hex immutable revision, stay
under the `artifacts/` namespace, declare `availableIn: ["modelscope"]`, and
match the independently verified byte size and SHA-256. The direct absolute URL
intentionally bypasses the user's selected mirror for this ModelScope-only test
cohort. Catalog publication remains pre-release visibility, not formal artifact
promotion or device runtime acceptance; formal promotion replaces the row with
the byte-identical source-selectable dual-repository URL. These legacy Windows
G1i QNN slots are superseded by G1J in build 755 and the current `latest.json`.

The legacy Android G1i MediaTek catalog exposes the 1.5B `W8` NP7 artifact
for Dimensity 9300 and the 1.5B `W8` plus 2.9B `W4` NP9 artifacts for
Dimensity 9500. The Dimensity 9300 1.5B row replaces its equivalent G1h NP7
slot. There is no formal Dimensity 9300 2.9B G1i catalog row in this cohort.
Formal artifact publication and catalog visibility remain separate from
exact-device loading, generation, and performance acceptance.

The G1i 1.5B `Q6_K` and the 2.9B, 7.2B, and 13.3B `Q4_K_M` llama.cpp artifacts
retain those named catalog labels. In legacy Linux catalogs, each G1i scope
replaces only the equivalent G1h size and technical quantization
slot after the exact G1i bytes have been discovered, loaded, and used for
representative generation through the canonical Linux App UI. G1h rows for
other backends, platforms, or SoCs remain available until an equivalent G1i
consumer contract independently passes its acceptance boundary. The G1i Linux
consumer scopes are removed from build 755 and the current `latest.json` under
the Linux removal rule above.

The explicit human rulings on 2026-08-22 authorize formal publication of the
accepted G1i CoreML 1.5B and 2.9B artifacts for macOS and iOS, followed by a
separate macOS-only formal partial release of the accepted 7.2B artifact. The
formal G1i 1.5B and 2.9B rows fully replace the matching G1f CoreML consumer
slots, so the superseded G1f rows are absent from the current bundled
`latest.json`, build-752 catalog, and their production selectors. Historical
build-743 and build-750 catalog snapshots remain unchanged, and delisting does
not delete the legacy provider artifacts. Promote each exact accepted cohort
through immutable TMP identity first to
formal ModelScope and then byte-identically to Hugging Face, verify both
providers anonymously, and expose source-selectable formal URLs with size and
SHA-256 identity in the bundled `latest.json` plus the production `latest.json`
and `752.json`. These formal rows do not use Debug lifecycle metadata. Build
752 and the latest fallback must both return the rows so RWKV Chat 4.7.0 and
4.7.1 can discover and download them. The 7.2B row declares only `macos` and
must not acquire iOS availability through the shared Apple weight lineage.

This publication is explicitly backend-scoped and partial. The retained macOS
visible performance and runtime evidence supports the formal artifact choice;
exact-device iOS load, generation, cache, memory, and performance acceptance
remains unverified and must not be inferred from shared Apple bytes or catalog
availability. Existing required G1i MediaTek rows also retain their independent
runtime-acceptance status, so this delivery is not a standard complete Chat
weight release. The formal 7.2B package is compatible with the released 4.7.0
and 4.7.1 config parser because unknown YAML keys are ignored, but those native
runtimes still load Decode and Prefill with CPU and Neural Engine. Catalog
publication to those versions therefore does not deliver the separately
measured CPU-and-GPU Decode speedup; that execution placement requires a later
App/runtime release. The 13.3B CoreML row remains a local Debug canary outside
formal or online publication and remains excluded from iOS.

This supersession changes catalog selection, not artifact identity or remote
distribution state. Every promoted G1i row must retain a source-selectable
relative URL plus its size and SHA-256 identity metadata. It must not pin an
absolute ModelScope or Hugging Face endpoint because that bypasses the user's
download-source selection. Deploying the bundled catalog to the remote
configuration service remains a separate authorized action.
