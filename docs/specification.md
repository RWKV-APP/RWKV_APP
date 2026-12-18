# RWKV App Specification

Process version: v1.8
Last reviewed: 2026-08-28

This is the canonical entrypoint for product and process truth in `rwkv_app`.

When the user says `Specification flow` or `Specification`, treat that wording as this repository's specification synchronization and self-evolution workflow unless the surrounding request clearly names another artifact. Read this file, `docs/specs/01-authority-map.md`, the relevant canonical owner, and current conflicts before changing product behavior.

## Current Truth Sources

- Topic ownership and stable assertion IDs: `docs/specs/01-authority-map.md`
- Repository aliases for cross-repository delivery surfaces: `docs/specs/02-repository-map.md`
- Specification source inventory: `docs/specs/00-inventory.md`
- Canonical process mechanics and state model: `docs/spec-process/rules.md`
- Strict record templates: `docs/spec-process/templates.md`
- Derived workflow explanation: `SPEC-LOOP.md`
- Executable agent guidance: `.agents/skills/spec-sync/SKILL.md`
- Root-routed request provenance and combined acceptance: private Root Harness Mission and Result records, never copied into this repository
- Historical project input and process records: `docs/product-inputs/` and `docs/spec-process/`, retained read-only for pre-v1.8 provenance
- Current semantic conflicts: `docs/spec-process/conflicts/current/`
- Product identity and design principles: `PRODUCT.md`

Each topic has one canonical owner. Repeated wording in README files, implementation, runtime data, tests, product inputs, observations, decisions, conflicts, Git history, or acceptance records remains a drift or evidence surface unless the authority map names it as the owner.

## SPEC-RWKV-PRODUCT-SCOPE — Product Scope

RWKV App lets people download, run, evaluate, and compare RWKV models on phones and desktop computers. The app supports chat, speech, vision and OCR, local model management, local API workflows, performance and Agent evaluation, and an explicit Web Demo surface.

The supported application platforms are Android, iOS, Windows, macOS, and Linux. Platform availability of a specific model, backend, or feature remains governed by its narrower canonical owner and current implementation.

RWKV App quantization is governed by `SPEC-RWKV-QUANTIZATION-CATALOG-CONTROL` and `SPEC-RWKV-QUANTIZATION-DELIVERY`. Work begins with the live `remote/latest.json` artifact matrix and its application consumers; converter libraries and host accelerators are selected from the required catalog cohort and are not inferred as product targets from the word quantization.

The explicit human rulings on 2026-08-22 authorize formal G1i CoreML publication for 1.5B and 2.9B on macOS and iOS, followed by a separate macOS-only formal partial release of the accepted 7.2B artifact. Promote each exact accepted cohort through immutable TMP identity to formal ModelScope and byte-identical Hugging Face, verify both providers anonymously, then expose source-selectable formal rows in the bundled and production `latest.json` plus production `752.json` so RWKV Chat 4.7.0 and 4.7.1 can discover and download them. The formal G1i 1.5B and 2.9B rows fully replace the matching G1f CoreML consumer slots, so current bundled and production 4.7.0/4.7.1 catalogs omit those superseded G1f rows while historical build-743/build-750 snapshots and legacy provider bytes remain unchanged. This is a backend-scoped partial release: retained macOS runtime and performance evidence supports the artifact selection, while exact-device iOS load, generation, cache, memory, and performance acceptance remains unverified and cannot be inferred from catalog availability. Existing required G1i MediaTek rows retain their independent runtime status, so the delivery is not a standard complete Chat weight release. The 7.2B row declares only `macos`; it remains absent from iOS. Its package is backward-compatible with the released 4.7.0 and 4.7.1 CoreML config parser, but those released native runtimes ignore the new Decode and Prefill compute-unit hints and continue to load both functions with CPU and Neural Engine. The measured 7.2B CPU-and-GPU Decode improvement therefore requires a later App/runtime release and must not be claimed for 4.7.0 or 4.7.1 merely because their catalogs can download the formal artifact. G1i CoreML 13.3B remains a local Debug canary outside formal and online publication and remains excluded from iOS.

The Windows Debug App includes ordinary-chat real local Agent file actions governed by `SPEC-RWKV-LOCAL-AGENT-FILE-ACTIONS`. A clear natural-language file request can trigger workspace authorization, in-chat review of every mutation, and a verified assistant result. This workflow remains separate from deterministic Agentic Evaluation scoring.

