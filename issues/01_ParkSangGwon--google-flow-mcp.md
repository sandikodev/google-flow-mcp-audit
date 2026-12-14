<!-- TARGET: ParkSangGwon/google-flow-mcp -->
<!-- TITLE: Architectural Review & Roadmap Discussion: Keeping the Clean Core While Closing Key Ergonomic Gaps -->

Hi @ParkSangGwon,

I recently conducted a comparative structural and codebase-graph audit across **10 open-source Google Flow MCP servers** (using call-graph & complexity analysis via `codebase-memory-mcp` alongside manual source inspection), compiled publicly here for the community to follow and discuss:
👉 **https://github.com/sandikodev/google-flow-mcp-audit**

### What This Repo Does Exceptionally Well
Out of all 10 implementations audited, **`ParkSangGwon/google-flow-mcp` ranked #1 in engineering discipline, ownership boundaries, and operational robustness**:
- **Clean dependency direction:** `tools → flow → browser → lib` ([`docs/architecture.md`](https://github.com/ParkSangGwon/google-flow-mcp/blob/main/docs/architecture.md)), `0` circular dependencies, `0` empty `catch` blocks, and only 3 focused runtime dependencies (`@modelcontextprotocol/sdk`, `playwright-core`, `zod`).
- **Low cognitive complexity across the board:** Out of 139 functions in `src/`, nearly every function stays under cognitive complexity `19`.
- **Real production safeguards:** `Mutex` tab serialization (`BUSY`), `RawCdp` liveness probes (`doctor --close-hung`) to prevent hung tabs from wedging Playwright, mandatory `auto_confirm: false` dry-runs, and on-disk job records (`resume: true`) to avoid double-billing.
- **Complete quality gates:** `vitest` (unit + contract + e2e), ESLint, Prettier, `tsc --noEmit`, `docs:check`, `SECURITY.md`, and MIT license.

### Concrete Opportunities for Improvement (Observed in Audit)
1. **Refactor `src/tools/inspect.ts:run`:** It is the single complexity outlier in `src/` (`87` lines, cyclomatic `24`, cognitive `83`). Splitting snapshot, diff, text-search, and network-watch branches into focused helpers will bring it in line with the rest of your codebase.
2. **Internationalization / `?hl=en` resilience (`src/flow/labels.ts`):** Currently labels target English and Korean. Consider either forcing `?hl=en` on Flow navigation (as `GTAI-1/flow-mcp` does cleanly via `inEnglish()`) or externalizing locale packs so non-EN/KO Google accounts don't hit `UI_NOT_FOUND`.
3. **Live capability discovery (inspired by `miyakejima/google-flow-mcp`):** Exposing a lightweight capability-inspection output (which models, ratios, and upscales the active Flow plan currently surfaces) prevents agents from guessing plan-locked options.
4. **Optional non-blocking `task_id` wait mode:** Some MCP clients (e.g., Codex / CLI runners) enforce a strict ~60s tool-call timeout. Supporting an optional immediate `task_id` return + polling pattern alongside `resume: true` would improve compatibility without sacrificing your clean synchronous default.

### Suggested Niche & Long-Term Direction
Keep protecting your core boundary—do **not** bundle TTS, Whisper, FFmpeg, or local HTTP web panels into this repo. Position `ParkSangGwon/google-flow-mcp` explicitly as **the lean, reliable, composable stdio core bridge** for Google Flow (working seamlessly locally or behind remote MCP/OAuth bridges like `sandikodev/span`), letting separate tools handle post-production.

Feel free to subscribe/comment on [`sandikodev/google-flow-mcp-audit`](https://github.com/sandikodev/google-flow-mcp-audit) if you'd like to collaborate on shared conventions across the ecosystem!
