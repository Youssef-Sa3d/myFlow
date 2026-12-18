#!/usr/bin/env bash
# Rebuild dist/myflow.zip from skill/myflow and print the app's SHA-256.
# After changing assets/myflow.html, put the new hash into skill/myflow/SKILL.md (step 1).
set -euo pipefail
cd "$(dirname "$0")/.."
hash=$(sha256sum skill/myflow/assets/myflow.html | cut -c1-64)
grep -q "$hash" skill/myflow/SKILL.md || { echo "SKILL.md does not contain the current hash $hash" >&2; exit 1; }
rm -f dist/myflow.zip
(cd skill && zip -r -X ../dist/myflow.zip myflow >/dev/null)
echo "dist/myflow.zip built. App SHA-256: $hash"
