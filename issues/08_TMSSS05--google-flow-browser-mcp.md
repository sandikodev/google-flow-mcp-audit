<!-- TARGET: TMSSS05/google-flow-browser-mcp -->
<!-- TITLE: Security & Maintainability Audit: Leaked Personal Profile Name, Governance & Project Direction -->

Hi @TMSSS05,

I recently conducted a comparative structural and codebase-graph audit across **10 open-source Google Flow MCP servers** using `codebase-memory-mcp`, published publicly here:
👉 **https://github.com/sandikodev/google-flow-mcp-audit**

### Critical Hygiene & Maintainability Findings
1. **Personal profile identifiers leaked in source code:**
   - Function names and log messages expose a personal profile identifier (`launchKiaraProfile` in `src/browser/launch-profile.js:13`, `src/index.js:11,224`, and `Launching Chrome with Kiara profile` in `src/browser/connect.js:77`). Genericize this to a configurable profile name (e.g., `launchFlowProfile`).
2. **Missing governance & quality gates:**
   - No `LICENSE` file in the repository root, no `SECURITY.md`, no automated tests (only shell smoke scripts), no TypeScript/schema typing in `src/`, and outdated `@modelcontextprotocol/sdk ^1.9.0`.
3. **High-complexity tool handlers & error swallowing:**
   - `handleUseGridArchitect` (`146` lines, cognitive complexity `82`) and `handleGenerateImage` (`325` lines, cognitive `77`), plus `2` empty `catch {}` blocks.
4. **Stale upstream state (last pushed `2026-05-31`):**
   - If this repo is no longer actively maintained for current Google Flow UI builds, consider either adding a clear status/archive notice in `README.md` or adopting modular TypeScript + contract tests before inviting new users.

Full metrics and comparisons across the ecosystem are available at [`sandikodev/google-flow-mcp-audit`](https://github.com/sandikodev/google-flow-mcp-audit).