Desktop UI redesign is authorized by `SPEC-RWKV-DESKTOP-UI-REDESIGN-AUTHORIZATION` in `docs/contracts/desktop_ui_redesign.md`. Detailed Chat-first layout, Projects, Agent UI expansion, reference-product comparisons, and visual acceptance proposals remain private intake until explicit rulings promote a normalized project contract.

## SPEC-RWKV-SENSITIVE-FILTER-RETIRED-COMPOUNDS — Retired Sensitive Filter Compounds

Sensitive filter compilation excludes the compound rules `亡|共` and `共|铲`,
including equivalent whitespace-normalized forms in bundled dictionaries.
The plain entries `亡共` and `共铲` remain active. Other filter rules retain
their existing matching behavior.

## SPEC-RWKV-IOS-BACK-GESTURE — iOS Interactive Back Navigation

On iOS, pushed pages with a previous page support interactive back navigation
from the leading screen edge. A completed drag pops the current page, while a
cancelled drag keeps it open. The visible back button also pops the current page.

## SPEC-RWKV-SETTINGS-ABOUT — Settings About Section

Settings omits the obsolete community feedback entry and its external URL.
The About section begins with Check for updates, followed by the GitHub
repository, GitHub issue reporting, and licenses.

## SPEC-RWKV-APPEARANCE-THEMES — Built-in Appearance Themes

Settings > Theme previews and selects Classic or one of nine built-in
designs: Anthropic frontend-design, UI UX Pro Max, Taste, Impeccable,
Emil’s skills, Hallmark, Vercel web-design-guidelines, UI Skills, and
Smartisan UI. Each alternative design selects a responsive presentation
for navigation, the Home launcher, conversations, Settings, the
chat workspace, Completion, and the model picker. The page structure, typography and control styling
change together when the design changes. All designs use the same
routes, data, and actions. The picker shows previews and identifies the
current selection with a check and an accessible selected state.

Settings > Display controls light, dark, and system appearance independently
of the design. Each design has light and dark variants. Classic retains
its existing page layouts and palette choices and uses the last selected
palette for each brightness. The design, appearance mode, and Classic
palettes persist on this device across restarts. Existing preferences
remain valid. The default is Classic, following the system with Light and
Lights out.

## SPEC-RWKV-REPOSITORY-BOUNDARIES — Repository Ownership

This repository owns the Flutter application, routes, Riverpod state, local persistence, model selection, local API UI, user-facing workflows, app packaging, and repository-level release automation.

The `rwkv_mobile_flutter` repository owns the Flutter adapter and FFI bridge. The `rwkv-mobile` repository owns native inference-engine internals. The former sibling checkout named `rwkv_mobile` is retired and is not an integration dependency or fallback. The `app_website` repository owns the public download website and its HTTP services. Cross-repository requirements define the integration contract here while each external repository remains authoritative for its own implementation.

App binary publication across GitHub Release, Hugging Face, ModelScope, and the
public download website is governed by `SPEC-RWKV-APP-BINARY-DISTRIBUTION` in
`docs/contracts/app_distribution.md`.

## SPEC-RWKV-INFERENCE-BOUNDARY — Local And Connected Execution

Loaded local model inference runs on the user's device through CPU, GPU, or NPU backends and uses device memory or unified memory.

Local inference does not imply that every app feature is offline. Model downloads, remote model configuration, links, and other explicitly approved connected workflows can use the network. Product copy and acceptance must distinguish on-device inference from connected features and must follow each narrower data-flow assertion.

## SPEC-RWKV-CHAT-SEARCH — Optional Chat Search Providers

