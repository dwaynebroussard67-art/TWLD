#!/usr/bin/env bash
# Generate build/read-aloud.md from the manifest build order.
# This file is GENERATED and must never be hand-edited. Re-run this script instead.
# Usage: scripts/build-read-aloud.sh [OUTPUT_PATH]
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ORDER="$ROOT/scripts/build-order.txt"
OUT="${1:-$ROOT/build/read-aloud.md}"
mkdir -p "$(dirname "$OUT")"

commit="$(git -C "$ROOT" rev-parse --short HEAD 2>/dev/null || echo unknown)"
generated="$(date -u +%Y-%m-%dT%H:%M:%SZ)"

{
  echo "<!-- GENERATED FILE — do not edit by hand. Regenerate with scripts/build-read-aloud.sh -->"
  echo "# That's What Love Does — Read-Aloud Build (GENERATED)"
  echo ""
  echo "_Generated: ${generated} · Commit: ${commit}_"
  echo ""
  echo "> **AUTO-GENERATED, PARTIAL DRAFT.** Produced by \`scripts/build-read-aloud.sh\` from"
  echo "> \`scripts/build-order.txt\`. Never hand-edit this file. Sections marked **MISSING** are"
  echo "> not yet drafted. Several source files also contain alternate drafts, editor prompts, and"
  echo "> duplicated chapters that have not yet been trimmed into the single canonical narrative."
  echo ""
} > "$OUT"

while IFS= read -r line; do
  line="${line%$'\r'}"
  case "$line" in
    '') continue ;;
    \#\ MISSING:*)
      echo "" >> "$OUT"
      echo "## ${line#\# MISSING: }" >> "$OUT"
      echo "" >> "$OUT"
      echo "_[MISSING — not yet drafted]_" >> "$OUT"
      continue ;;
    \#*) continue ;;
  esac
  if [[ -f "$ROOT/$line" ]]; then
    echo "" >> "$OUT"
    echo "<!-- SOURCE: $line -->" >> "$OUT"
    echo "" >> "$OUT"
    cat "$ROOT/$line" >> "$OUT"
  else
    echo "" >> "$OUT"
    echo "_[BUILD WARNING: source not found: $line]_" >> "$OUT"
  fi
done < "$ORDER"

echo "Wrote $OUT"
