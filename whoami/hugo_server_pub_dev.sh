#!/usr/bin/env bash
set -euo pipefail

PORT="${1:-1313}"
: "${CODESPACE_NAME:?Run this script inside a GitHub Codespace}"
: "${GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN:?Codespaces port-forwarding domain is unavailable}"

hugo server -D --bind 0.0.0.0 --port "$PORT" \
  --baseURL "https://${CODESPACE_NAME}-${PORT}.${GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN}/" \
  --appendPort=false \
  --renderToMemory