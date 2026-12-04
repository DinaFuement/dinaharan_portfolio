#!/usr/bin/env bash
# Builds the Flutter web release into build/web (Vercel's outputDirectory).
set -euo pipefail

export PATH="${HOME}/flutter/bin:${PATH}"
flutter build web --release
echo ">> Build complete: build/web"
