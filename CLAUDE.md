# CLAUDE.md — Claude Code Instructions for AI Motion Studio

Read [AGENTS.md](AGENTS.md) first — all tool routing, license guardrails, and delivery checks apply identically here.

## Quick Workflow for Claude Code

1. **Inspect environment:** Run `./setup/install.sh --check` before proposing installs.
2. **Load the right skill:** Read the matching file in `skills/<domain>/SKILL.md` before writing scene code or running pipelines.
3. **Core Motion Default:** Use **HyperFrames** (`templates/hyperframes/`) for fast HTML/CSS/JS motion graphics or **Remotion** (`templates/remotion/`) for React-driven videos, then master with `pipelines/render-and-master.sh`.
4. **Core 3D Default:** Use **Three.js** (`templates/threejs/`) for real-time WebGL shots, **Blender MCP** (`mcp/mcp-config.example.json`) for offline studio renders, and **TRELLIS** / **trimesh** for 3D asset generation and validation.
5. **Respect licenses & maintenance status:**
   - Never suggest `Chatterbox` (retired Aug 2026) or archived `facebookresearch/demucs` (use `adefossez/demucs`) without warning the user.
   - For commercial work, default to `gsplat` over `graphdeco-inria/gaussian-splatting`, and warn before using `AudioCraft` weights, `LYGIA`, `Hunyuan3D-2`, or `Fish Speech`.
