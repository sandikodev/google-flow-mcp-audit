<!-- TARGET: miyakejima/google-flow-mcp -->
<!-- TITLE: Architectural Review: Modularizing flow-adapter.ts & Elevating Headless/CDP Onboarding -->

Hi @miyakejima,

I recently conducted a comparative structural and codebase-graph audit across **10 open-source Google Flow MCP servers** (using call-graph & complexity analysis via `codebase-memory-mcp` alongside manual source inspection), published publicly here for ecosystem discussion:
👉 **https://github.com/sandikodev/google-flow-mcp-audit**

### What This Repo Does Exceptionally Well
Out of all 10 implementations audited, **`miyakejima/google-flow-mcp` stood out as #1 in account-contract safety and asset provenance**:
- **Dynamic capability discovery (`flow_inspect_account`):** Prevents agents from hallucinating unsupported models, aspect ratios, or upgrade-locked upscales by failing closed against live account capabilities.
- **Strict job-to-asset identity tracking:** Never falls back to guessing "latest visible tile"; records `.flow.json` manifests and SHA-256 checksums.
- **Multi-account profile isolation & PID locks (`src/browser-manager.ts`):** Clean file-lock discipline with stale-lock recovery.
- **Clean dependency footprint & governance:** `0` circular dependencies, `0` empty `catch` blocks, max cognitive complexity `33`, `AGENTS.md`, `SECURITY.md`, CI, and unit tests.

### Concrete Opportunities for Improvement (Observed in Audit)
1. **Decompose `src/flow-adapter.ts` (`1,359` lines):** Roughly 41% of `src/` (`3,306` total LOC) currently lives inside this single file, mixing account classification, selector probing, composer automation, upscaling, and tracked downloads. Splitting it into `src/flow/{accounts,capabilities,generation,upscale,downloads}.ts` (similar to `ParkSangGwon/google-flow-mcp`) will greatly improve long-term maintainability as Flow's UI evolves.
2. **Promote `--cdp` attach to a first-class onboarding path:** Requiring an unpacked Chrome extension (`Flow Login Bridge` + `127.0.0.1:37421..37430` cookie bridge) works great on local desktops, but creates friction on **headless Linux servers or SSH-tunneled browser setups** where Chrome runs on another machine. Making `FLOW_MCP_CDP_PORT` / `--cdp` a documented primary alternative (with `RawCdp` hung-tab probing) would unlock remote/CLI users cleanly.
3. **Clarify scope around Scene Builder:** Explicitly documenting whether Scene Builder (`flow_scene_extend`) is in-scope or intentionally out-of-scope helps users choose the right tool for their workflow.

### Suggested Niche & Long-Term Direction
Position `miyakejima/google-flow-mcp` as **the multi-account, audit-grade asset generation & upscale MCP**—preserving your strong contract enforcement while slimming `flow-adapter.ts` and smoothing CDP-first usage.

You're very welcome to check out [`sandikodev/google-flow-mcp-audit`](https://github.com/sandikodev/google-flow-mcp-audit) and chime in on cross-repo standards!
