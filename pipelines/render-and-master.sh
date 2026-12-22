#!/usr/bin/env bash
set -euo pipefail

# AI Motion Studio — FFmpeg Social Mastering Pipeline (@GMIDave)
# Usage: ./pipelines/render-and-master.sh <input.mp4> <output.mp4> [16:9|9:16|keep]

if [ "$#" -lt 2 ]; then
  echo "Usage: $0 <input.mp4> <output.mp4> [16:9|9:16|keep]" >&2
  exit 1
fi

INPUT="$1"
OUTPUT="$2"
ASPECT="${3:-keep}"

if ! command -v ffmpeg >/dev/null 2>&1; then
  echo "Error: ffmpeg not found on PATH." >&2
  exit 1
fi

mkdir -p "$(dirname "$OUTPUT")"

VF="fps=60,format=yuv420p"
case "$ASPECT" in
  16:9) VF="scale=1920:1080:force_original_aspect_ratio=increase,crop=1920:1080,fps=60,format=yuv420p" ;;
  9:16) VF="scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,fps=60,format=yuv420p" ;;
  keep) ;;
  *) echo "Unknown aspect mode: $ASPECT (use 16:9, 9:16, or keep)" >&2; exit 1 ;;
esac

HAS_AUDIO="$(ffprobe -v error -select_streams a -show_entries stream=index -of csv=p=0 "$INPUT" || true)"

if [ -n "$HAS_AUDIO" ]; then
  ffmpeg -y -i "$INPUT"     -vf "$VF"     -af "loudnorm=I=-14:TP=-1.5:LRA=11"     -c:v libx264 -preset medium -crf 18 -pix_fmt yuv420p     -c:a aac -b:a 192k -ar 48000     -movflags +faststart     "$OUTPUT"
else
  ffmpeg -y -i "$INPUT"     -vf "$VF"     -c:v libx264 -preset medium -crf 18 -pix_fmt yuv420p     -an -movflags +faststart     "$OUTPUT"
fi

echo "Mastered -> $OUTPUT"
