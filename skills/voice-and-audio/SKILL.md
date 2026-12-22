---
name: voice-and-audio
description: Produce studio voiceovers, programmatic synth scores, BPM-synced transitions, and clean vocal/music stem splits using Tone.js, Fish Speech, Demucs, Chatterbox, and AudioCraft.
---

# Voice & Audio Skill

## Tool Selection & License Guardrails
- **Tone.js** (MIT — **commercial-safe default**): Programmatic Web Audio synth scores, risers, whooshes, and BPM-synced transitions (`templates/tonejs/index.html`).
- **Demucs** (MIT): Split music and vocals into stems. Use the maintained fork **adefossez/demucs** (original `facebookresearch/demucs` is archived).
- **Fish Speech** (Fish Audio Community License): Studio local TTS & voice cloning. Check revenue cap & hosted-service restrictions before commercial use.
- **Chatterbox** (MIT): **Retired/unmaintained as of Aug 2026** — archived reference only.
- **AudioCraft / MusicGen** (MIT code / **CC-BY-NC-4.0 weights**): **Non-commercial only** for pretrained weights — do not use for paid client or commercial promo videos.

## Mixing Standard
- Target **-14 LUFS** integrated loudness and **-1.5 dBTP** true peak for X, YouTube, and Instagram.
- Duck background music by **-12 to -18 dB** under voiceover so speech stays crisp on phone speakers.
