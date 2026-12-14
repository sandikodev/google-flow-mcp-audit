<!-- TARGET: MuntasirMalek/google_flow_on_antigravity -->
<!-- TITLE: Maintainability Audit: Diverging Complexity vs Upstream GTAI-1/flow-mcp & Path Forward -->

Hi @MuntasirMalek,

I recently conducted a deep comparative codebase audit across **10 open-source Google Flow MCP servers** (including graph-diffing `MuntasirMalek/google_flow_on_antigravity` against `GTAI-1/flow-mcp` using `codebase-memory-mcp`), published here for open discussion:
👉 **https://github.com/sandikodev/google-flow-mcp-audit**

### What Works Well
- Your additions around **Antigravity slash-command skills (`/flow`, `/flow-reset`, `/flow-stop`, `/flow-restart`)**, **`flow_defaults`**, and the **CDP download circuit breaker** (`Browser.downloadWillBegin` / `downloadProgress`) directly address real UX pain points.

### Critical Maintainability Warnings (Graph & Complexity Audit)
1. **Severe complexity regression compared to `GTAI-1/flow-mcp`:**
   - `src/flow.ts` grew from `2,529` lines (upstream) to **`3,452` lines**, and `src/core.ts` reached **`1,067` lines** (`8,411` total `src/` LOC).
   - `runParallelGenerations` in `src/flow.ts` is **359 lines** with cyclomatic complexity **54** and cognitive complexity **181** (loop depth 3).
   - `work` in `src/queue.ts` has cognitive complexity **138**; `waitForDownloadedFile` is **98**.
   - `empty_catch` blocks increased from `1` to `4`, and `studio/index.html` introduced a circular call dependency (`renderStatus <-> poll`).
2. **No tests, no CI, and inherited dependency bloat:**
   - Still has `"test": "echo \"Error: no test specified\" && exit 1"`, no ESLint/CI, and pulls `@huggingface/transformers` + `kokoro-js` even for users who only want Antigravity Flow commands.
3. **Unlinked fork risk:**
   - Because this repo is not linked as a GitHub fork of `GTAI-1/flow-mcp`, every upstream Flow UI fix has to be manually ported into a 3,452-line file.

### Constructive Recommendations
- **Decompose `runParallelGenerations` and `src/flow.ts`** into small, single-purpose modules before adding more features.
- **Contribute the genuinely valuable pieces upstream** (`flow_defaults`, `flow_stop`, CDP download monitor, and Antigravity `SKILL.md` templates) via clean PRs—or clearly scope this repo as a thin Antigravity skill/config wrapper on top of a modular core rather than maintaining a diverging 8.4k-LOC monolith.
- **Add unit tests for `defaults.ts` and `queue.ts`** plus `tsc --noEmit` in GitHub Actions.

Full metrics and side-by-side comparison are available at [`sandikodev/google-flow-mcp-audit`](https://github.com/sandikodev/google-flow-mcp-audit).
