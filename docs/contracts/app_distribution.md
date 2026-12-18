# App Binary Distribution Contract

## Apple candidate 4.9.4

Build 769 targets iOS and macOS. Its bundled and build-specific catalogs
carry forward the build 768 model selection with the new build identifier.
Local Chat prefers plain Metal for compatible 2.9B W6 weights on arm64
iPhone, iPad and Mac with iOS or iPadOS 18+ or macOS 15+, Apple GPU family 7
or newer, and sufficient available memory (3 GiB for plain Metal, 4 GiB
with the optional draft). Keep MLX selectable and use it when
the runtime cannot qualify the device or model, or a previous accelerated
load was interrupted. A successful manual retry restores automatic selection.
Speculative decoding is opt-in and marked as in development.

The release manifest pins the Apple runtime separately from the public
native tag used on other platforms. It identifies the engine source
snapshot and both native archives by SHA-256. Both Apple bundles must
exclude draft weights and archives. Use the on-demand G1d cache only after
the user chooses speculative decoding. Older bundled-only providers must
not offer this option. Keep
`sources.json` with both archives. Verify the directory offline with
`python3 scripts/release_identity.py --verify-apple-archives DIR`. Stage them
with `python3 scripts/release_identity.py --stage-apple-runtime DIR` in a
clean build workspace with the pinned sibling adapter. Use the same DIR
as `RWKV_APPLE_RUNTIME_DIR` during Apple preparation. A local candidate
can be staged before publication. The public Apple continuation still
requires matching native hashes in the pinned adapter release and a
published base. Local overrides are forbidden. Missing or changed files stop the build. This does
not enable a store submission, a weight rollout or an update prompt.

## Release 4.9.3

Version 4.9.3 uses build 768 across Android, iOS, macOS, Windows x64/ARM64
and Linux x64. It adds appearance themes, simplifies chat web search, restores
interactive iOS back gestures and includes the model ZIP extraction and macOS
installer fixes. Flutter, adapter and native archives retain their pinned
identities from 4.9.1.

The release bundles a compatible fallback and publishes the current online
model selection under build 768. The iOS update prompt follows public App
Store availability.

## Release 4.9.1

Version 4.9.1 uses build 766 and Flutter 3.47.5. It expands optional
chat web search, source links and search details, and makes G1 generation labels
clearer in model selection. The release retains the 4.9.0 adapter and pinned
platform archives and the same package, signing and distribution matrix.

Keep the bundled model fallback compatible and carry the current online model
availability forward under the new build identity. Existing model weight and
package bytes retain their published identities. Retain the 4.9.0 release notes
in the same series in all six locales.

## Release 4.9.0

Version 4.9.0 uses build 765 and Flutter 3.47.5, retaining the complete
Android, iOS, macOS, Windows x64/ARM64 and Linux x64 package and distribution
matrix. The App consumes adapter 22dd913d014a7b5fbdfbfaf273ca91b81a80e3fa
and its independently pinned platform archives. Android advances to
4.9.0-native.1; macOS and Windows x64 retain their verified 4.8.6-native.2
artifacts. Other platform archives keep their independently recorded identities.

This release includes the accepted macOS compiled decode and eight-row WKV
execution improvements, Windows CPU fallback scheduling and CUDA resource
handling, Android CPU scheduling and WKV slow-path improvements, QNN model
resource cleanup, scoped generation repaint, and visible/native sampler
parameter consistency. It does not enable the unadopted iPhone experiments or
promise a general model-loading speedup. Native benchmark results do not
establish packaged App performance percentages.

The immutable App tag is `4.9.0+765`; package names retain semantic version
`4.9.0` and build `765`. The optional release manifest `tag` defaults to
`version` for historical releases and must equal either `version` or
`version+build`. Release checks reject a bundled or build-specific catalog
whose `configBuild` differs from the App build.

Keep the existing compatible model catalog and immutable weight artifacts;
this App release does not publish a new weight cohort. Publish the eight
direct-download packages through GitHub, Hugging Face and ModelScope, the
Android APK through Pgyer, and matching builds to App Store, external
TestFlight and Google Play production review. Preserve APK and Play AAB
signing continuity separately. Version 4.9 starts its own release-note series;
retain the complete published 4.8 series in all six locales.

Windows chat and performance acceptance is explicitly waived for this release
and remains unperformed. Package identity, resources, signatures and channel
verification still apply. Store submission and public availability are recorded
separately, including any platform review or account prerequisite.

