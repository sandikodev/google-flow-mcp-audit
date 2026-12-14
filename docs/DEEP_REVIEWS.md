# Deep Architectural Reviews (All 10 Repositories)

Each repository is evaluated across five engineering lenses:
1. **Mental Model & Philosophy** — What problem the author actually tried to solve.
2. **Ownership & Boundary Discipline** — Layer separation, state ownership, and dependency direction.
3. **Reliability & Credit Safety** — How it prevents double-spending, hangs, and silent UI-drift failures.
4. **Developer Experience & Maintainability** — Tests, typing, diagnostics, modularity, and cross-platform rigor.
5. **Audit Verdict** — Where it succeeds, where it breaks down, and its legitimate niche.

---

## School 1: Clean Modular Bridges

### 1. `ParkSangGwon/google-flow-mcp` (Reference Architecture)
- **Mental Model:** *"An MCP server should be a disciplined, single-purpose browser bridge with explicit failure contracts."*
- **Architecture & Boundaries:**
  - Enforces strict one-way layering documented in `docs/architecture.md`: `tools → flow → browser → lib`.
  - `flow/*` never imports the MCP SDK; `browser/*` never imports `flow/*`; `cli.ts` wires `AppContext` once (`config`, `log`, `session`, `jobs`, `lock`).
  - 33 small TypeScript modules (`3,425 LOC`), zero cycles, zero empty `catch` blocks.
- **Reliability & Safety:**
  - **Tab Ownership & Hung-Tab Recovery:** `BrowserSession` creates and closes *only its own tab* (with `RawCdp` `Target.closeTarget` fallback if the renderer freezes), while `doctor --close-hung` probes every tab via `Runtime.evaluate` before Playwright's `connectOverCDP` can wedge.
  - **Concurrency:** `Mutex` (`src/lib/mutex.ts`) serializes page-touching operations and fails fast with structured `BUSY` error codes.
  - **Credit & Crash Safety:** Mandatory dry-run mode (`auto_confirm: false` + screenshot) and on-disk job records (`~/.google-flow-mcp/jobs`) enabling `resume: true` without re-paying after a timeout or restart.
  - **Observability:** `flow_inspect` provides snapshot/diff/network discovery so Flow UI updates require a one-line regex update in `src/flow/labels.ts`.
- **Weaknesses:**
  - `src/flow/labels.ts` only matches Korean and English UI strings (`hl=en` or `ko`).
  - `src/tools/inspect.ts:run` has cognitive complexity `83` and should be split into sub-handlers.
  - Scope intentionally excludes reusable Characters, `flow_edit`, and post-production (which is a feature for cleanliness, though a gap for power users).
- **Verdict:** **Best overall engineering discipline in the ecosystem.** The clearest foundation for production MCP integration and headless/SSH-tunneled Linux setups.

---

### 2. `hitjcl/google-flow-mcp`
- **Mental Model:** *"Keep the browser adapter tiny, persist job state cleanly, and validate downloaded media."*
- **Architecture & Boundaries:**
  - Uses `@modelcontextprotocol/server` (`2.0.0`), `playwright-core`, `zod` across 7 TS files (`1,492 LOC`).
  - Clean leaf separation (`flow-adapter`, `state`, `media-validator`) with max cognitive complexity `25` and unit/stdio tests.
- **Weaknesses:**
  - `src/server.ts` (`544` lines, `createGoogleFlowServer` = `526` lines) concentrates all tool schemas and handlers in one file instead of per-tool modules.
  - Narrow Flow coverage (no Scene Builder, no Characters, dormant since Aug 2026).
- **Verdict:** Clean minimalist proof-of-concept with good state/media hygiene, overshadowed by `ParkSangGwon`.

---

### 3. `Dilantha-Wijesinghe/google-flow-mcp`
- **Mental Model:** *"Do one thing (Nano Banana images) with zero ceremony."*
- **Architecture & Boundaries:**
  - Tiny 5-file TS codebase (`941 LOC`), MIT, CI workflow, `playwright-core` + `zod`, zero empty catches, max cognitive complexity `24`.
- **Weaknesses:**
  - `src/flow.ts` (`680` lines) holds 72% of the entire codebase.
  - Strictly image-only; no automated test suite (`scripts/call.mjs` smoke script only).
