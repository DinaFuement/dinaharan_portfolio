#!/usr/bin/env bash
# Installs the Flutter SDK on Vercel's build machine (Vercel has no Flutter preinstalled).
set -euo pipefail

FLUTTER_DIR="${HOME}/flutter"

# Flutter needs unzip + xz to unpack the Dart SDK; Vercel's image uses dnf.
if ! command -v unzip >/dev/null 2>&1; then
  dnf install -y unzip xz >/dev/null 2>&1 || yum install -y unzip xz >/dev/null 2>&1 || true
fi

if [ ! -x "${FLUTTER_DIR}/bin/flutter" ]; then
  echo ">> Cloning Flutter (stable)…"
  git clone --depth 1 -b stable https://github.com/flutter/flutter.git "${FLUTTER_DIR}"
fi

export PATH="${FLUTTER_DIR}/bin:${PATH}"
flutter config --no-analytics >/dev/null
flutter --version
flutter precache --web
flutter pub get

# Dependencies of the /api serverless functions (custom installCommand skips npm install).
npm install --omit=dev --no-audit --no-fund