## Release 4.8.6

Version 4.8.6 uses build 763 and Flutter 3.47.5, retaining the Android, iOS,
macOS, Windows x64/ARM64 and Linux x64 package and distribution matrix.
It includes generation-response synchronization, final-response persistence,
thinking-boundary history fixes, and model-loading and preparation improvements.
The reviewed native source includes platform CPU scheduling and copy-path
improvements, MLX execution improvements and optional CUDA optimizations.
Public performance claims require the corresponding packaged App path to be
accepted; native benchmarks alone do not establish an App speedup. Standard
desktop packages retain their declared GPU backends.

Preserve the existing complete 40-artifact G1k catalog and its 42 consumer rows;
this release does not introduce another model-weight cohort. Keep all published
4.8.x sections in all six release-note locales. Freeze the exact adapter commit,
immutable native release and archive/member digests before package builds.
Verify packaged resources, signatures, provider parity, visible App behavior,
website download and changelog surfaces separately. Submit the matching iOS
build to App Store review and public TestFlight, and the matching AAB to Google
Play production review; submission is distinct from public store availability.

## Release 4.8.5

Version 4.8.5 uses build 762 and Flutter 3.47.5, retaining the complete Android, iOS, macOS, Windows and Linux
package and distribution matrix. The shared parser repair and unchanged complete
dictionary must enter every platform package. Freeze dictionary size and SHA-256
in `release.json.resources.filter`; release CI must reject missing decryption,
empty placeholders and packaged resource mismatches. Public notes describe the
normal-conversation interruption fix without exposing internal rule changes.
G1k replaces corresponding existing consumer slots through formal ModelScope
and byte-identical Hugging Face. Preserve unsupported and untouched old slots
and immutable historical catalogs. Upload App Store and public TestFlight builds
and submit Google Play production for review; store review completion remains
independent of those submissions.

## Release 4.8.4

Version 4.8.4 uses build 761 and Flutter 3.47.5, retaining the complete
Android, iOS, macOS, Windows and Linux package and distribution matrix.
It fixes Android roleplay GGUF model-loading crashes by using ggml's pthread
pool, improves desktop CPU inference defaults, and improves WebRWKV GPU
compatibility and generation on supported Adreno and Mali devices.
Pin the affected Android, Windows and Linux native archives to the reviewed
release-compatible engine source and verified archive and file hashes.
Apple builds retain their existing native archive identities.
Core AI and new model-weight publication remain outside this release.

Use native Flutter/platform build and provider tools; Fastlane remains retired.
Generate localization from committed ARB files with pinned `intl_utils` 2.8.14
before platform builds. Verify the changed runtime paths in the canonical
visible App's chat page, using the exact VS Code `debug (halo)` launch for
physical-device Debug sessions. Native benchmarks and package checks remain
engineering evidence and do not replace App acceptance.
Prepend the approved three-item 4.8.4 section in all six locales while preserving
the complete 4.8.3, 4.8.2, 4.8.1 and 4.8.0 history. Freeze `release.json`,
adapter revision and native hashes before packaging, signing and publication.
Verify direct downloads, review submissions and public store availability
separately; pending review is not public availability.

## Release 4.8.3

Version 4.8.3 uses build 759 and Flutter 3.47.5, retaining the existing
Android, iOS, macOS, Windows and Linux package and distribution matrix.
The release includes confirmed import of uncatalogued RWKV GGUF models,
Dimensity 9500 generation performance improvements and iOS startup compatibility.
The Android native archive carries the reviewed NP9 optimization on the
release-compatible engine baseline; other platforms retain their existing
native bytes. Freeze the exact Android archive identity in the adapter manifest.
Core AI and new model-weight publication remain outside this release.

Use native Flutter/platform build and provider tools; Fastlane remains retired.
Generate localization from the committed ARB files before every platform build
with pinned `intl_utils` 2.8.14 and `dart pub global run intl_utils:generate`
after dependency resolution. Generated files
remain local build inputs. Preserve the approved 4.8.2, 4.8.1 and 4.8.0 sections
in all six locales of the cumulative 4.8.3 notes. Packaging, signing and channel
verification remain required. New device/model acceptance is explicitly waived
for this release; do not describe the waiver as a passed acceptance result.

## Release 4.8.2


RWKV Chat 4.8.2 delivery uses the same reviewed App source, dependency
lock and development toolchain, with platform builds on their respective hosts.
Use `.flutter-version`, `node tools/check_flutter_toolchain.mjs` and
`node tools/flutter.mjs` for that toolchain. Windows can be operated from the
coordinating client; a separate planning Agent is not a build requirement.