- **Verdict:** Clean single-purpose image utility, too narrow for general Flow workflows.

---

## School 2: Contract-Driven Multi-Account & Safety

### 4. `miyakejima/google-flow-mcp`
- **Mental Model:** *"Never let the agent guess account capabilities, mix up assets, or scrape login pages; enforce explicit contracts from installer to download."*
- **Architecture & Boundaries:**
  - 16 TS files (`3,306 LOC`), MIT, `SECURITY.md`, `AGENTS.md`, `INSTALL.md`, CI, unit tests, max cognitive complexity `33`.
  - Strongest **account & asset correctness** in the ecosystem:
    - `flow_inspect_account` returns live normalized capabilities (`models`, `aspectRatiosByMedia`, `outputCountsByMedia`, `availableUpscales`, `unavailableUpscales`).
    - Multi-account profile isolation with PID-verified `launch.lock` / `operation.lock` (`src/browser-manager.ts`).
    - Exact job-to-asset identity tracking (never guesses "latest gallery item"), `.flow.json` reproducibility manifests, and SHA-256 verification.
    - Mandatory installer contract (`AGENTS.md` + `scripts/setup-antigravity.mjs`).
- **Weaknesses:**
  - **Monolithic adapter:** `src/flow-adapter.ts` is `1,359` lines (~41% of `src/`), mixing account checks, selector discovery, generation, upscale, and downloads in one class.
  - **Onboarding friction on headless/remote hosts:** Primary login flow requires loading an unpacked Chrome extension (`extension/`) to send cookies to a localhost HTTP bridge (`127.0.0.1:37421..37430`), and `setup-antigravity.mjs` explicitly forbids `npx playwright install chromium`. While `--cdp` exists as an advanced path, it lacks Scene Builder (`flow_scene_extend`) and Characters.
- **Verdict:** **Best multi-account & capability-verification design.** Needs modularization of `src/flow-adapter.ts` and smoother headless/CDP-first support.

---

## School 3: All-in-One Filmmaking Appliances

### 5. `GTAI-1/flow-mcp`
- **Mental Model:** *"Build a complete local AI film studio for non-programmers—browser automation, characters, parallel image batches, TTS voiceover, Whisper captions, FFmpeg assembly, and a localhost control panel—all in one install."*
- **Why It Got 1,373 Stars:**
  - Solves the **end-to-end creator workflow**, not just the MCP boundary.
  - Smart UX ideas: `patient` 45s timeout wrapper (`still_working` + `flow_wait`) to survive 60s MCP client timeouts; `flow_agent_images` batching 50 images into one ZIP; `flow_continue` (`exact` vs `likeness` mode tradeoff documented honestly); reusable Characters; `RemoteCore` owner/client handoff on `127.0.0.1:8787` with per-run secret token (`0600`).
- **Architectural & Maintainability Debt:**
  - **Missing Scope Boundaries:** Bundles Playwright Flow automation + Kokoro neural TTS (`kokoro-js`, `@huggingface/transformers`, 326 MB model download) + `whisper.cpp` downloader/caption renderer + FFmpeg video editor + an HTML/JS Web Studio (`:8787`) inside one `package.json`.
  - **God File:** `src/flow.ts` is `2,529` lines.
  - **Zero Automated Verification:** `"test": "echo \"Error: no test specified\" && exit 1"`, no CI, no ESLint/Prettier config, no `LICENSE` file in root, no `SECURITY.md`.
  - **Platform Blind Spot:** `src/platform.ts` explicitly warns that Windows and Linux code paths were written from docs and *"have not been run on a real machine yet."*
- **Verdict:** **Product-rich, engineering-undisciplined.** Great source of UX/workflow ideas, unsuitable as a "clean" MCP dependency without splitting its concerns and adding tests.

---

