---
name: editing-and-export
description: Download reference clips, cut/trim losslessly, color-grade, composite, and master social-ready 60fps MP4s using FFmpeg, yt-dlp, LosslessCut, and OpenCut.
---

# Editing & Export Skill

## Tool Selection
- **FFmpeg** (default): All scripted cuts, scaling, cropping, color grading, audio mixing, loudness normalization, and H.264/HEVC encoding.
- **yt-dlp**: Grab reference footage or royalty-free B-roll from the terminal.
- **LosslessCut**: Instant desktop rough-cuts without re-encoding.
- **OpenCut**: Open-source timeline editor (note: main repo is mid-rewrite; use `opencut-app/opencut-classic` today).

## Mastering Standard (X / YouTube / Reels)
Always master final deliverables with `pipelines/render-and-master.sh`:
```bash
# Standard 16:9 60fps master with -14 LUFS loudness normalization
./pipelines/render-and-master.sh renders/raw.mp4 renders/final.mp4

# Vertical 9:16 social master (1080x1920)
./pipelines/render-and-master.sh renders/raw.mp4 renders/final-9x16.mp4 9:16
```

Always verify the output stream codec (`h264`, `yuv420p`, `aac`), resolution, and duration with `ffprobe`.
