<!-- TARGET: vynnlee/google-flow-mcp -->
<!-- TITLE: Security & Maintainability Audit: Hardcoded Google API Key, Inherited Profile Leak & Complexity -->

Hi @vynnlee,

I recently conducted a comparative structural and codebase-graph audit across **10 open-source Google Flow MCP servers** using `codebase-memory-mcp`, published publicly here:
👉 **https://github.com/sandikodev/google-flow-mcp-audit**

### Urgent Security Findings
1. **Hardcoded Google API key committed in source code:**
   - A hardcoded `AIza...[REDACTED]` key appears in `https://aisandbox-pa.googleapis.com/v1/credits?key=AIza...[REDACTED]` at:
     - `src/index.js:365`
     - `src/tools/generate-image.js:406`
   - **Action needed:** Rotate/revoke this API key immediately in Google Cloud Console, remove it from code (read dynamically or via user session), and scrub Git history (plus rebuild/remove the committed `google-flow-mcp-1.2.0.mcpb` binary archive if it contains the same string).
2. **Inherited personal profile identifier (`Kiara`) & unlinked derivative state:**
   - Graph comparison shows shared code lineage with `TMSSS05/google-flow-browser-mcp`, including `launchKiaraProfile` in `src/browser/launch-profile.js:20`, `src/index.js:23,323`, and `src/browser/connect.js:83`. Rename to a generic configurable profile and properly attribute upstream if derived from `TMSSS05`.

### Maintainability Findings
- **High complexity & silent failures:** `handleGenerateImage` (`src/tools/generate-image.js`) is `430` lines with cognitive complexity **125**; `handleGenerateVideo` is `256` lines with cognitive complexity **102**; and there are **6 empty `catch {}` blocks** in `src/`.
- **No automated tests or CI:** Consider migrating to TypeScript + `vitest` contract tests and avoiding committing `.mcpb` binary artifacts directly to Git (use GitHub Releases instead).

Full comparative audit notes are documented at [`sandikodev/google-flow-mcp-audit`](https://github.com/sandikodev/google-flow-mcp-audit).
