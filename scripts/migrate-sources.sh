#!/usr/bin/env bash
# OPTIONAL, NOT YET RUN. Dry-run by default.
#
# Performs the planned repository restructure described in manuscript/MANIFEST.md
# ("Future path" column) and TWLD-SOURCE-SYSTEM.md / TWLD-WHOLE-BOOK-AUDIT.md.
# Moves source/reference files into their canonical directories using `git mv`
# so content and history are preserved. Idempotent: skips anything already moved.
#
# Review the mapping below, then run with:  scripts/migrate-sources.sh --apply
set -uo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APPLY=0
[[ "${1:-}" == "--apply" ]] && APPLY=1

# "current path -> planned path" (relative to repo root)
map=(
  "TWLD-MANUSCRIPT-THE-FIRST-10.md|source-snapshots/TWLD-MANUSCRIPT-THE-FIRST-10.md"
  "TWLD-CHAPTERS-11-18.md|source-snapshots/TWLD-CHAPTERS-11-18.md"
  "THATS-WHAT-LOVE-DOES-READ-ALOUD.md|source-snapshots/THATS-WHAT-LOVE-DOES-READ-ALOUD.md"
  "TWLD-CLOSING-REFLECTIONS.md|source-snapshots/TWLD-CLOSING-REFLECTIONS.md"
  "TWLD-SPOKEN-ARCHIVE.md|source-snapshots/TWLD-SPOKEN-ARCHIVE.md"
  "TWLD-NOTES-FROM-THE-KING.md|source-snapshots/TWLD-NOTES-FROM-THE-KING.md"
  "NOTES-FROM-THE-KING-WEBSITE.md|source-snapshots/NOTES-FROM-THE-KING-WEBSITE.md"
  "CHEK-NOTES.txt|source-snapshots/CHEK-NOTES.txt"
  "TWLD-INTERLUDE-THE-THIEF.md|source-snapshots/TWLD-INTERLUDE-THE-THIEF.md"
  "TWLD-SAMPLE-PAIR.md|source-snapshots/TWLD-SAMPLE-PAIR.md"
  "a-note-from-the-king.md|source-snapshots/a-note-from-the-king.md"
  "Note|source-snapshots/NOTE-first-draft.md"
  "TWLD-SPOKEN-2026-11-10.md|source-snapshots/TWLD-SPOKEN-2026-11-10.md"
  "TWLD-DECISIONS.md|reference/decisions.md"
  "thats-what-love-does-book-bible.md|reference/book-bible.md"
  "TWLD-TIMELINE.md|reference/timeline.md"
  "TWLD-RECOVERY.md|reference/recovery.md"
  "TWLD-ARCHIVE-INDEX.md|reference/archive-index.md"
  "Instructions.md|platform/instructions.md"
  "README.md|reference/readme.md"
  "TWLD-WHOLE-BOOK-AUDIT.md|reference/audit.md"
  "TWLD-INTERLUDE-DEVICE.md|reference/interlude-device.md"
  "TWLD-HOLES-AND-FACT-REGISTER.md|reference/holes-and-facts.md"
)

echo "Migration plan (dry-run unless --apply):"
for entry in "${map[@]}"; do
  src="${entry%%|*}"; dst="${entry##*|}"
  if [[ -e "$ROOT/$dst" ]]; then
    echo "  SKIP (already at target): $src -> $dst"
  elif [[ -e "$ROOT/$src" ]]; then
    echo "  MOVE: $src -> $dst"
    if [[ "$APPLY" -eq 1 ]]; then
      mkdir -p "$(dirname "$ROOT/$dst")"
      git -C "$ROOT" mv "$src" "$dst"
    fi
  else
    echo "  MISSING (source not found): $src"
  fi
done
if [[ "$APPLY" -eq 1 ]]; then
  echo "Applied. Remember to update scripts/source-locked.txt, build-order.txt, and MANIFEST paths, then re-run scripts/gen-checksums.sh and scripts/build-read-aloud.sh."
fi
exit 0