Fastlane was retired for this release. Use Flutter's native build commands,
the platform packager
and the existing provider upload scripts. Before any new release effect, freeze
the new version/build and toolchain in `release.json`, pin the reviewed adapter
and native artifacts, and verify the exact source snapshot on both hosts.
Keep host credentials, signing state and build caches local. Publish only after
the selected platform packages and distribution channels have been verified;
development synchronization and successful Debug launches alone are not release
acceptance. Preserve previously published release identities.

Version 4.8.2 uses build 758 and Flutter 3.47.5. Android, iOS, macOS, Windows
and Linux use the same reviewed App commit and pinned adapter/native libraries.
Android retains the 16 KB-aligned MTK libraries shipped in the preceding Play
release, with their own immutable archive pinned in the adapter manifest.
Other platform native files retain their existing digests.
Core AI experiments are excluded. Public release notes are “性能优化” and their
translations.

## SPEC-RWKV-APP-BINARY-DISTRIBUTION

RWKV App release automation publishes each supported direct-download package to
the existing Hugging Face dataset and to a dedicated public ModelScope dataset.
Both providers must use the same platform directory, artifact filename, version,
build number, and artifact bytes. GitHub Release and store-specific channels
remain independent distribution surfaces.

Build the macOS DMG from the signed app with
`python3 scripts/package_macos_dmg.py "<path to RWKV Chat.app>" "<output.dmg>"`.
The image must contain the app and an `Applications` link to `/Applications`
in the same Finder window. Verify the mounted image before signing and
notarizing the DMG for publication.

The default ModelScope dataset is `HaloWang1991/rwkv-chat` on the `master`
branch. Deployments may override the endpoint, repository ID, or revision by
environment variable without changing the artifact mapping contract.

GitHub Actions builds the declared Android, Linux and Windows release packages.
Use native Flutter and platform tools for local builds, signing and packaging,
and the provider upload tools for publication. Authentication tokens are supplied only through
runtime secrets and must never be written to tracked files or command output.

The bundled `.env` contains only the runtime `x-api-key`. Keep signing,
provider-upload and server credentials outside App resources. The shared
`node tools/flutter.mjs` entrypoint rejects other `.env` entries without
printing their values. Inspect the packaged environment asset before any
distribution; a source configuration check alone is insufficient.

App publication authorizes the declared installer packages and channels. It does
not authorize publishing build receipts, provenance JSON, logs, local paths or
other internal evidence. Keep those records locally under Git-ignored paths;
publishing additional material requires an explicit, separately scoped user
request. GitHub package upload entrypoints accept only the supported RWKV Chat
APK, macOS DMG, Linux x64 tar.gz/AppImage and Windows x64/ARM64 ZIP/installer
filenames, and reject metadata before any release mutation. Wildcard batches
must pass that check in full before uploading their first file.

Before creating and pushing a release tag, the release commit must include
every changed or untracked source file needed by a clean checkout. Generated
release artwork remains local and is excluded from that commit. A clean checkout
of the tag must therefore contain every imported source file before GitHub
Actions starts Linux or Windows packaging.

The public download website is owned by `app_website`. It may advertise a
ModelScope source only after the corresponding dataset file is visible through
the provider's anonymous file-tree and resolve surfaces. Creating the remote
dataset, granting write authority, uploading files, and deploying the website
remain explicit release actions rather than consequences of a local code change.

## SPEC-RWKV-FROZEN-RELEASE — Shared Release Identity And Apple Continuation

`release.json` freezes the semantic version, build number, Flutter version, adapter commit,
native-library release and commit, and enabled distribution channels. Each
application build must match `pubspec.yaml` and use that adapter revision.
Native libraries come from the RWKV-APP fork at an immutable release with
verified archive checksums; a mutable `latest` release or adapter branch is not
a release dependency. The application tag identifies the exact App commit.

The G1J weight target is the 45-artifact, four-size partial cohort governed by
`docs/contracts/model_quantization_catalog.md`. `release.json.weights` records
each selected identity, quantization, consumer mapping and currently populated
distribution source separately from pending publication. Its counts must not
be interpreted as model-runtime or complete-release acceptance. The App
version, build, Flutter version, adapter and native pins remain unchanged when
preparing this catalog. An already-built package retains its original bundled
catalog and digest; a local catalog edit does not retroactively update it.