Chat search is off by default. Users can turn it on or off from the chat input
and select browser search on desktop, DeepSeek Search, Zhihu global search,
Zhihu site search, anonymous AnySearch, Tavily, Brave Search, Exa, Serper,
SerpApi, SearchApi, or Firecrawl. API search also works on mobile without an embedded browser.
The Search input action uses the same rendering component as Fixed, Fast,
Ask, and Batch Inference, including height, padding, typography, borders,
state colors, and keyboard interaction. It has no dropdown arrow or separate
toggle target. Clicking it uses the same adaptive action-sheet entrypoint and
platform style as the thinking-mode and decode-parameter selectors, without
forcing a Material sheet. List AnySearch first, then the other API providers,
followed by desktop Browser search, Search settings next-to-last and Off last. Keep the native
cancel action separate. DeepSeek, Zhihu and AnySearch use their bundled service
icons in the selector, provider configuration and active input action.
Provider actions keep the icon, title and selection mark together in a compact
centered header. Explanatory subtitles sit on a separate centered line below;
long descriptions must not push the icon away from its title.
The DeepSeek whale in the chat input action uses button-only monochrome
rendering: the shared foreground on enabled buttons and a light theme token
on dark unavailable buttons. This provides white and light variants on dark
surfaces. Preserve the original blue service icon in provider lists and settings.
Search settings is the sole configuration entrypoint and contains a provider
configuration selector, enable control, masked key entry, setup instructions,
official links and allowance information. Choosing any provider in the action
sheet selects and enables search when prerequisites are satisfied. Missing
required configuration or an unverified personal key keeps search off and
opens Search settings focused on that provider. Choosing
Off disables search. Opening or dismissing the selector alone does not change
the selection. Browsing configuration does not activate a provider or edit a
different provider's key.
Settings offers an explicit Verify and enable action. It sends the fixed public
test query `RWKV` through the selected provider's normal safe API client and
enables that provider only after a successful, schema-valid response. Explain
that this check may consume one search request. Empty, schema-valid search
results still establish connectivity; verification does not rank result quality.
Show progress, a localized failure or success state, and retry without exposing
provider bodies or credentials. Disable duplicate verification and configuration
changes while checking. The user may close settings to cancel activation.
Keys and their exact-provider verification live only in process memory.
Do not read, write, delete or migrate search credentials through operating-system
keychains, credential vaults, files, preferences or other persistent storage.
Startup does not restore credentials or request a keychain password. Existing
stored credentials remain untouched. Search remains off by default until the
user chooses a provider. Editing or clearing a key removes its verification.
A changed Zhihu Access Secret invalidates both scopes, which verify separately. Closing settings, changing
provider or key, or starting generation prevents a pending check from enabling
search later. Anonymous search remains available without a required key check.
Authentication rejection, including an expired or revoked key, disables that
credential's verified search scopes and prompts the user to check or replace it.
Report insufficient balance, exhausted quota and rate limiting separately when
the provider's status or documented error code identifies them. Keep current keys
available for account recovery, and retain safe error details on the failed
search result. Do not fabricate an expiry date or account balance, echo remote
error bodies in alerts or logs, repeatedly retry, or switch to another provider
automatically. Credential-redacted response bodies are available only in the
search Details diagnostic view and its explicit copy actions.
The chooser and settings explain the two Zhihu scopes inline: Web searches
across websites for external pages, official sites and news; Site searches
Zhihu community questions, answers and articles. Both use the same personal
Access Secret. Service configuration distinguishes recurring free allowances
from finite signup trials, links to current official pricing, and explains
that provider/account limits and charges govern actual use. Do not label
limited or trial API access as unlimited free search.
The chosen API receives only a query derived from the current user message;
prior conversation messages are not sent. Retrieved references enter the
existing local-model prompt and citation view. Search does not replace local
RWKV answer generation with a provider's chat model.
Preserve a current question that fits the provider query limit instead of
adding an unrequested statistical scope, such as registered animals. Put each
result's title and excerpt on separate lines and separate results with a blank
line. Source URLs remain available in the UI and are not injected as Prompt
fields. The Chinese default starts with “材料：” and uses “结合以上信息回答下面的问题”
on its own line, with a blank line on either side, before the original question.
The English default uses the same layout. Add no question label, current date,
repeated query, citation requirement or other answer rules.
Acceptance for this prompt change covers its simplicity and material/question
structure. Incorrect model answers do not require extra prompt clauses,
refusal instructions, answer filters or content-specific workarounds.
Browser search retains its shallow or deep source selection and inserts only
the selected source blocks. Independent examples use a fresh chat; do not
silently delete real history from an existing conversation to produce a
cleaner report.
Keep dates and times stated by sources inside their material blocks, including
intraday and closing times for market reports. Use each API's result title and
its selected excerpt: `snippet` for AnySearch, Serper, SerpApi and SearchApi;
`summary` with `snippet` if blank or absent for DeepSeek; `ContentText` for
Zhihu Web and Site; `content` for Tavily basic; `highlights` joined by newlines
for Exa; `description` for Brave Search and Firecrawl.
Preserve explicit structured publication dates supplied by providers alongside
references. Omit unknown dates and never infer publication dates from titles,
page decoration or the search time. Exact old default templates adopt the new
format; user-customized templates and the configured thinking footer remain
intact.

