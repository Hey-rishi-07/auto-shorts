#!/usr/bin/env bash
set -euo pipefail

# Strip non-interactive early-return guard from ~/.bashrc so PATH exports load in non-interactive shells
if [ -f "$HOME/.bashrc" ]; then
  sed -i '/case \$- in/,/esac/d' "$HOME/.bashrc" 2>/dev/null || true
fi

# Verify Node.js 22+ is available
if ! command -v node >/dev/null 2>&1; then
  echo "ERROR: node is not installed (Node.js 22+ required)." >&2
  exit 1
fi
NODE_MAJOR="$(node -p 'process.versions.node.split(".")[0]')"
if [ "$NODE_MAJOR" -lt 22 ]; then
  echo "ERROR: Node.js 22+ required, found $(node -v)." >&2
  exit 1
fi

# Verify Python 3 and pip are available
if ! command -v python3 >/dev/null 2>&1; then
  echo "ERROR: python3 is not installed." >&2
  exit 1
fi

# Install FFmpeg and Hindi (Devanagari) fonts if missing
APT_PACKAGES=()
for pkg in ffmpeg fonts-noto-core fonts-lohit-deva fontconfig; do
  if ! dpkg -s "$pkg" >/dev/null 2>&1; then
    APT_PACKAGES+=("$pkg")
  fi
done

if [ "${#APT_PACKAGES[@]}" -gt 0 ]; then
  sudo apt-get update -qq
  DEBIAN_FRONTEND=noninteractive sudo apt-get install -y --no-install-recommends "${APT_PACKAGES[@]}"
  sudo fc-cache -f
fi

# Ensure edge-tts is installed
if ! command -v edge-tts >/dev/null 2>&1 || ! python3 -c "import edge_tts" >/dev/null 2>&1; then
  python3 -m pip install --no-input --upgrade edge-tts
fi

# Ensure HyperFrames CLI is installed globally
if ! command -v hyperframes >/dev/null 2>&1; then
  npm install -g hyperframes
fi

# Ensure Chrome headless shell for HyperFrames rendering is cached and ready
hyperframes browser ensure

# Sanity-check installed versions
echo "Node.js: $(node -v)"
echo "Python:  $(python3 --version)"
echo "FFmpeg:  $(ffmpeg -version | head -n 1)"
echo "Chrome:  $(command -v google-chrome || command -v chromium || echo 'managed by hyperframes')"
echo "edge-tts: $(edge-tts --version 2>&1 || python3 -m edge_tts --version 2>&1)"
echo "HyperFrames: $(hyperframes --version)"
echo "Hindi fonts: $(fc-list :lang=hi | wc -l) font entries available"
