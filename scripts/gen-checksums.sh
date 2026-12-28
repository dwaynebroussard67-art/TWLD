#!/usr/bin/env bash
# Regenerate manifest-checksums.sha256 for all SOURCE-LOCKED files.
# Run after intentionally updating a locked source (rare) and re-commit the result.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
out=()
while IFS= read -r f; do
  f="${f%$'\r'}"
  [[ -z "$f" || "$f" == \#* ]] && continue
  if [[ -f "$f" ]]; then
    out+=("$f")
  else
    echo "SKIP (missing): $f" >&2
  fi
done < scripts/source-locked.txt
sha256sum "${out[@]}" | sort -k2 > manifest-checksums.sha256
echo "Wrote manifest-checksums.sha256 ($(wc -l < manifest-checksums.sha256) entries)"