Search Details presents four clearly numbered sections: the search request,
the retrieved results used by the App, the final model input, and the actual
assistant output. Each section and the complete report can be copied directly.
The request content frame contains only the effective search query. Render
provider, endpoint and fixed request metadata outside that frame; retain the
safe complete request for report copying, excluding authentication headers and
credential query parameters. Retain complete API response bodies and HTTP status
before normalizing references, within the existing response-size limit. Redact
credentials without truncating results or reconstructing the original response.
Preview the response in results and offer a nested complete-response view and
unabridged copying. Static notices stay outside response content. Legacy or
browser records without an API response explicitly identify that absence and
may show their saved references. Keep normalized citation order independent of
the raw response. Valid reply citation numbers open their corresponding source;
rendering links must not alter saved output or model input.
Capture the complete ordered messages and generation options at the actual
engine-request boundary, after search injection and response-style processing.
The final-model-input section displays and copies the actual message text in
send order, without adding translated role labels to the captured text.
Do not render a diagnostic JSON envelope, diagnostic timestamps, capture flags, request
identifiers or configured generation settings as model input. Do not repeat the
injected user message when it is already present in the actual captured messages.
Group multiple model calls and parallel conversations only when they occur.
Copying one section returns its content without a report heading or Markdown
code fence. Complete-report copying retains the four report sections.
Keep diagnostic generation options separate from prompt text. Do not invent
capture metadata or treat a frontend settings snapshot as effective model input.
Distinguish these actual messages from the native runtime's internal
chat-template serialization, which may be unavailable. Historical records
missing actual messages must say so explicitly.
Do not strip whitespace or Unicode from displayed or copied input/output;
redact configured API credentials without changing the real engine request.
Read the output from the associated message, update Details during generation,
and retain the captured input with the conversation for later inspection.
Failed and empty searches retain safe request, error and capture status;
never fabricate results or reconstruct missing historic model inputs as exact.

API credentials are user-configurable, masked, retained only in process memory,
and sent only to the selected provider's fixed HTTPS origin with
redirects disabled. Do not put credentials in source, conversation records,
search traces, logs, exports, or generated artifacts. The UI explains query
transmission and that keys must be entered again after restarting the App.
Retain existing Android backup exclusions for legacy credential files without
accessing those files.
Zhihu global and site
search share the user's credential. Free allowances depend on the provider and account.

Each credential belongs to the individual user's provider account. The App
does not distribute bundled test keys or route searches through a shared
service credential. Search settings provide masked personal-key entry,
clearing of current keys and provider-specific instructions with fixed
official key-management and documentation links. Explain how to obtain the
key, paste only its raw value without the Bearer prefix, verify and enable it, and
check the provider account's permissions and allowance. Zhihu global and site
search use that user's same Access Secret. Make the session-only lifetime clear.
Selecting a service that needs a missing key, or clearing its active key,
turns search off until the user supplies a key and verifies and enables search.
Desktop browser search uses its browser path; an unavailable browser path
reports failure and must not invoke an old shared-credential search service.

AnySearch uses its fixed HTTPS search endpoint without an API key or
Authorization header. Its anonymous free allowance and rate limits are shared
by client IP and governed by the provider. The UI explains this limit and does
not request a credential. Quota errors remain visible; never retain generated
credentials from error bodies, register accounts, or switch to paid access
automatically.

Firecrawl also supports anonymous search at its fixed endpoint. A personal
Firecrawl key is optional and may use that account's allowance and limits;
clearing this optional key does not turn off anonymous search. Explain the
anonymous rate limits and optional key in Search settings. Never obtain or
rotate identities to bypass a provider quota.

When search is off, sending a chat message does not call a search provider.
An explicit verification action may still perform its disclosed setup probe.
API search failure or an
empty result is visible in the existing reference view, and never silently
falls back to a different provider. A pending search must not start generation
after that reply has been stopped or superseded. Changing providers or search
settings is disabled while a reply is in progress.

Each searched reply exposes a compact source-count button. Opening it shows a
scrollable source sheet with stable one-based numbers matching the retrieved
reference order, website domains, titles, excerpts, and original URLs. Selecting
a valid HTTP or HTTPS source opens the original page. The source sheet remains
available from saved replies without repeating the search. Search diagnostics
remain a separate action. Source counts describe retrieved pages and do not
claim that every page was cited by the model.
The source-count and diagnostics actions use the same control layout, minimum
height, padding, icon size, and text scale behavior, so they align in a reply.

