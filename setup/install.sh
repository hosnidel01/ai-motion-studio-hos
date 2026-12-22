#!/usr/bin/env bash
set -euo pipefail

# AI Motion Studio — Modular Environment Checker & Installer
# Curated by @GMIDave (https://x.com/GMIDave)

BOLD="\033[1m"
GREEN="\033[32m"
YELLOW="\033[33m"
RED="\033[31m"
RESET="\033[0m"

ok()   { printf "  ${GREEN}✓${RESET} %s\n" "$1"; }
warn() { printf "  ${YELLOW}!${RESET} %s\n" "$1"; }
err()  { printf "  ${RED}✗${RESET} %s\n" "$1"; }
hdr()  { printf "\n${BOLD}%s${RESET}\n" "$1"; }

usage() {
  cat <<'EOF'
AI Motion Studio — Modular Installer (@GMIDave)

Usage:
  ./setup/install.sh --check          Inspect installed runtimes & tools
  ./setup/install.sh <profile>        Install a specific profile

Profiles:
  core       HyperFrames skills, FFmpeg & Node/Python checks (start here!)
  motion     ManimCE, MoviePy, Remotion & Motion Canvas quickstart info
  3d         mcp-for-blender, trimesh, open3d (Python CPU tools)
  ai-3d      nerfstudio & gsplat + clone notes for TRELLIS / TripoSR / InstantMesh (CUDA GPU)
  ai-video   rembg + clone notes for ComfyUI & Wan2.2 (CUDA GPU)
  editing    yt-dlp + build/install notes for whisper.cpp, LosslessCut, OpenCut
  audio      demucs (maintained fork adefossez/demucs) + TTS/music license notes
  all        Install CPU profiles (core, motion, 3d, editing) and print GPU/GUI steps
EOF
}

check_bin() {
  local name="$1"
  local hint="$2"
  if command -v "$name" >/dev/null 2>&1; then
    ok "$name -> $(command -v "$name")"
  else
    warn "$name missing ($hint)"
  fi
}

check_py_pkg() {
  local mod="$1"
  if python3 -c "import $mod" >/dev/null 2>&1; then
    ok "python:$mod installed"
  else
    warn "python:$mod not installed"
  fi
}

run_check() {
  hdr "Core Runtimes"
  check_bin git "install git"
  check_bin node "install Node.js 22.19+ for HyperFrames & Remotion"
  check_bin npm "bundled with Node.js"
  check_bin npx "bundled with Node.js"
  check_bin python3 "install Python 3.10+"
  check_bin uv "curl -LsSf https://astral.sh/uv/install.sh | sh"
  check_bin ffmpeg "apt install ffmpeg / brew install ffmpeg"
  check_bin ffprobe "bundled with ffmpeg"

  hdr "Optional Studio Tools"
  check_bin blender "https://www.blender.org/download/ (needed for Blender MCP)"
  check_bin yt-dlp "pip install yt-dlp"
  check_bin whisper-cli "build from https://github.com/ggml-org/whisper.cpp"
  check_bin nvidia-smi "NVIDIA GPU optional — needed for Wan2.2, ComfyUI, TRELLIS, gsplat"

  hdr "Python Packages (Optional)"
  if command -v python3 >/dev/null 2>&1; then
    check_py_pkg moviepy
    check_py_pkg manim
    check_py_pkg trimesh
    check_py_pkg rembg
    check_py_pkg open3d
  fi

  printf "\nDone. Run './setup/install.sh core' to set up the recommended starting stack.\n"
}

pip_install() {
  if command -v uv >/dev/null 2>&1; then
    uv pip install --system "$@" 2>/dev/null || uv pip install "$@"
  elif command -v pip3 >/dev/null 2>&1; then
    pip3 install --user "$@"
  else
    err "Neither uv nor pip3 found. Install uv or pip3 first."
    return 1
  fi
}

