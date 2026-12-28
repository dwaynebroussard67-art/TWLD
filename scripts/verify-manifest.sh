#!/usr/bin/env bash
# TWLD manifest integrity check. Run locally and in CI.
# Verifies:
#   1. Every SOURCE-LOCKED file exists and matches its committed checksum.
#   2. build/read-aloud.md matches a fresh regeneration (i.e. not hand-edited / out of date).
#   3. OPEN-RULINGS.md exists and is non-empty.
set -uo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
FAIL=0

echo "== TWLD manifest integrity check =="

# 1) SOURCE-LOCKED checksums
if [[ ! -f "$ROOT/manifest-checksums.sha256" ]]; then
  echo "ERROR: manifest-checksums.sha256 missing. Run scripts/gen-checksums.sh" >&2
  FAIL=1
else
  pushd "$ROOT" >/dev/null
  if sha256sum -c manifest-checksums.sha256 >/dev/null 2>&1; then
    echo "OK: all SOURCE-LOCKED checksums match ($(grep -c . manifest-checksums.sha256) files)"
  else
    echo "FAIL: SOURCE-LOCKED checksum mismatch or missing file:"
    sha256sum -c manifest-checksums.sha256 2>&1 | grep -v ': OK' || true
    FAIL=1
  fi
  popd >/dev/null
fi

# 2) build/read-aloud.md is current
if [[ ! -f "$ROOT/build/read-aloud.md" ]]; then
  echo "FAIL: build/read-aloud.md missing. Run scripts/build-read-aloud.sh" >&2
  FAIL=1
else
  TMP="$(mktemp)"
  bash "$ROOT/scripts/build-read-aloud.sh" "$TMP" >/dev/null 2>&1
  # Ignore the live generation timestamp (metadata, not content) so a fresh
  # regeneration compares equal to the committed build.
  if diff -q <(grep -v '^_Generated: ' "$ROOT/build/read-aloud.md") \
            <(grep -v '^_Generated: ' "$TMP") >/dev/null 2>&1; then
    echo "OK: build/read-aloud.md matches regeneration"
  else
    echo "FAIL: build/read-aloud.md is out of date or hand-edited. Regenerate with scripts/build-read-aloud.sh" >&2
    diff <(grep -v '^_Generated: ' "$ROOT/build/read-aloud.md") \
         <(grep -v '^_Generated: ' "$TMP") >&2 || true
    FAIL=1
  fi
  rm -f "$TMP"
fi

# 3) Open rulings tracked
if [[ -s "$ROOT/OPEN-RULINGS.md" ]]; then
  echo "OK: OPEN-RULINGS.md present ($(wc -l < "$ROOT/OPEN-RULINGS.md") lines)"
else
  echo "FAIL: OPEN-RULINGS.md missing or empty" >&2
  FAIL=1
fi

if [[ "$FAIL" -ne 0 ]]; then
  echo "== INTEGRITY CHECK FAILED ==" >&2
  exit 1
fi
echo "== INTEGRITY CHECK PASSED =="