## SPEC-RWKV-TELEMETRY-PRIVACY-CONTRACT — Telemetry Privacy Contract

The current checked-in public policy says the app does not collect device information or track usage. Until an explicit approved decision supersedes that policy, telemetry must not transmit installation, device, model, usage, or performance data.

The current telemetry implementation does not comply with that active contract. The mismatch is recorded as `OBS-20260723-TELEMETRY-PRIVACY-DRIFT`; implementation state does not silently redefine the product rule. Correcting runtime behavior or approving a different collection and disclosure contract is outside this Specification-infrastructure migration and requires a separately reviewed product change.

## SPEC-RWKV-WEB-DEMO-CLOUD-TRANSPORT — Cloud Web Demo API

Desktop Web Demo uses `https://api-7b.rwkvos.com/v1` for the 7.2B entry and
`https://api-13b.rwkvos.com/v1` for the 13.3B entry. Discover the current model
through `/models` and use streaming OpenAI-compatible `/chat/completions`.
Each preview slot sends its own request because these services do not implement
multi-choice `n`. Preserve the existing preview count, prompt and local backends.

The authorized Windows x64 4.8.1 build 757 includes working Cloudflare service
configuration at build time so a fresh install can use both cloud entries
without creating a credential file or supplying launch arguments. Inject
`CF-Access-Client-Id` and `CF-Access-Client-Secret` through a private
`--dart-define-from-file` input; never commit their values or print them in logs.
Bundled client credentials can be extracted from distributed binaries; they are
not protected by compilation. A complete optional `web-demo-cloudflare.json`
in the current user's application support directory overrides the bundled
configuration. Missing or invalid local configuration must not disable valid
bundled defaults. Source builds without either configuration remain unconfigured.
Send authentication headers only to the two exact HTTPS origins above, with
redirects disabled. This transport change does not resolve the separate
disclosure conflict below.

## SPEC-RWKV-WEB-DEMO-DATA-FLOW — Cloud Web Demo Data-Flow Contract

The public contract for cloud Web Demo prompt transmission is currently unresolved under `CF-20260723-PRIVACY-WEB-DEMO-DATA-FLOW`.

Until that conflict receives an explicit ruling:

- do not add or strengthen absolute claims that every app workflow has no servers or never transmits data
- do not remove or expand cloud Web Demo transmission solely to choose a side
- keep changes unrelated to that narrow conflict moving
- inspect the privacy policy, localized product copy, Web Demo request path, and any user controls together when the user decides

The non-auditable dynamic policy date is separately recorded in `OBS-20260723-PRIVACY-POLICY-DATE`.

## SPEC-RWKV-PRIVACY-POLICY-METADATA — Privacy Policy Revision Provenance Proposal

No active canonical rule for the privacy policy revision date was found during migration. The current page computes “Last updated” from the viewer's date, and `OBS-20260723-PRIVACY-POLICY-DATE` records why that is not auditable.

The proposed future contract is to show a fixed date that identifies when the displayed policy text was actually approved or changed. This proposal does not authorize a page change. It becomes active only after an explicit human decision establishes the real revision date and approves the rule.

## SPEC-RWKV-VERIFICATION-BOUNDARY — Delivery Verification

Static analysis, unit tests, widget tests, builds, and deterministic scripts prove the engineering properties they cover. They do not by themselves prove real-model quality, real-device behavior, cross-platform usability, connected-service behavior, visual quality, or semantic correctness.

The root Codex agent delivering a task must inspect the combined diff and personally review representative outcomes at the level a user consumes them. For work that crosses the Flutter app, adapter, native engine, or website, verify every relevant repository and representation within the authorized scope.

Ordinary text-chat release acceptance requires a nonempty, coherent assistant
answer beyond the user's prompt for each advertised backend and thinking mode
in the scoped delivery. Natural termination, generated-token counts, repeated
user text, or thinking without an answer cannot satisfy that acceptance.
Verify the APK consumed through the public download entry in the canonical
chat page; local candidate success alone does not verify the published APK.

## SPEC-RWKV-MODEL-GENERATION-EMPHASIS — Model Selector Generation Labels

