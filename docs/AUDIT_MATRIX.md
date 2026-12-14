# Quantitative & Graph Audit Matrix

Audit baseline captured on **2026-12-14** against the pinned submodule commits in [`repos/`](../repos/).  
Structural metrics were gathered using **Codebase Memory MCP** (`index_repository(mode="full")`, `get_architecture`, `query_graph`, `compare_graphs`, `check_index_coverage`) combined with static source analysis over `src/`.

---

## 1. Repository Health, Governance & Codebase Graph Overview

| Repository | `src/` Files | `src/` LOC | Largest `src/` File (Lines) | Graph Nodes / Edges | Tests | CI | License | `SECURITY.md` | Cycles |
|---|---:|---:|---|---:|---|---|---|---|---:|
| **`ParkSangGwon/google-flow-mcp`** | 33 | 3,425 | `src/flow/composer.ts` (695) | 549 / 1,488 | Yes (`vitest`) | Yes | MIT | Yes | 0 |
| **`miyakejima/google-flow-mcp`** | 16 | 3,306 | `src/flow-adapter.ts` (1,359) | 440 / 1,334 | Yes (`tsx --test`) | Yes | MIT | Yes | 0 |
| **`GTAI-1/flow-mcp`** | 19 | 6,657 | `src/flow.ts` (2,529) | 682 / 2,567 | No (`exit 1`) | No | None | No | 0 |
| **`MuntasirMalek/google_flow_on_antigravity`** | 21 | 8,411 | `src/flow.ts` (3,452) | 793 / 3,020 | No (`exit 1`) | No | ISC | No | **1** |
| **`RohaanA/google-flow-mcp`** | 8 | 1,794 | `src/protocol.ts` (575) | 333 / 767 | Yes (`node --test`) | No | MIT | No | 0 |
| **`hitjcl/google-flow-mcp`** | 7 | 1,492 | `src/server.ts` (544) | 150 / 390 | Yes (`node --test`) | No | MIT | No | 0 |
| **`Dilantha-Wijesinghe/google-flow-mcp`** | 5 | 941 | `src/flow.ts` (680) | 138 / 319 | No | Yes | MIT | No | 0 |
| **`TMSSS05/google-flow-browser-mcp`** | 25 | 3,209 | `src/navigation/project-navigator.js` (475) | 343 / 1,009 | No | No | None | No | 0 |
| **`vynnlee/google-flow-mcp`** | 21 | 3,279 | `src/navigation/project-navigator.js` (502) | 305 / 814 | No | No | MIT | No | 0 |
| **`LeoSzn12/google-flow-mcp-v4`** | 5 | 1,073 | `src/tools.ts` (408) | 88 / 189 | No | No | None | No | 0 |

> **Coverage note (`check_index_coverage`):** `audit-ParkSangGwon`, `audit-miyakejima`, and `audit-GTAI-1` reported `no_recorded_issue` across `src/` and test scopes. `audit-MuntasirMalek` reported `parse_partial` on two inline-script ranges in `studio/index.html` (`234`, `267`), with `src/` completely indexed.

---

## 2. Complexity & Static Smells (From `codebase-memory-mcp` Cypher Queries)

| Repository | Top Cognitive Hotspot (`src/`) | Lines | Cyclomatic | Cognitive | Max Loop Depth | Empty `catch {}` | Personal Paths / Names | Leaked Keys |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| **`LeoSzn12/google-flow-mcp-v4`** | `handleTool` (`src/tools.ts`) | 266 | 60 | **193** | 1 | 8 | 0 *(2 in README)* | 0 |
| **`MuntasirMalek/google_flow_on_antigravity`** | `runParallelGenerations` (`src/flow.ts`) | 359 | 54 | **181** | 3 | 4 | 0 | 0 |
| **`vynnlee/google-flow-mcp`** | `handleGenerateImage` (`src/tools/generate-image.js`) | 430 | 47 | **125** | 2 | 6 | **4** (`Kiara`) | **2** (`AIza...[REDACTED]`) |
| **`ParkSangGwon/google-flow-mcp`** | `run` (`src/tools/inspect.ts`) | 87 | 24 | **83** | 2 | 0 | 0 | 0 |
| **`TMSSS05/google-flow-browser-mcp`** | `handleUseGridArchitect` (`src/tools/grid-architect.js`) | 146 | 26 | **82** | 2 | 2 | **4** (`Kiara`) | 0 |
| **`GTAI-1/flow-mcp`** | `runAgentBatch` (`src/flow.ts`) | 163 | 26 | **59** | 3 | 1 | 0 | 0 |
| **`miyakejima/google-flow-mcp`** | `pageFor` (`src/browser-manager.ts`) / `connectAccount` (`src/flow-adapter.ts`) | 93 / 107 | 15 / 14 | **33** | 2 | 0 | 0 | 0 |
| **`hitjcl/google-flow-mcp`** | `createGoogleFlowServer` (`src/server.ts`) | 526 | 23 | **25** | 2 | 0 | 0 | 0 |
| **`Dilantha-Wijesinghe/google-flow-mcp`** | `openProject` (`src/flow.ts`) | 38 | 11 | **24** | 1 | 0 | 0 | 0 |
| **`RohaanA/google-flow-mcp`** | `parseAgentChunks` (`src/protocol.ts`) | 31 | 12 | **23** | 2 | 0 | 0 | 0 |

