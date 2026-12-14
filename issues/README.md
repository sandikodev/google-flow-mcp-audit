# Issue Drafts for Ecosystem Maintainers

These issue drafts are prepared for review before publishing to upstream repositories.
All drafts link back to the public audit observatory ([`sandikodev/google-flow-mcp-audit`](https://github.com/sandikodev/google-flow-mcp-audit)) so maintainers can track updates, compare architectural schools, and discuss shared standards.

## Draft Index

| # | Target Repo | Proposed Title | Focus / Niche | Draft File | Published Issue |
|---|---|---|---|---|---|
| 1 | `ParkSangGwon/google-flow-mcp` | `Architectural Review & Roadmap Discussion: Keeping the Clean Core While Closing Key Ergonomic Gaps` | Reference clean bridge; refactor `inspect.ts:run`, locale/i18n, capability check | [01_ParkSangGwon--google-flow-mcp.md](01_ParkSangGwon--google-flow-mcp.md) | [#13](https://github.com/ParkSangGwon/google-flow-mcp/issues/13) |
| 2 | `miyakejima/google-flow-mcp` | `Architectural Review: Modularizing flow-adapter.ts & Elevating Headless/CDP Onboarding` | Contract & multi-account; split `1,359`-LOC adapter, first-class `--cdp` | [02_miyakejima--google-flow-mcp.md](02_miyakejima--google-flow-mcp.md) | [#28](https://github.com/miyakejima/google-flow-mcp/issues/28) |
| 3 | `GTAI-1/flow-mcp` | `Architectural Audit: Scope Boundaries, Package Bloat, Test Gates & Maintainability Roadmap` | All-in-one studio; decouple TTS/Whisper/FFmpeg/Studio, split `flow.ts`, add LICENSE & tests | [03_GTAI-1--flow-mcp.md](03_GTAI-1--flow-mcp.md) | [#62](https://github.com/GTAI-1/flow-mcp/issues/62) |
| 4 | `MuntasirMalek/google_flow_on_antigravity` | `Maintainability Audit: Diverging Complexity vs Upstream GTAI-1/flow-mcp & Path Forward` | Antigravity derivative; complexity cliff (`181`), studio cycle, upstream sync | [04_MuntasirMalek--google_flow_on_antigravity.md](04_MuntasirMalek--google_flow_on_antigravity.md) | [#1](https://github.com/MuntasirMalek/google_flow_on_antigravity/issues/1) |
| 5 | `RohaanA/google-flow-mcp` | `Architectural Audit: Finding the Protocol-First Niche (Read/Inspect RPCs + Browser Execution)` | Private RPC reverse-engineering; pair `PROTOCOL.md` with DOM hybrid | [05_RohaanA--google-flow-mcp.md](05_RohaanA--google-flow-mcp.md) | [#1](https://github.com/RohaanA/google-flow-mcp/issues/1) |
| 6 | `hitjcl/google-flow-mcp` | `Architectural Audit: Modularizing server.ts & Clarifying Scope` | Minimal adapter; split `526`-LOC `createGoogleFlowServer`, clarify niche | [06_hitjcl--google-flow-mcp.md](06_hitjcl--google-flow-mcp.md) | [#4](https://github.com/hitjcl/google-flow-mcp/issues/4) |
| 7 | `Dilantha-Wijesinghe/google-flow-mcp` | `Architectural Audit: Decomposing src/flow.ts & Adding Contract Tests` | Nano Banana image-only utility; split `680`-LOC `flow.ts`, add Vitest checks | [07_Dilantha-Wijesinghe--google-flow-mcp.md](07_Dilantha-Wijesinghe--google-flow-mcp.md) | [#1](https://github.com/Dilantha-Wijesinghe/google-flow-mcp/issues/1) |
| 8 | `TMSSS05/google-flow-browser-mcp` | `Security & Maintainability Audit: Leaked Personal Profile Name, Governance & Project Direction` | Early Playwright+CDP wave; remove `launchKiaraProfile`, add LICENSE & tests | [08_TMSSS05--google-flow-browser-mcp.md](08_TMSSS05--google-flow-browser-mcp.md) | [#4](https://github.com/TMSSS05/google-flow-browser-mcp/issues/4) |
| 9 | `vynnlee/google-flow-mcp` | `Security & Maintainability Audit: Hardcoded Google API Key, Inherited Profile Leak & Complexity` | Urgent key rotation (`AIza...[REDACTED]`), remove `Kiara` profile, attribution | [09_vynnlee--google-flow-mcp.md](09_vynnlee--google-flow-mcp.md) | [#1](https://github.com/vynnlee/google-flow-mcp/issues/1) |
| 10 | `LeoSzn12/google-flow-mcp-v4` | `Architectural & Maintainability Audit: High-Complexity Switch, Error Swallowing & Domain Direction` | Raw DOM bridge; refactor `handleTool` (`cognitive 193`), fix 8 empty catches, cross-OS | [10_LeoSzn12--google-flow-mcp-v4.md](10_LeoSzn12--google-flow-mcp-v4.md) | [#2](https://github.com/LeoSzn12/google-flow-mcp-v4/issues/2) |

## Publishing (After Review)

Each draft starts with a `<!-- TITLE: ... -->` metadata header. Once reviewed, issues can be submitted selectively or in batch via `gh issue create`.
