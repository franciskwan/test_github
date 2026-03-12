#!/bin/bash
set -euo pipefail

# Only run in remote (web/mobile) Claude Code sessions
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

# Skip if gws is already installed
if command -v gws &>/dev/null; then
  echo "gws already installed: $(gws --version 2>/dev/null || echo 'ok')"
  exit 0
fi

echo "Installing Google Workspace CLI (gws)..."
npm install -g @googleworkspace/cli
echo "gws installed: $(gws --version 2>/dev/null || echo 'ok')"
