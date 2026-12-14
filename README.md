# Google Flow MCP Ecosystem — Deep Architectural Audit

An independent engineering observatory by [@sandikodev](https://github.com/sandikodev) tracking, indexing, and auditing open-source **Model Context Protocol (MCP)** servers for **Google Flow** (`flow.google.com` / `labs.google/fx/tools/flow`).

All 10 upstream repositories are mounted as pinned Git submodules under [`repos/`](repos/) and analyzed using **Codebase Memory MCP** (call graphs, cyclomatic/cognitive complexity, layer boundaries, dependency cycles, and cross-repo graph diffs) alongside manual source inspection.

---

## Why This Audit Exists

Most unofficial Google Flow MCP servers emerged rapidly through AI-assisted coding. While many "appear to work" on a demo prompt, deeper structural inspection reveals wide disparities in:

- **Scope & Ownership Boundaries** (clean browser bridge vs. 3,400-line monoliths bundling TTS, Whisper, FFmpeg, and HTTP web panels)
- **Failure Modes & Credit Safety** (idempotent job persistence and dry-runs vs. double-charging on MCP timeouts)
- **Maintainability & Testing** (Vitest contract suites + ESLint + CI vs. zero tests and `cognitive complexity > 180`)
- **Security & Hygiene** (dedicated ephemeral profiles vs. leaked personal profiles and hardcoded Google API keys)

Every program is shaped by the problem it tried to solve, a mental model, and a philosophy. This repository documents those models honestly so maintainers and contributors can find their rightful niche, fix structural debt, and align on sustainable boundaries.

---

## Submodule Inventory (5 Architectural Schools)

| School / Philosophy | Repository | Submodule Path | Stars | Latest Push | Role in Ecosystem |
|---|---|---|---:|---|---|
| **1. Clean Modular Bridge** | [`ParkSangGwon/google-flow-mcp`](https://github.com/ParkSangGwon/google-flow-mcp) | [`repos/ParkSangGwon--google-flow-mcp`](repos/ParkSangGwon--google-flow-mcp) | 19 | 2026-12-07 | **Reference architecture** for clean layers, `Mutex`, `RawCdp`, tests, Scene Builder |
| **1. Clean Modular Bridge** | [`hitjcl/google-flow-mcp`](https://github.com/hitjcl/google-flow-mcp) | [`repos/hitjcl--google-flow-mcp`](repos/hitjcl--google-flow-mcp) | 11 | 2026-08-02 | Minimal `@modelcontextprotocol/server` v2 adapter + `StateStore` + validator |
| **1. Clean Modular Bridge** | [`Dilantha-Wijesinghe/google-flow-mcp`](https://github.com/Dilantha-Wijesinghe/google-flow-mcp) | [`repos/Dilantha-Wijesinghe--google-flow-mcp`](repos/Dilantha-Wijesinghe--google-flow-mcp) | 0 | 2026-10-14 | Micro image-only (Nano Banana) bridge |
| **2. Contract & Multi-Account** | [`miyakejima/google-flow-mcp`](https://github.com/miyakejima/google-flow-mcp) | [`repos/miyakejima--google-flow-mcp`](repos/miyakejima--google-flow-mcp) | 52 | 2026-11-29 | Live capability discovery, multi-account isolation, extension cookie bridge |
| **3. All-in-One Studio Appliance** | [`GTAI-1/flow-mcp`](https://github.com/GTAI-1/flow-mcp) | [`repos/GTAI-1--flow-mcp`](repos/GTAI-1--flow-mcp) | 1,373 | 2026-12-09 | Dominant full-pipeline studio (Flow + Kokoro TTS + Whisper + FFmpeg + `:8787` UI) |
| **3. All-in-One Studio Appliance** | [`MuntasirMalek/google_flow_on_antigravity`](https://github.com/MuntasirMalek/google_flow_on_antigravity) | [`repos/MuntasirMalek--google_flow_on_antigravity`](repos/MuntasirMalek--google_flow_on_antigravity) | 1 | 2026-12-09 | Unlinked derivative of `GTAI-1/flow-mcp` adding Antigravity skills & parallel composer |
| **4. Private RPC Reverse-Engineering** | [`RohaanA/google-flow-mcp`](https://github.com/RohaanA/google-flow-mcp) | [`repos/RohaanA--google-flow-mcp`](repos/RohaanA--google-flow-mcp) | 21 | 2026-09-27 | Protocol-first approach (`batchexecute` / `StreamChat` RPCs + `PROTOCOL.md`) |
| **5. Thin DOM / Early Agent Wave** | [`TMSSS05/google-flow-browser-mcp`](https://github.com/TMSSS05/google-flow-browser-mcp) | [`repos/TMSSS05--google-flow-browser-mcp`](repos/TMSSS05--google-flow-browser-mcp) | 136 | 2026-05-31 | Early Playwright+CDP multi-tool wave (stale; leaks personal profile name) |
| **5. Thin DOM / Early Agent Wave** | [`vynnlee/google-flow-mcp`](https://github.com/vynnlee/google-flow-mcp) | [`repos/vynnlee--google-flow-mcp`](repos/vynnlee--google-flow-mcp) | 8 | 2026-08-30 | Unlinked derivative of `TMSSS05` (leaks `AIza...` API key + `Kiara` profile) |
| **5. Thin DOM / Early Agent Wave** | [`LeoSzn12/google-flow-mcp-v4`](https://github.com/LeoSzn12/google-flow-mcp-v4) | [`repos/LeoSzn12--google-flow-mcp-v4`](repos/LeoSzn12--google-flow-mcp-v4) | 1 | 2026-08-11 | Raw DOM-primitive bridge (`flow_snapshot`/`click`/`type`) + single-use `PaidGuard` |

---

## Audit Reports

1. **[Quantitative & Graph Audit Matrix](docs/AUDIT_MATRIX.md)** — Exact LOC, codebase-memory graph node/edge counts, max cognitive complexity, cycle detection, test/CI coverage, and static code smells.
2. **[Deep Architectural Reviews (All 10 Repos)](docs/DEEP_REVIEWS.md)** — Mental model, ownership boundaries, graph findings, concrete flaws, and verdict per repository.
3. **[Strategic Recommendations & Ecosystem Roadmap](docs/STRATEGIC_RECOMMENDATIONS.md)** — Actionable proposals for each school of thought, discussion points for maintainers, and how infrastructure bridges like [`sandikodev/span`](https://github.com/sandikodev/span) remove transport/auth bloat from MCP servers.

---

## Working With This Repository

Clone with all pinned submodules:

```bash
git clone --recurse-submodules git@github.com:sandikodev/google-flow-mcp-audit.git
```

Update submodules later when re-auditing upstream changes:

```bash
git submodule update --remote --merge
```