CI uploads package assets into an already-created GitHub Release and preserves
its draft or published state. A repeated upload must match the existing size
and SHA-256; a different file with the same name is rejected. Publication is a
separate step after the enabled package matrix and acceptance checks complete.

RWKV Chat 4.8.0 uses build 755. Its first delivery includes Windows x64 and
ARM64 installers and ZIPs, Linux x64 tar.gz and AppImage, and the Android arm64
APK. GitHub, ModelScope and Hugging Face are enabled. Provider uploads use
complete, size- and SHA-256-verified files on the operator's local publication
host. All GitHub and Hugging Face transfers for this delivery use that host.
The accepted non-Apple packages retain their build-source identity and bundled
catalog; the build-755 online model configuration is published separately.
macOS and iOS package delivery and platform validation are explicitly
deferred to a separate Apple continuation and do not block this delivery.
Apple application build targets are exactly `macos` and `ios`. iPhone and iPad
use the same iOS build; iPadOS is never a separate lane or package target.

Continue the selected release on an Apple Silicon Mac using the Flutter SDK in
`release.json.flutterVersion` and its bundled Dart SDK;
already published packages retain their original toolchain provenance.
`release.json.apple` declares the continuation source branch, integration
branch, and original published base tag/commit. The continuation may include
subsequent catalog and Apple fixes without moving the original tag or changing
the provenance of already published non-Apple packages. Before authentication,
verify the App fetch/push repository, clean worktree, exact branch and
remote tip, integration ancestry, unchanged base tag, and fixed Flutter/tool
prerequisites. The pinned adapter and native commits must still be the remote
tips of their declared branches; newer commits require a reviewed pin update.
The immutable native release tag must resolve to its declared commit.

After authentication, prepare the clean sibling adapter at the pinned
commit and verify each iOS/macOS native file's full size and SHA-256 against
the pinned manifest. Unexpected files inside the native packaging scope block
the build. Flutter package metadata and CocoaPods plugin links must resolve to
that same sibling checkout. Every fresh platform build cleans prior outputs,
enforces the committed dependency lockfile, and checks source and native inputs
again before publication. Generated release artwork may differ; source code and
the dependency lockfile may not. A run-local identity receipt survives build
cleanup and records the App commit, manifest digest, dependency pins and native
file digests without personal paths or credentials.
On exit, restore only tracked artwork generated by this run when the file
still matches the captured generated digest; subsequent user changes and
untracked files remain intact, and no whole-worktree reset is permitted.

Publish the signed and notarized macOS DMG through the enabled direct-download
channels and upload the matching iOS version/build to TestFlight if selected.
Check each enabled provider before work starts. Preserve the version, tag and
accepted packages from other platforms. On resume, check completed
remote artifacts before skipping stages. Existing macOS and TestFlight builds
also require local provenance receipts matching the exact run identity and
artifact digest; a matching version/build alone is insufficient. Receipts live
under ignored `tools/output/release-provenance/`, outside Flutter build cleanup,
and never become GitHub assets. The macOS receipt is saved before package upload
so an interrupted upload can resume by comparing the remote package digest.
The iOS receipt is saved after a successful TestFlight upload. On another host,
transfer the exact receipts privately with the release handoff; missing or
conflicting evidence stops reuse with a local recovery instruction, without
requesting or uploading a public receipt. Apple build, signing and TestFlight
acceptance remain pending until actually performed on a capable Mac.

## SPEC-RWKV-APPLE-RELEASE-AUTH-GATE

TestFlight release automation starts with fresh, artifact-free native Apple ID
preauthentication through `xcrun altool --list-providers`, using the existing
application-specific password from private environment or Keychain storage.
`tools/apple_auth.command` accepts no arguments and requires a foreground TTY;
it does not build, sign or upload. Credentials remain outside App resources,
Git, process arguments and public logs. Failure stops dependent release effects.
A valid local App Store Connect web-session cache supports later metadata and
review operations, but does not replace the fresh native check.

The Agent completes an authorized routine login, trusted-device confirmation,
verification-code retrieval and input, SMS selection and retry through the
actual visible authorized Mac interfaces. It does not inspect unrelated
messages, disable two-factor authentication or disclose codes. Routine login
and verification are not default human prerequisites. Respect actual tool
refusals, record the blocked action and continue independent release work.

App Store Connect API-key authentication remains an optional explicitly
selected mode; it is not required by an Apple ID release. Keep complete key
configuration in private runtime storage and validate it before release effects.