### 6. `MuntasirMalek/google_flow_on_antigravity`
- **Mental Model:** *"Take `GTAI-1/flow-mcp`, bolt on parallel normal-composer generation, persistent global defaults (`~/.flow-mcp/defaults.json`), and Antigravity slash-command skills."*
- **Graph Diff Findings (`compare_graphs` vs `GTAI-1/flow-mcp`):**
  - Forked/copied outside GitHub's fork graph (`fork: false`)—same `package.json` bloat (`kokoro-js`, `@huggingface/transformers`), same untested `src/platform.ts`, same `"test": "... && exit 1"`.
  - **Regressed Code Quality:** `src/flow.ts` ballooned from `2,529` to **`3,452` lines**; `runParallelGenerations` is **359 lines with cognitive complexity 181**; `queue.ts:work` hit **cognitive complexity 138**; `empty_catch` rose from 1 to 4; and `studio/index.html` gained a circular call edge (`renderStatus <-> poll`).
  - **Positive Additions:** Self-healing CDP download monitor (`Browser.downloadWillBegin`/`downloadProgress`), `flow_defaults`, `flow_stop`, `flow_restart`, and Antigravity `skills/flow*`.
- **Verdict:** **Classic agentic feature-stacking debt.** Useful ideas (CDP download circuit breaker, `/flow` skill UX) buried inside an unmaintainable 3,452-line monolith with no tests.

---

## School 4: Private RPC Reverse-Engineering

### 7. `RohaanA/google-flow-mcp`
- **Mental Model:** *"DOM clicking is brittle; reverse-engineer Flow's `batchexecute` and `StreamChat` RPCs (`PROTOCOL.md`, `rpc-map.json`) and drive the page via typed protocol payloads."*
- **Strengths:**
  - **Cleanest code metrics by complexity:** Max cognitive complexity across all `src/` is **23** (`parseAgentChunks`, 31 lines); `src/` is only `1,794 LOC`, zero empty catches, MIT license, unit tests (`node --test`).
  - **`PROTOCOL.md` is an invaluable community artifact:** Documents exact `batchexecute` RPC IDs, `StreamChat` framing, and proves why **reCAPTCHA Enterprise (`grecaptcha.enterprise.execute`) forces generation calls to originate from inside a real signed-in page**.
- **Weaknesses:**
  - Dual maintenance surface: private protobuf-as-JSON-array index mappings break whenever Google changes minified RPC IDs or array positions, while UI actions still fall back to DOM (`src/ui.ts`). No CI and stale since Sep 2026.
- **Verdict:** **High-value research & protocol niche.** Ideally suited for fast, read-only metadata/project/asset inspection inside a real page session rather than replacing DOM automation blindly.

---

## School 5: Early Agent Wave & Cautionary Anti-Patterns

### 8. `TMSSS05/google-flow-browser-mcp`
- **Profile:** ★136, 25 plain JS files (`3,209 LOC`), stale since `2026-05-31`, no tests, no CI, no `LICENSE`.
- **Smells:** Hardcoded personal profile naming leaked directly into function/log identifiers (`launchKiaraProfile`, `Launching Chrome with Kiara profile`), flat JS without schema safety, outdated `@modelcontextprotocol/sdk ^1.9.0`.

### 9. `vynnlee/google-flow-mcp`
- **Profile:** ★8, unlinked derivative of `TMSSS05` (`3,279 LOC`), MIT, stale since `2026-08-30`.
- **Critical Findings:**
  - Retains `launchKiaraProfile` from `TMSSS05`.
  - **Hardcoded Google API key (`AIza...[REDACTED]`)** committed in `src/index.js:365` and `src/tools/generate-image.js:406`!
  - `handleGenerateImage` is `430` lines (cognitive `125`), `6` empty `catch` blocks, checks a `.mcpb` binary bundle directly into Git (`6.3 MB` repo).

### 10. `LeoSzn12/google-flow-mcp-v4`
- **Profile:** ★1, 5 TS files (`1,073 LOC`), stale since `2026-08-11`, no tests, no CI, no `LICENSE`.
- **Findings:**
  - Despite calling itself a "clean browser bridge", `src/tools.ts:handleTool` is a **266-line switch with cyclomatic complexity 60 and cognitive complexity 193**, paired with **8 empty `catch` blocks**, hardcoded macOS Chrome default (`/Applications/Google Chrome.app/...`), and author-specific `/Volumes/Xstorage/...` paths in `README.md`.
  - Only reusable idea: `src/guard.ts` (`PaidGuard` single-use 5-minute TTL credit authorization).
- **Verdict (School 5):** Textbook cautionary examples of *"vibe-coded / agentic slop"*—shipped without lint, tests, secret scanning, ownership boundaries, or abstraction discipline.
