<!-- TARGET: hitjcl/google-flow-mcp -->
<!-- TITLE: Architectural Audit: Modularizing server.ts & Clarifying Scope -->

Hi @hitjcl,

I recently conducted a comparative structural and codebase-graph audit across **10 open-source Google Flow MCP servers** using `codebase-memory-mcp`, published publicly here:
👉 **https://github.com/sandikodev/google-flow-mcp-audit**

### What Works Well
- Clean, minimal footprint (`7` TS files, `1,492` `src/` LOC), MIT license, `0` cycles, `0` empty `catch` blocks, max cognitive complexity `25`, plus `StateStore`, `media-validator` (SHA-256), and unit/stdio tests (`node --test`).
- Interesting early adopter of `@modelcontextprotocol/server` v2.

### Areas for Improvement
1. **Concentrated wiring in `src/server.ts`:** `createGoogleFlowServer` is `526` lines (`src/server.ts` = `544` lines), packing all tool registrations and handlers into a single function. Extracting one module per tool (as in `ParkSangGwon/google-flow-mcp`) would improve readability and test isolation.
2. **No CI workflow & dormant since `2026-08-02`:** Flow UI selectors shift frequently, so stale adapters break silently without live/contract verification or a UI-inspection escape hatch.
3. **Unclear niche vs. mature bridges:** With `ParkSangGwon/google-flow-mcp` (Scene Builder + `Mutex` + `RawCdp`) and `miyakejima/google-flow-mcp` (multi-account + capability discovery), it would help users to either state `hitjcl/google-flow-mcp`'s focused niche (e.g., lightweight `@modelcontextprotocol/server` v2 reference adapter) or archive/point contributors to active upstream standards.

You can view the full cross-repo comparison at [`sandikodev/google-flow-mcp-audit`](https://github.com/sandikodev/google-flow-mcp-audit).
