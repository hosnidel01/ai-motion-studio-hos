# Tool Catalog (38 Open-Source Repositories)

Complete reference for every repository orchestrated by **AI Motion Studio** (curated by [@GMIDave](https://x.com/GMIDave)). All licenses and maintenance statuses were verified directly from upstream GitHub repositories in December 2026.

## 1. Motion & Code Video (5)

| # | Tool | Repository | Stack / Hardware | Verified License | Notes |
| --- | --- | --- | --- | --- | --- |
| 1 | **HyperFrames** | https://github.com/heygen-com/hyperframes | Node 22+, TypeScript, FFmpeg (CPU) | Apache-2.0 | **Core pick.** Ships agent skills & HTML-to-MP4 deterministic renderer. |
| 2 | **Remotion** | https://github.com/remotion-dev/remotion | Node, React, TypeScript (CPU) | Remotion License | **Core pick.** Free for individuals & companies with <=3 employees; Company License required above that. |
| 3 | **Manim (CE)** | https://github.com/ManimCommunity/manim | Python, Cairo/OpenGL, FFmpeg (CPU) | MIT | Community-maintained fork of 3b1b's math/diagram animation engine. |
| 4 | **Motion Canvas** | https://github.com/motion-canvas/motion-canvas | TypeScript, Vite (CPU) | MIT | Generator-based vector motion with live browser timeline editor. |
| 5 | **MoviePy** | https://github.com/Zulko/moviepy | Python, FFmpeg (CPU) | MIT | v2.0 has breaking API changes vs v1.x; great for quick scripted cuts. |

## 2. 3D Modeling, CAD & WebGL Shaders (10)

| # | Tool | Repository | Stack / Hardware | Verified License | Notes |
| --- | --- | --- | --- | --- | --- |
| 6 | **Three.js** | https://github.com/mrdoob/three.js | JavaScript / WebGL / WebGPU (CPU/GPU) | MIT | **Core 3D pick.** Industry-standard browser 3D engine. |
| 7 | **Blender MCP** | https://github.com/ahujasid/mcp-for-blender | Python + Blender 3.0+ (CPU/GPU) | GPL-3.0 (>= v2.4.0; MIT <= v2.3.4) | **Core 3D pick.** Formerly `blender-mcp`; invoke via `uvx mcp-for-blender`. |
| 8 | **FreeCAD** | https://github.com/FreeCAD/FreeCAD | C++ / Python desktop CAD (CPU) | LGPL-2.1 | Full parametric CAD application; scriptable via Python. |
| 9 | **OpenSCAD** | https://github.com/openscad/openscad | C++ desktop/CLI CAD (CPU) | GPL-2.0 (CGAL exception) | Script-driven CSG solid modeling; great for mechanical parts. |
| 10 | **CadQuery** | https://github.com/CadQuery/cadquery | Python / OCCT (CPU) | Apache-2.0 | Code-first parametric CAD in Python; exports STEP, STL, GLTF. |
| 11 | **Manifold** | https://github.com/elalish/manifold | C++ / Python / JS-WASM (CPU) | Apache-2.0 | Fast, guaranteed-manifold 3D boolean geometry kernel. |
| 12 | **SuperSplat** | https://github.com/playcanvas/supersplat | TypeScript / WebGL (Browser) | MIT | Browser-based 3D Gaussian Splat viewer and editor. |
| 13 | **model-viewer** | https://github.com/google/model-viewer | Web Component / JS (Browser) | Apache-2.0 | Drop-in `<model-viewer>` tag for interactive GLB/USDZ + AR. |
| 14 | **gsplat** | https://github.com/nerfstudio-project/gsplat | Python / CUDA (NVIDIA GPU) | Apache-2.0 | **Commercial-safe 3DGS.** Drop-in fast CUDA rasterizer for Gaussian Splatting. |
| 15 | **LYGIA** | https://github.com/patriciogonzalezvivo/lygia | GLSL / HLSL / WGSL / MSL | Prosperity Public License 3.0.0 | **Commercial warning:** Free for non-commercial; 30-day commercial trial; requires Patron/sponsor license for ongoing commercial use. |

## 3. AI Video, Image-to-3D & Gaussian Splatting (8)

| # | Tool | Repository | Stack / Hardware | Verified License | Notes |
| --- | --- | --- | --- | --- | --- |
| 16 | **ComfyUI** | https://github.com/Comfy-Org/ComfyUI | Python / PyTorch (NVIDIA GPU) | GPL-3.0 | Node-based local diffusion/video/VFX engine with HTTP API. |
| 17 | **Wan2.2** | https://github.com/Wan-Video/Wan2.2 | Python / PyTorch (NVIDIA GPU, 12–24GB+ VRAM) | Apache-2.0 | Open MoE cinema AI video model; large checkpoint downloads. |
| 18 | **rembg** | https://github.com/danielgatis/rembg | Python / ONNX Runtime (CPU or GPU) | MIT | One-line background removal CLI, library, and HTTP server. |
| 19 | **Gaussian Splatting** | https://github.com/graphdeco-inria/gaussian-splatting | Python / CUDA (NVIDIA GPU) | Inria / MPII Non-Commercial License | **Non-commercial only** (research/evaluation). Use **gsplat** for commercial projects. |
| 20 | **Hunyuan3D-2** | https://github.com/Tencent-Hunyuan/Hunyuan3D-2 | Python / PyTorch (NVIDIA GPU) | Tencent Hunyuan 3D 2.0 Community License | **Territory restriction:** Explicitly excludes **EU, UK, and South Korea**. |
| 21 | **TRELLIS** | https://github.com/microsoft/TRELLIS | Python / PyTorch / CUDA (NVIDIA GPU) | MIT (main code & weights) | **Core AI-3D pick.** Note: optional submodule `diffoctreerast` derives from Inria's non-commercial rasterizer — verify before commercial use. |
| 22 | **Nerfstudio** | https://github.com/nerfstudio-project/nerfstudio | Python / PyTorch / CUDA (NVIDIA GPU) | Apache-2.0 | Modular NeRF & 3DGS training/export pipeline (uses `gsplat`). |
| 23 | **TripoSR** | https://github.com/VAST-AI-Research/TripoSR | Python / PyTorch (GPU recommended) | MIT | Fast single-image-to-3D mesh reconstruction. |

## 4. Digital Humans, Meshes & 3D Pipelines (5)

| # | Tool | Repository | Stack / Hardware | Verified License | Notes |
| --- | --- | --- | --- | --- | --- |
| 24 | **LivePortrait** | https://github.com/KlingAIResearch/LivePortrait | Python / PyTorch (GPU recommended) | MIT | Portrait & digital human expression/head animation. |
| 25 | **Open3D** | https://github.com/isl-org/Open3D | C++ / Python (CPU/GPU) | MIT | Point clouds, surface reconstruction, registration, visualization. |
| 26 | **MeshLab** | https://github.com/cnr-isti-vclab/meshlab | C++ desktop app / PyMeshLab (CPU) | GPL-3.0 | Mesh cleaning, decimation, remeshing, texture baking. |
| 27 | **InstantMesh** | https://github.com/TencentARC/InstantMesh | Python / PyTorch (NVIDIA GPU) | Apache-2.0 | Sparse-view multi-image to 3D mesh reconstruction. |
| 28 | **trimesh** | https://github.com/mikedh/trimesh | Python (CPU) | MIT | Lightweight mesh I/O, bounding boxes, watertight checks, GLB/STL export. |

## 5. Editing, B-Roll & Captions (5)

| # | Tool | Repository | Stack / Hardware | Verified License | Notes |
| --- | --- | --- | --- | --- | --- |
| 29 | **yt-dlp** | https://github.com/yt-dlp/yt-dlp | Python CLI (CPU) | Unlicense (Public Domain) | Fast CLI media downloader for reference/B-roll clips. |
| 30 | **OpenCut** | https://github.com/OpenCut-app/OpenCut | Rust + TypeScript (Desktop/Web) | MIT | **Status:** Rewrite in progress (Rust core + MCP coming); use [opencut-classic](https://github.com/opencut-app/opencut-classic) for a working editor today. |
| 31 | **FFmpeg** | https://github.com/FFmpeg/FFmpeg | C CLI / libs (CPU, optional HW accel) | LGPL-2.1+ (GPL-2+ if built with `--enable-gpl`) | **Core pick.** Universal cut, grade, loudness mix, and 60fps H.264/HEVC export. |
| 32 | **whisper.cpp** | https://github.com/ggml-org/whisper.cpp | C/C++ (CPU, Apple Silicon, CUDA) | MIT | Fast local transcription with word-level SRT/VTT/JSON timestamps. |
| 33 | **LosslessCut** | https://github.com/mifi/lossless-cut | Electron / TypeScript (Desktop GUI) | GPL-2.0 | Instant zero-reencode trimming GUI over FFmpeg. |

## 6. Voiceover, Music & Sound Design (5)

| # | Tool | Repository | Stack / Hardware | Verified License | Notes |
| --- | --- | --- | --- | --- | --- |
| 34 | **Fish Speech** | https://github.com/fishaudio/fish-speech | Python / PyTorch (GPU recommended) | Fish Audio Community License v1.0 | **Commercial warning:** Revenue threshold applies; hosted services require a separate written license; S2-Pro weights under Research License. |
| 35 | **Chatterbox** | https://github.com/resemble-ai/chatterbox | Python / PyTorch (GPU recommended) | MIT | **Retired (Aug 2026):** Archived research repo, no longer maintained. |
| 36 | **AudioCraft** | https://github.com/facebookresearch/audiocraft | Python 3.9 / PyTorch 2.1 (GPU) | MIT (code) / **CC-BY-NC-4.0 (weights)** | **Non-commercial weights:** MusicGen & AudioGen pretrained models cannot be used commercially. |
| 37 | **Tone.js** | https://github.com/Tonejs/Tone.js | TypeScript / Web Audio (Browser) | MIT | Programmatic synths, BPM-synced scores, and UI/transition stingers. |
| 38 | **Demucs** | https://github.com/facebookresearch/demucs | Python / PyTorch (CPU/GPU) | MIT | **Archived:** Original Meta repo is read-only; install maintained fork [adefossez/demucs](https://github.com/adefossez/demucs). |