Model names in the model selector display the G1 generation token in uppercase
(for example, G1K, G1L or G1M), with a heavier font weight than the surrounding
name and solid black text in light themes. Dark themes use a high-contrast light
foreground. The same treatment applies to catalog models, grouped model
entries and their expanded files, and imported local model names.

Preserve the complete name, the casing of surrounding text, typography, wrapping
and text scaling. Names without a G1 generation suffix retain their existing
appearance. This is a display rule; model metadata, filenames, ordering and
selection behavior remain unchanged.

## SPEC-RWKV-APPLE-CHAT-DECODE — Apple chat decoding

On iOS and macOS, offer Apple GPU acceleration only in local Chat with a supported native library and catalogued 2.9B MLX W6 bundles with SHA-256. Require native validation of RWKV7 architecture, affine quantization, exact tensor layout, and a single file or complete local shard index before acceleration. Filename, release date, and shard count do not identify a model. Keep the legacy layout limited to single-model iOS Metal. Preserve original weights, sampler, history, cancellation and model selection. Prefer plain Metal across compatible iPhones, iPads and Macs. Use the native runtime's OS, GPU and available memory checks at selection and recheck resource availability before loading. Device names never select the provider. Use MLX when compatibility cannot be established. Keep MLX selectable for the session. If the app exits before a Metal or speculative load finishes, start the next session on MLX. Permit explicit retry, and clear recovery on a successful accelerated load. Speculative decoding always requires an explicit choice. Existing clients and unsupported models use MLX. Loading must retry MLX if Metal initialization fails. Multi-reply loads use MLX. A change to multiple answers with Metal already loaded must isolate every slot and bypass speculation.

Speculative decoding is opt-in for the session. Identify it as in development in the selector and while active in Chat. Verify each proposed continuation against the target sample before adopting its state. Never bundle a draft with either Apple app. Only an explicit selection of speculative decoding may request the G1d 0.1B model. If the verified local cache is missing, disclose the download size and ask before fetching. Show progress and allow cancellation. Reuse the verified cache offline. Cancellation, failed verification or network failure must keep the prior mode and loaded model. Ordinary Metal and MLX must work without the draft. Explain that speed varies and can decrease. Derive active UI state from the loaded provider. Do not switch the provider during generation.

## SPEC-RWKV-MODEL-PICKER-STYLE — Model Selector Styles

Settings offers Original, Filtered list, Group by model, and Quick search for
the model selector. The preference is saved locally. Original is the default
for new and existing users and can be selected again at any time.

Each selector uses the model catalog of the current entry point. The
alternate views expose runtime backend and parameter count as filters.
Quick search matches model names. Model summaries use catalog metadata such
as reasoning support, batch inference, and the runtime backend. Parameter
count and the size of each download describe separate properties.

Alternate styles place download mirrors in a header menu with the current
mirror marked. Opening the menu keeps the filters and catalog in place.
Desktop selectors that support local models offer folder access in that
menu. Filter labels sit above their controls. All styles put the two official
sources first. The website's location service supplies the network country.
Mainland China defaults to ModelScope followed by Hugging Face. All other
regions reverse those two. Until the country is known, use the system
locale's region, or Hugging Face if it has none. A source chosen by the user
takes precedence for the session. The first source is marked as the regional
default independently of the currently selected source.

Group by model shows a model list beside its variants when there is enough
desktop space. Each group names the hardware supported by its visible options
when the catalog identifies it. Narrow layouts let the user expand a model inline. Selecting
a style reuses each entry point's catalog eligibility, download, local
import and model-loading behavior.

## SPEC-RWKV-MODEL-PARAMETER-HELP — Model Settings Parameter Help

Model settings display an accessible information button beside Temperature,
Top P, Presence Penalty, Frequency Penalty, Penalty Decay, and Max Length.
Desktop users can hover, click, or activate the button from the keyboard to
read a tooltip, and dismiss it with Escape or an outside click. Android and
iOS users tap the button to read a scrollable bottom sheet with a close action
and safe-area padding. Closing help preserves the settings panel and values.

Each explanation states what the parameter controls and how higher and lower
values affect generation, using plain language in every supported locale.
Penalty Decay explains that values closer to 1 retain repetition penalties
longer. Max Length is a generated-token ceiling, including generated thinking
tokens, rather than a character count or a guaranteed response length. Help
does not promise factual accuracy, alter sampling, or change the existing
Apply, Cancel, and Reset behavior. Section labels identify reasoning mode in
the selected language.