install_core() {
  hdr "Installing Profile: core (HyperFrames + Remotion + FFmpeg)"
  check_bin node "required (Node 22.19+)"
  check_bin ffmpeg "required (apt/brew install ffmpeg)"
  if command -v npx >/dev/null 2>&1; then
    echo "Installing HyperFrames core agent skills..."
    npx --yes hyperframes skills update || warn "HyperFrames skills update skipped (run 'npx hyperframes skills update' manually)"
    ok "Remotion projects can be scaffolded anytime with: npx create-video@latest"
  else
    err "npx not found — install Node.js 22.19+ first."
  fi
}

install_motion() {
  hdr "Installing Profile: motion (ManimCE + MoviePy)"
  pip_install moviepy manim
  ok "Motion Canvas projects can be created with: npm init @motion-canvas@latest"
}

install_3d() {
  hdr "Installing Profile: 3d (Blender MCP + trimesh + Open3D)"
  pip_install mcp-for-blender trimesh open3d
  warn "For parametric CAD (CadQuery), use a dedicated conda/venv: pip install cadquery"
  warn "Blender MCP also requires Blender 3.0+ and the addon from https://github.com/ahujasid/mcp-for-blender"
}

install_ai_3d() {
  hdr "Installing Profile: ai-3d (GPU / CUDA)"
  if ! command -v nvidia-smi >/dev/null 2>&1; then
    warn "No NVIDIA GPU detected (nvidia-smi missing). Skipping heavy CUDA installs."
    echo "  On a CUDA machine, run:"
    echo "    pip install nerfstudio gsplat"
    echo "    git clone https://github.com/microsoft/TRELLIS.git"
    echo "    git clone https://github.com/VAST-AI-Research/TripoSR.git"
    echo "    git clone https://github.com/TencentARC/InstantMesh.git"
    return 0
  fi
  pip_install nerfstudio gsplat
  ok "Commercial-safe 3DGS (nerfstudio + gsplat) installed."
}

install_ai_video() {
  hdr "Installing Profile: ai-video (rembg + ComfyUI/Wan2.2)"
  pip_install "rembg[cli]" pillow
  warn "ComfyUI (GPL-3.0) & Wan2.2 (Apache-2.0, 12-24GB+ VRAM) should be cloned into a separate tools directory outside git:"
  echo "    git clone https://github.com/Comfy-Org/ComfyUI.git"
  echo "    git clone https://github.com/Wan-Video/Wan2.2.git"
}

install_editing() {
  hdr "Installing Profile: editing (yt-dlp + whisper.cpp notes)"
  pip_install yt-dlp
  warn "whisper.cpp (MIT): git clone https://github.com/ggml-org/whisper.cpp && cmake -B build && cmake --build build"
  warn "LosslessCut (GPL-2.0): download release from https://github.com/mifi/lossless-cut/releases"
  warn "OpenCut (MIT): use https://github.com/opencut-app/opencut-classic while v2 rewrite is in progress"
}

install_audio() {
  hdr "Installing Profile: audio (Demucs fork + license notes)"
  pip_install "git+https://github.com/adefossez/demucs.git"
  warn "Tone.js (MIT): included in templates/tonejs/index.html or 'npm install tone'"
  warn "Fish Speech: check Fish Audio Community License revenue caps before commercial use."
  warn "AudioCraft: pretrained weights are CC-BY-NC-4.0 (non-commercial only)."
  warn "Chatterbox: retired/unmaintained as of Aug 2026."
}

case "${1:---help}" in
  --check|-c) run_check ;;
  core)       install_core ;;
  motion)     install_motion ;;
  3d)         install_3d ;;
  ai-3d)      install_ai_3d ;;
  ai-video)   install_ai_video ;;
  editing)    install_editing ;;
  audio)      install_audio ;;
  all)
    install_core
    install_motion
    install_3d
    install_editing
    install_ai_video
    install_ai_3d
    install_audio
    ;;
  --help|-h|help) usage ;;
  *)
    err "Unknown profile: $1"
    usage
    exit 1
    ;;
esac
