---
name: captions-and-subtitles
description: Generate accurate local word-level transcripts and burn clean studio subtitles into videos using whisper.cpp and FFmpeg.
---

# Captions & Subtitles Skill

## Tool Selection
- **whisper.cpp** (MIT): Fast, local C/C++ speech-to-text with SRT/VTT/JSON timestamps (CPU, Apple Silicon Metal, or CUDA).
- **FFmpeg**: Burn styled ASS/SRT subtitles directly into the mastered MP4.

## Workflow
```bash
# Requires whisper-cli (from whisper.cpp) and a ggml model (e.g. ggml-base.en.bin)
WHISPER_BIN=whisper-cli WHISPER_MODEL=models/ggml-base.en.bin \
  ./pipelines/auto-captions.sh renders/input.mp4 renders/captioned.mp4
```

## Caption Style Guidelines
- Keep lines short (3–5 words per beat for vertical video; <= 42 chars per line for 16:9).
- Use high-contrast white text with a clean dark outline/shadow positioned above platform UI bars (~12–15% from bottom).