## SPEC-RWKV-SAMPLER-PARAMETER-CONSISTENCY — Visible And Native Sampler Parameters

Loading or reloading a chat or vision model applies the currently selected
sampler preset or custom values to the native model. Model loading does not
silently replace those values with defaults while retaining the old controls.
The persisted selection is restored before it is applied to a loaded model.

An explicit sampler Reset restores the displayed parameters and native sampler
together to the existing defaults for the current mode. Changing the thinking
mode or loading a model does not count as an explicit sampler Reset.

## SPEC-RWKV-CHAT-SAME-APP-ACCEPTANCE — RWKV Chat Acceptance Uses One App Identity

Every App-level RWKV Chat acceptance must use the canonical RWKV Chat product
name, display name, application or bundle identifier, persistence namespace,
and user-consumed App surface for the target platform.

Do not create, rename, or retain an acceptance-only App, alternate bundle or
application identifier, parallel sandbox, or separate cache and local-storage
namespace solely for acceptance. Test catalogs, unpublished artifacts, prompts,
and instrumentation must enter through supported paths inside that same App
identity.

Preserve pre-existing conversations, settings, caches, downloaded models, and
other user state unless the current acceptance explicitly requires a bounded
change. A destructive reset requires separate approval. If same-App acceptance
cannot protect existing state safely, stop and request direction instead of
changing App identity.

Unit, widget, CLI, converter, and engine checks remain mechanical evidence; they
do not substitute for App-level proof through the user-consumed RWKV Chat App.

## SPEC-RWKV-CHAT-VISIBLE-UI-E2E-ACCEPTANCE — App Acceptance Requires Visible UI End To End

Every RWKV Chat App, device, model download, model-runtime, and performance
acceptance must execute through the canonical App's real, visible,
user-interactive UI from the first user action to the asserted result. The
evidence must show the user-facing model list or control, the UI action that
selects or starts the operation, visible progress or state transitions, and the
final UI outcome. A test that only launches the App without exercising the
relevant UI is not acceptance.

Do not use a hidden background runner, acceptance-only startup hook,
command-line model selection, direct store call, direct engine call, or
auto-exiting instrumentation path to perform App acceptance. Unit, widget,
static, CLI, build, and engine checks may support engineering diagnosis, but
they remain mechanical evidence and cannot replace or be reported as App,
device, runtime, download, or performance acceptance.

If the canonical App UI cannot be both controlled and observed end to end on
the selected device, refuse the requested test and state the exact UI,
automation, device, signing, permission, or observability blocker. Do not
silently fall back to a hidden runner or claim partial background execution as
the requested test.

## SPEC-SYNC-PRIVATE-INTAKE-BOUNDARY — Private Source Intake Boundary

New raw user wording, copied stakeholder communication, attachments, and other near-source material are retained only by the private Root Harness. Do not create a new `docs/product-inputs/` record or copy new private source bodies, private paths, or unnecessary personal context into this repository.

RWKV App keeps the normalized product and technical truth it owns. An existing
historical project input, decision, observation, conflict, or acceptance record may
retain an opaque source ID for traceability, but it must be independently
understandable from its project-safe assertions, surfaces, and evidence.

`docs/spec-process/templates.md` defines validation for the historical target
record archive. Run:

```bash
dart run tools/bin/check_specification.dart
```

Historical target conflicts remain under `docs/spec-process/conflicts/`.
New Root-routed contradictions stay in the private Root Mission while target
canonical truth remains unchanged.

## SPEC-SYNC-ROOT-INTAKE-BOUNDARY — Root-Routed Input Retention

Every RWKV request is first captured in a private Root Harness Mission. Raw
wording, copied chat, voice transcripts, redactions, per-task Changes briefs,
execution plans, rulings, conflict provenance, and combined acceptance stay in
Root Source, Mission, Result, and Specification-record surfaces.

A Root-routed task must not add `docs/product-inputs/`, Changes Markdown, a
standalone task brief, a checked-in request plan, or a new PI, DEC, OBS, CF, or
ACC record to this repository.

This boundary does not remove target authority. RWKV App continues to own
canonical Specification, source code, tests, architecture, and required
durable product documentation. Existing v1.7 PI, DEC, OBS, CF, and ACC files
remain a validated read-only historical archive and are neither bulk-deleted
nor extended for new Root Missions.
