# AGENTS.md — AI Motion Studio Routing Guide

You are working inside **AI Motion Studio** (curated by [@GMIDave](https://x.com/GMIDave)), a unified orchestration repo for studio-grade motion graphics, 3D/CAD/splatting, AI video, editing, captions, and audio.

## Golden Rules

1. **Start small.** Default to the **Core 3 Motion Tools** (`HyperFrames`, `Remotion`, `FFmpeg`) and **Core 3D Tools** (`Blender MCP`, `Three.js`, `TRELLIS`). Only install heavier tools when the user's brief genuinely needs them.
2. **Never vendor upstream repos into this git repo.** Install tools via `./setup/install.sh <profile>`, npm, pip/uv, or system package managers.
3. **Check licenses before commercial delivery.** Flag non-commercial/restricted tools (`gaussian-splatting`, `AudioCraft` weights, `LYGIA`, `Hunyuan3D-2` EU/UK/KR exclusion, `Fish Speech` revenue cap, `Remotion` company tier). Prefer commercial-safe defaults (`HyperFrames`, `Three.js`, `gsplat`, `TRELLIS`, `Tone.js`, `whisper.cpp`, `FFmpeg`).
4. **Keep media out of git.** Put renders, model weights, and scratch assets in `renders/` or `media/` (both gitignored).

## Task-to-Tool Routing

| What the user wants | Primary tool(s) | Skill to read |
| --- | --- | --- |
| Motion graphics, launch film, title cards, product demo, UI animation | **HyperFrames** (HTML/CSS/JS -> MP4) or **Remotion** (React -> MP4) | `skills/motion-graphics/SKILL.md` |
| Math diagrams, charts, technical explainers | **Manim** or **Motion Canvas** | `skills/motion-graphics/SKILL.md` |
| Browser 3D hero shot, product turntable, WebGL lighting | **Three.js** + **model-viewer** | `skills/3d-and-cad/SKILL.md` |
| Photorealistic 3D scene, camera flythrough, product render | **Blender MCP** (`mcp/mcp-config.example.json`) | `skills/3d-and-cad/SKILL.md` |
| Parametric hardware / CAD / printable / manifold geometry | **CadQuery**, **Manifold**, **trimesh** | `skills/3d-and-cad/SKILL.md` |
| Image/text to 3D asset | **TRELLIS** (MIT) or **TripoSR** (MIT) or **InstantMesh** (Apache-2.0) | `skills/ai-video-and-splatting/SKILL.md` |
| 3D Gaussian Splatting (commercial-safe) | **gsplat** + **Nerfstudio** + **SuperSplat** | `skills/ai-video-and-splatting/SKILL.md` |
| Local AI video / diffusion VFX / subject cutout | **ComfyUI**, **Wan2.2**, **rembg** | `skills/ai-video-and-splatting/SKILL.md` |
| Cut, master, loudness-normalize, aspect-ratio crop, B-roll | **FFmpeg**, `pipelines/render-and-master.sh`, **yt-dlp** | `skills/editing-and-export/SKILL.md` |
| Word-level auto-captions & burned-in subtitles | **whisper.cpp** + `pipelines/auto-captions.sh` | `skills/captions-and-subtitles/SKILL.md` |
| Voiceover, synth score, BPM stingers, stem splitting | **Tone.js**, **Fish Speech**, **Demucs** (`adefossez/demucs`) | `skills/voice-and-audio/SKILL.md` |

## Standard Delivery Checklist

1. Run `./setup/install.sh --check` to verify local binaries.
2. Build in `templates/` or a project subfolder; render to `renders/`.
3. Master every final video through `pipelines/render-and-master.sh` (60fps, `yuv420p`, `-movflags +faststart`, `-14 LUFS` loudness normalization) so it plays cleanly on X, YouTube, and mobile.
4. Verify output with `ffprobe` before reporting completion.
