<!-- TARGET: LeoSzn12/google-flow-mcp-v4 -->
<!-- TITLE: Architectural & Maintainability Audit: High-Complexity Switch, Error Swallowing & Domain Direction -->

Hi @LeoSzn12,

I recently conducted a comparative structural and codebase-graph audit across **10 open-source Google Flow MCP servers** using `codebase-memory-mcp`, published publicly here for open discussion:
👉 **https://github.com/sandikodev/google-flow-mcp-audit**

### What Works Well
- `src/guard.ts` (`PaidGuard`: single-use, 5-minute TTL credit authorization with `maxBudgetCredits`) is a clean, lightweight safety primitive.

### Maintainability & Ergonomic Gaps Observed
1. **Peak cognitive complexity in `src/tools.ts:handleTool`:**
   - Despite positioning as a thin clean bridge, `handleTool` is a **266-line monolith** with cyclomatic complexity **60** and cognitive complexity **193**—the highest single-function cognitive score across all 10 repos audited. Splitting each tool into its own module (e.g., `src/tools/*.ts`) will immediately make it maintainable.
2. **Silent error swallowing (`8` empty `catch {}` blocks):**
   - Multiple `catch {}` blocks in `src/` swallow failures silently instead of returning structured, recoverable error codes (`NOT_LOGGED_IN`, `TIMEOUT`, etc.).
3. **Hardcoded author/macOS paths & missing governance:**
   - `src/browser.ts:8-10` defaults `CHROME_PATH` to macOS Chrome without Linux/Windows fallback detection; `README.md` still hardcodes `/Volumes/Xstorage/MCP - Googel Flow 2`; and the repository has no `LICENSE` file (despite claiming MIT in README), no tests, and no CI.
4. **Unclear niche (raw DOM vs domain tools):**
   - Exposing raw `flow_snapshot` / `flow_click` / `flow_type` primitives pushes UI fragility directly into the LLM's context window (unlike domain-level bridges such as `ParkSangGwon/google-flow-mcp`). Clarifying whether this project targets *minimal generic Flow DOM scripting* or evolving into domain-level tools with tests/CI would give users a much clearer path.

Feel free to follow [`sandikodev/google-flow-mcp-audit`](https://github.com/sandikodev/google-flow-mcp-audit) to compare patterns across the ecosystem!
