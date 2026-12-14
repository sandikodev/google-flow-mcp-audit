<!-- TARGET: GTAI-1/flow-mcp -->
<!-- TITLE: Architectural Audit: Scope Boundaries, Package Bloat, Test Gates & Maintainability Roadmap -->

Hi @GTAI-1,

First, huge respect for what `GTAI-1/flow-mcp` achieved—with 1.3k+ stars, it is clearly the most feature-complete creative workflow in the ecosystem and introduced several great ideas (the 45s `patient` async wrapper + `flow_wait`, `inEnglish()` URL normalization, `flow_agent_images` ZIP batching, and `RemoteCore` multi-client serialization).

I recently ran a deep comparative codebase audit across **10 open-source Google Flow MCP servers** using call-graph & complexity analysis (`codebase-memory-mcp`) and published the findings here for open maintainer discussion:
👉 **https://github.com/sandikodev/google-flow-mcp-audit**

### Key Structural Findings for `GTAI-1/flow-mcp`
1. **Missing scope boundaries & heavy dependency bloat:**
   - `package.json` bundles browser automation alongside `@huggingface/transformers`, `kokoro-js`, `whisper.cpp` downloads, FFmpeg editing, and a local HTTP Web Studio (`:8787`). Users who only want a clean Google Flow MCP bridge inherit heavy ML/TTS dependencies and an extra listening port.
2. **Monolithic `src/flow.ts` (`2,529` lines out of `6,657` `src/` LOC):**
   - Concentrating composer, agent batching, characters, scene extension, and CDP download logic into one 2,500+ line file makes every Flow UI update risky to patch.
3. **Zero automated tests & missing governance files:**
   - `"test"` in `package.json` currently exits `1` (`no test specified`), there is no CI workflow, no `LICENSE` file in the repository root, and no `SECURITY.md`.
4. **Untested Linux/Windows platform paths:**
   - `src/platform.ts` explicitly notes that the Linux and Windows branches were written from docs and haven't been verified on real machines.

### Actionable Roadmap Suggestions
- **Split responsibilities into composable packages/servers:** Separate `flow-mcp` (pure Google Flow browser bridge) from optional post-production (`assemble`/`captions`/`narrate`/`presenter`) and the `:8787` Web Studio UI.
- **Break up `src/flow.ts`:** Extract `composer`, `agent-batch`, `characters`, `downloads`, and `scene-extend` into small, focused modules (keeping cognitive complexity `< 25` per function; currently `runAgentBatch` is at `59`).
- **Add minimum quality gates:** Add a root `LICENSE` file, `tsc --noEmit`, ESLint, unit tests for queue/quote/state parsing, and a `stdio` JSON-RPC contract test (as seen in `ParkSangGwon/google-flow-mcp`).

I'd love to discuss how `GTAI-1/flow-mcp` can keep its creator-friendly power while becoming modular and maintainable long-term—feel free to follow [`sandikodev/google-flow-mcp-audit`](https://github.com/sandikodev/google-flow-mcp-audit)!
