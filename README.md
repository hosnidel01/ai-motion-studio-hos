# AI Motion Studio

> Turn Codex, Claude Code, or Cursor into a studio-grade motion graphics, 3D, VFX, editing, and audio pipeline — curated and maintained by **[@GMIDave](https://x.com/GMIDave)**.

[![Built by @GMIDave](https://img.shields.io/badge/built%20by-%40GMIDave-000000?style=flat&logo=x)](https://x.com/GMIDave)
[![Tools](https://img.shields.io/badge/open--source%20tools-38-blue)](#the-38-tool-stack)
[![License: MIT](https://img.shields.io/badge/toolkit%20license-MIT-green)](LICENSE)

Instead of vendoring 38 conflicting, multi-gigabyte repositories (Node, Python, C/C++, Rust, Electron, CUDA, and mixed GPL/non-commercial licenses) into one bloated repo, **AI Motion Studio** gives your coding agent a single clean control plane:

- **Agent routing rules** (`AGENTS.md` + `CLAUDE.md`) so your agent picks the right engine for every shot.
- **6 standalone skills** (`skills/`) covering motion graphics, 3D/CAD, AI video & Gaussian splatting, editing/export, captions, and voice/audio.
- **Modular installer** (`setup/install.sh`) with profiles so you start with 3 core tools instead of 38.
- **Ready-to-run starter templates** (`templates/`) for HyperFrames, Remotion, Three.js, Manim, Motion Canvas, Tone.js, and CadQuery/trimesh.
- **Production pipeline scripts** (`pipelines/`) for mastering, auto-captions, background cutouts, and 3D mesh inspection.
- **Blender MCP config** (`mcp/mcp-config.example.json`) for prompt-driven 3D modeling & rendering.

---

## Quickstart (Start With the Core 3)

> **Rule #1:** Start with **HyperFrames + Remotion + FFmpeg** for motion graphics (and add **Blender MCP + Three.js + TRELLIS** when you need 3D). Don't install all 38 tools at once.

```bash
git clone https://github.com/gmidave/ai-motion-studio.git
cd ai-motion-studio

# 1. Check what is already installed on your machine
./setup/install.sh --check

# 2. Install the core motion stack (HyperFrames skills, Remotion CLI check, FFmpeg check)
./setup/install.sh core

# 3. Point your agent (Codex, Claude Code, or Cursor) at this repo
#    It will automatically read AGENTS.md / CLAUDE.md and skills/
```

### Install Profiles

| Profile | What it installs / configures | Hardware |
| --- | --- | --- |
| `core` | HyperFrames CLI + skills, Remotion check, FFmpeg check | CPU |
| `motion` | ManimCE, MoviePy, Remotion & Motion Canvas starter setup | CPU |
| `3d` | `mcp-for-blender`, `trimesh`, `open3d`, `cadquery` (optional) | CPU (Blender for rendering) |
| `ai-3d` | `nerfstudio`, `gsplat`, clone instructions for TRELLIS / TripoSR / InstantMesh | NVIDIA GPU (CUDA) |
| `ai-video` | `rembg`, clone instructions for ComfyUI & Wan2.2 | NVIDIA GPU (12–24GB+ VRAM for Wan2.2) |
| `editing` | `yt-dlp`, `whisper.cpp` build guide, LosslessCut / OpenCut links | CPU (GPU optional) |
| `audio` | `demucs` (maintained fork), Chatterbox / AudioCraft / Fish Speech setup notes | CPU / GPU |
| `all` | Runs `core`, `motion`, `3d`, `editing`, and prints GPU/GUI steps | CPU + GPU |

---

## Architecture

```text
ai-motion-studio/
├── AGENTS.md                   # Agent routing for Codex / Cursor
├── CLAUDE.md                   # Agent routing for Claude Code
├── skills/                     # 6 modular agent skills
│   ├── motion-graphics/        # HyperFrames, Remotion, Manim, Motion Canvas, MoviePy
│   ├── 3d-and-cad/             # Blender MCP, Three.js, CAD, Open3D, MeshLab, trimesh
│   ├── ai-video-and-splatting/ # ComfyUI, Wan2.2, TRELLIS, 3DGS, gsplat, LivePortrait
│   ├── editing-and-export/     # FFmpeg, yt-dlp, OpenCut, LosslessCut, rembg
│   ├── captions-and-subtitles/ # whisper.cpp word-level captions + FFmpeg burn-in
│   └── voice-and-audio/        # Fish Speech, Chatterbox, AudioCraft, Tone.js, Demucs
├── setup/install.sh            # Environment checker & profile installer
├── templates/                  # Starter projects (HyperFrames, Remotion, Three.js, Manim, Motion Canvas, Tone.js, CAD/trimesh)
├── pipelines/                  # Runnable mastering, captioning, cutout, and GLB inspection scripts
├── mcp/                        # Blender MCP config example
└── docs/TOOLS.md               # Complete 38-repo catalog with verified licenses & hardware notes
```

---

## The 38-Tool Stack

All 38 unique open-source repositories across motion graphics, 3D/CAD, AI video, splatting, editing, and audio. Full details, stacks, and caveats live in [docs/TOOLS.md](docs/TOOLS.md).

### Motion & Code Video (5)
1. [HyperFrames](https://github.com/heygen-com/hyperframes) — HTML-to-MP4 video engine built for AI agents *(Apache-2.0)*
2. [Remotion](https://github.com/remotion-dev/remotion) — Programmatic 60fps React videos *(Remotion License — free for individuals & ≤3-person orgs)*
3. [Manim](https://github.com/ManimCommunity/manim) — Animated math, diagrams, and explainers *(MIT)*
4. [Motion Canvas](https://github.com/motion-canvas/motion-canvas) — Procedural TypeScript animations with live preview *(MIT)*
5. [MoviePy](https://github.com/Zulko/moviepy) — Scriptable Python video editing & compositing *(MIT)*

### 3D Modeling, CAD & Shaders (10)
6. [Three.js](https://github.com/mrdoob/three.js) — WebGL/WebGPU 3D scenes & studio lighting *(MIT)*
7. [Blender MCP](https://github.com/ahujasid/mcp-for-blender) — Let AI agents model and render directly in Blender *(GPL-3.0 ≥ v2.4)*
8. [FreeCAD](https://github.com/FreeCAD/FreeCAD) — Parametric 3D CAD modeler *(LGPL-2.1)*
9. [OpenSCAD](https://github.com/openscad/openscad) — Script-based solid 3D CAD *(GPL-2.0 w/ CGAL exception)*
10. [CadQuery](https://github.com/CadQuery/cadquery) — Python parametric CAD scripting *(Apache-2.0)*
11. [Manifold](https://github.com/elalish/manifold) — Guaranteed-manifold 3D boolean geometry kernel *(Apache-2.0)*
12. [SuperSplat](https://github.com/playcanvas/supersplat) — Browser-based 3D Gaussian Splat editor *(MIT)*
13. [model-viewer](https://github.com/google/model-viewer) — Interactive web/AR 3D model component *(Apache-2.0)*
14. [gsplat](https://github.com/nerfstudio-project/gsplat) — CUDA-accelerated commercial-friendly Gaussian Splatting *(Apache-2.0)*
15. [LYGIA](https://github.com/patriciogonzalezvivo/lygia) — Multi-language shader library *(Prosperity 3.0.0 — non-commercial free, 30-day commercial trial)*

### AI Video, Image-to-3D & Gaussian Splatting (8)
16. [ComfyUI](https://github.com/Comfy-Org/ComfyUI) — Node-based local AI image/video/VFX pipelines *(GPL-3.0)*
17. [Wan2.2](https://github.com/Wan-Video/Wan2.2) — Open-source cinema AI video generation model *(Apache-2.0)*
18. [rembg](https://github.com/danielgatis/rembg) — One-line subject background removal *(MIT)*
19. [Gaussian Splatting](https://github.com/graphdeco-inria/gaussian-splatting) — Original 3DGS reference implementation *(Inria/MPII Non-Commercial Research License)*
20. [Hunyuan3D-2](https://github.com/Tencent-Hunyuan/Hunyuan3D-2) — High-resolution image/text-to-3D generation *(Tencent Community License — excludes EU/UK/South Korea)*
21. [TRELLIS](https://github.com/microsoft/TRELLIS) — Structured 3D asset generation *(MIT; check optional CUDA submodules)*
22. [Nerfstudio](https://github.com/nerfstudio-project/nerfstudio) — Modular NeRF & 3DGS training framework *(Apache-2.0)*
23. [TripoSR](https://github.com/VAST-AI-Research/TripoSR) — Fast single-image 3D reconstruction *(MIT)*

### Digital Humans, Meshes & 3D Pipelines (5)
24. [LivePortrait](https://github.com/KlingAIResearch/LivePortrait) — Portrait & digital human animation *(MIT)*
25. [Open3D](https://github.com/isl-org/Open3D) — 3D point cloud & mesh processing *(MIT)*
26. [MeshLab](https://github.com/cnr-isti-vclab/meshlab) — 3D mesh editing, cleaning & remeshing *(GPL-3.0)*
27. [InstantMesh](https://github.com/TencentARC/InstantMesh) — Sparse-view to 3D mesh reconstruction *(Apache-2.0)*
28. [trimesh](https://github.com/mikedh/trimesh) — Python triangular mesh I/O, validation & transforms *(MIT)*

### Editing, B-Roll & Captions (5)
29. [yt-dlp](https://github.com/yt-dlp/yt-dlp) — CLI media downloader *(Unlicense / Public Domain)*
30. [OpenCut](https://github.com/OpenCut-app/OpenCut) — Open-source video editor *(MIT — rewrite in progress; use `opencut-classic` today)*
31. [FFmpeg](https://github.com/FFmpeg/FFmpeg) — Universal video/audio processing & encoding *(LGPL-2.1+ / optional GPL-2+)*
32. [whisper.cpp](https://github.com/ggml-org/whisper.cpp) — Fast local C/C++ transcription & word timestamps *(MIT)*
33. [LosslessCut](https://github.com/mifi/lossless-cut) — Zero-loss FFmpeg trimming GUI *(GPL-2.0)*

### Voiceover, Music & Sound Design (5)
34. [Fish Speech](https://github.com/fishaudio/fish-speech) — Local TTS & voice cloning *(Fish Audio Community License — commercial revenue caps)*
35. [Chatterbox](https://github.com/resemble-ai/chatterbox) — Expressive TTS *(MIT — retired/unmaintained as of Aug 2026)*
36. [AudioCraft](https://github.com/facebookresearch/audiocraft) — Meta MusicGen & AudioGen *(MIT code / CC-BY-NC-4.0 non-commercial weights)*
37. [Tone.js](https://github.com/Tonejs/Tone.js) — Browser/code Web Audio synth & BPM scores *(MIT)*
38. [Demucs](https://github.com/facebookresearch/demucs) — Audio stem separation *(MIT — archived; use [adefossez/demucs](https://github.com/adefossez/demucs))*

---

## License & Commercial Use Warnings

This repository's own scripts, templates, skills, and docs are **MIT licensed**. Upstream tools are installed from their official sources — **never vendored here** — because several have important legal constraints:

- **Non-commercial / restricted weights or code:**
  - `graphdeco-inria/gaussian-splatting` — Research / non-commercial only. Use `nerfstudio-project/gsplat` (Apache-2.0) for commercial Gaussian Splatting.
  - `facebookresearch/audiocraft` — Code is MIT, but pretrained weights are **CC-BY-NC-4.0** (non-commercial only).
  - `patriciogonzalezvivo/lygia` — **Prosperity Public License 3.0.0** (free for non-commercial; 30-day commercial trial; Patron license required for ongoing commercial use).
  - `Tencent-Hunyuan/Hunyuan3D-2` — **Tencent Community License** explicitly **excludes EU, UK, and South Korea**.
  - `fishaudio/fish-speech` — **Fish Audio Community License** has commercial revenue caps and hosted-service restrictions.
  - `remotion-dev/remotion` — Free for individuals and companies with ≤3 employees; larger for-profit orgs need a Company License.
- **Copyleft (GPL / LGPL):** `ComfyUI` (GPL-3.0), `mcp-for-blender` (GPL-3.0 ≥ v2.4), `MeshLab` (GPL-3.0), `OpenSCAD` (GPL-2.0), `LosslessCut` (GPL-2.0), `FreeCAD` (LGPL-2.1), `FFmpeg` (LGPL-2.1+ / GPL-2+). Keep them as external tools invoked via CLI/MCP/API.

See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) for the full breakdown.

---

## Built By

Curated by **[@GMIDave](https://x.com/GMIDave)** — follow on X for AI workflows, motion studio setups, and open-source tools.
