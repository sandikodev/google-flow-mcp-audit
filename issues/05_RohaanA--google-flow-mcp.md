<!-- TARGET: RohaanA/google-flow-mcp -->
<!-- TITLE: Architectural Audit: Finding the Protocol-First Niche (Read/Inspect RPCs + Browser Execution) -->

Hi @RohaanA,

I recently conducted a comparative structural and codebase-graph audit across **10 open-source Google Flow MCP servers** using `codebase-memory-mcp`, published publicly here for open discussion:
👉 **https://github.com/sandikodev/google-flow-mcp-audit**

### What Stands Out in `RohaanA/google-flow-mcp`
- **Lowest peak complexity in the entire ecosystem:** Across `1,794` `src/` LOC (8 TS files), peak cognitive complexity is only **23** (`parseAgentChunks`, 31 lines), with `0` cycles, `0` empty `catch` blocks, unit tests (`node --test`), and MIT license.
- **`PROTOCOL.md` & `rpc-map.json` are uniquely valuable:** Documenting `batchexecute` RPC IDs, `StreamChat` framing, and why `grecaptcha.enterprise.execute` forces generation requests to run inside a signed-in browser context is one of the best technical artifacts in the Flow MCP ecosystem.

### Gaps & Risks Observed
1. **Fragility of positional protobuf-as-JSON-array parsing:** Mapping private RPC array indices breaks silently whenever Google ships a new `boq_labs-ai-sandbox-frontend` build, creating a dual maintenance surface alongside `src/ui.ts`.
2. **Stagnant since `2026-09-27` and no CI:** No automated GitHub Actions check runs `npm test` / `tsc --noEmit`.

### Suggested Niche & Strategic Direction
Rather than trying to replace Playwright/DOM actions everywhere (which still remain safer for composer clicks and reCAPTCHA-gated generation), **`RohaanA/google-flow-mcp` has a super compelling niche as a fast, read-only protocol inspection & status/media-listing engine**—or as a shared `@flow-mcp/protocol` library that clean bridges like `ParkSangGwon/google-flow-mcp` can use for instant project/job/credit reads without DOM scraping.

Feel free to follow [`sandikodev/google-flow-mcp-audit`](https://github.com/sandikodev/google-flow-mcp-audit) and join the ecosystem architecture discussion!
