---
name: ai-video-and-splatting
description: Run local AI video generation, image-to-3D reconstruction, 3D Gaussian Splatting, portrait animation, and subject cutouts using ComfyUI, Wan2.2, TRELLIS, gsplat, Nerfstudio, TripoSR, InstantMesh, LivePortrait, and rembg.
---

# AI Video, Image-to-3D & Gaussian Splatting Skill

## Tool Selection
- **Subject cutouts (CPU/GPU):** **rembg** + `pipelines/cutout-and-composite.py` for clean foreground/background layering in motion graphics.
- **Image/Text-to-3D (GPU):**
  - **TRELLIS** (MIT — check optional CUDA submodules) — highest-quality structured 3D assets.
  - **TripoSR** (MIT) — fast single-image 3D mesh reconstruction.
  - **InstantMesh** (Apache-2.0) — sparse-view multi-image to 3D mesh.
  - **Hunyuan3D-2** — high-res 3D, but **excluded in EU, UK, and South Korea**.
- **3D Gaussian Splatting (GPU):**
  - **gsplat** + **Nerfstudio** (Apache-2.0) + **SuperSplat** (MIT) — **commercial-safe default**.
  - Avoid `graphdeco-inria/gaussian-splatting` for commercial work (Inria/MPII non-commercial research license).
- **Local AI Video & VFX (GPU):**
  - **ComfyUI** (GPL-3.0) for reproducible node graphs via HTTP API.
  - **Wan2.2** (Apache-2.0) for cinema AI video (12–24GB+ VRAM).
  - **LivePortrait** (MIT) for talking-head / portrait animation.

## Best Practices
- Never ship raw AI diffusion clips alone: composite them with crisp motion typography, cutouts (`rembg`), and clean sound design.
- Keep all model checkpoints outside git (`media/models/` or `~/.cache/huggingface/`).
