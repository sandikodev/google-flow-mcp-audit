<!-- TARGET: Dilantha-Wijesinghe/google-flow-mcp -->
<!-- TITLE: Architectural Audit: Decomposing src/flow.ts & Adding Contract Tests -->

Hi @Dilantha-Wijesinghe,

I recently conducted a comparative structural and codebase-graph audit across **10 open-source Google Flow MCP servers** using `codebase-memory-mcp`, published publicly here:
👉 **https://github.com/sandikodev/google-flow-mcp-audit**

### What Works Well
- Very clean micro-utility footprint (`5` TS files, `941` `src/` LOC), MIT license, CI workflow, `0` cycles, `0` empty `catch` blocks, and low cognitive complexity (`<= 24`).
- Clear single-purpose focus: Nano Banana image generation over your own signed-in Chrome.

### Areas for Improvement
1. **Monolithic `src/flow.ts` (`680` lines):** 72% of `src/` lives in one file (`src/flow.ts`). Splitting project navigation, settings application, prompt submission, and grid-settled download detection into separate modules will make UI selector updates much safer.
2. **No automated unit/contract tests:** `scripts/call.mjs` is useful for manual smoke runs, but adding mocked unit + stdio JSON-RPC contract tests in CI (like `ParkSangGwon/google-flow-mcp`) prevents regressions.
3. **Explicitly document scope boundaries:** Clarifying in `README.md` that this repo intentionally focuses on *lightweight image-only generation* (0-credit stills) helps users pick it intentionally over heavier full-video suites.

Feel free to follow [`sandikodev/google-flow-mcp-audit`](https://github.com/sandikodev/google-flow-mcp-audit) for ongoing cross-repo discussions!
