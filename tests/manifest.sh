#!/bin/sh
# Writes kit/.agentkit/MANIFEST.sha256: the SHA-256 of every kit file with CR bytes removed,
# so the hash is the same for LF and CRLF checkouts. Doctor's kit-integrity check reads it.
# Run after any change under kit/.agentkit/. tests/test_kit.sh fails while it's stale.
# Usage: sh tests/manifest.sh            regenerate
#        sh tests/manifest.sh --check    exit 1 if stale
set -eu
K=$(cd "$(dirname "$0")/../kit/.agentkit" && pwd)
sha() { if command -v sha256sum >/dev/null 2>&1; then sha256sum; else shasum -a 256; fi | cut -d' ' -f1; }
gen() {
  (cd "$K" && find . -type f ! -name MANIFEST.sha256 | sed 's|^\./||' | LC_ALL=C sort | while IFS= read -r rel; do
    printf '%s  %s\n' "$(tr -d '\r' < "$rel" | sha)" "$rel"
  done)
}
if [ "${1:-}" = "--check" ]; then gen | cmp -s - "$K/MANIFEST.sha256"; else gen > "$K/MANIFEST.sha256"; fi