### Interpretation of Complexity Distribution
- **`ParkSangGwon/google-flow-mcp` outlier check:** Out of 139 functions in `src/`, only `src/tools/inspect.ts:run` reaches cognitive complexity `83`; the second highest function in the entire codebase is `awaitOutputs` (`src/flow/composer.ts`) at **19**. That indicates consistent decomposition everywhere except the diagnostic inspector.
- **`MuntasirMalek/google_flow_on_antigravity` degradation vs `GTAI-1/flow-mcp`:** `compare_graphs(audit-GTAI-1, audit-MuntasirMalek)` recorded **655 node additions** (on truncated graph diff) and pushed peak cognitive complexity from **59** (`GTAI-1`) up to **181** (`runParallelGenerations`) and **138** (`queue.ts:work`), while introducing a circular call dependency (`studio.renderStatus <-> studio.poll`).
- **`vynnlee/google-flow-mcp` vs `TMSSS05/google-flow-browser-mcp`:** `compare_graphs` confirmed shared module lineage (`launchKiaraProfile`, `account-check.js`, `project-navigator.js`, `safe-actions.js`) plus 2 newly injected hardcoded Google API keys (`https://aisandbox-pa.googleapis.com/v1/credits?key=AIza...[REDACTED]`) in `src/index.js:365` and `src/tools/generate-image.js:406`.

---

## 3. Dependency Hygiene

| Repository | Runtime Dependencies (`package.json`) | Transport / Ports Opened | Assessment |
|---|---|---|---|
| `ParkSangGwon/google-flow-mcp` | `@modelcontextprotocol/sdk`, `playwright-core`, `zod` | Pure `stdio` (+ connects to Chrome CDP) | **Minimal & Clean** |
| `miyakejima/google-flow-mcp` | `@modelcontextprotocol/sdk`, `playwright`, `zod` | `stdio` + temporary localhost cookie bridge `127.0.0.1:37421..37430` | **Clean** (installs full `playwright` pkg though forbids bundled Chromium) |
| `RohaanA/google-flow-mcp` | `@modelcontextprotocol/sdk`, `playwright-core`, `zod` | Pure `stdio` | **Minimal & Clean** |
| `hitjcl/google-flow-mcp` | `@modelcontextprotocol/server`, `playwright-core`, `zod` | Pure `stdio` | **Minimal & Clean** |
| `Dilantha-Wijesinghe/google-flow-mcp` | `@modelcontextprotocol/sdk`, `playwright-core`, `zod` | Pure `stdio` | **Minimal & Clean** |
| `LeoSzn12/google-flow-mcp-v4` | `@modelcontextprotocol/sdk`, `dotenv`, `puppeteer-core` | Pure `stdio` | **Minimal**, outdated SDK (`^1.5.0`) |
| `TMSSS05/google-flow-browser-mcp` | `@modelcontextprotocol/sdk`, `playwright`, `zod` | Pure `stdio` | Outdated SDK (`^1.9.0`), plain JS |
| `vynnlee/google-flow-mcp` | `@modelcontextprotocol/sdk`, `playwright`, `zod` | Pure `stdio` | Outdated SDK (`^1.9.0`), plain JS |
| `GTAI-1/flow-mcp` | `@huggingface/transformers`, `@modelcontextprotocol/sdk`, `kokoro-js`, `playwright-core`, `zod` | `stdio` + local HTTP Studio (`127.0.0.1:8787`) | **Heavy bloat** (ML/TTS runtime inside Flow MCP) |
| `MuntasirMalek/google_flow_on_antigravity` | `@huggingface/transformers`, `@modelcontextprotocol/sdk`, `kokoro-js`, `playwright-core`, `zod` | `stdio` + local HTTP Studio (`127.0.0.1:8787`) | **Heavy bloat** (same as `GTAI-1`) |
