#!/usr/bin/env bash
set -euo pipefail

# AI Motion Studio — Local Auto-Captions Pipeline (whisper.cpp + FFmpeg)
# Usage: WHISPER_BIN=whisper-cli WHISPER_MODEL=models/ggml-base.en.bin ./pipelines/auto-captions.sh <input.mp4> <output.mp4>

if [ "$#" -lt 2 ]; then
  echo "Usage: $0 <input.mp4> <output.mp4>" >&2
  exit 1
fi

INPUT="$1"
OUTPUT="$2"
WHISPER_BIN="${WHISPER_BIN:-whisper-cli}"
WHISPER_MODEL="${WHISPER_MODEL:-models/ggml-base.en.bin}"

if ! command -v ffmpeg >/dev/null 2>&1; then
  echo "Error: ffmpeg not found." >&2
  exit 1
fi
if ! command -v "$WHISPER_BIN" >/dev/null 2>&1; then
  echo "Error: $WHISPER_BIN not found. Build whisper.cpp from https://github.com/ggml-org/whisper.cpp" >&2
  exit 1
fi
if [ ! -f "$WHISPER_MODEL" ]; then
  echo "Error: Whisper model not found at $WHISPER_MODEL" >&2
  exit 1
fi

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

WAV="$TMP_DIR/audio.wav"
SRT_BASE="$TMP_DIR/captions"

ffmpeg -y -i "$INPUT" -vn -acodec pcm_s16le -ar 16000 -ac 1 "$WAV"
"$WHISPER_BIN" -m "$WHISPER_MODEL" -f "$WAV" -osrt -of "$SRT_BASE"

SRT_FILE="${SRT_BASE}.srt"
mkdir -p "$(dirname "$OUTPUT")"

ffmpeg -y -i "$INPUT"   -vf "subtitles='${SRT_FILE}':force_style='FontName=Arial,FontSize=20,PrimaryColour=&H00FFFFFF,OutlineColour=&H00000000,BorderStyle=1,Outline=2,Shadow=1,MarginV=48'"   -c:v libx264 -preset medium -crf 18 -pix_fmt yuv420p   -c:a copy -movflags +faststart   "$OUTPUT"

echo "Captioned video -> $OUTPUT"
