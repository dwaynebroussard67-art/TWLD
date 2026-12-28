# Contributing to TWLD

This is a book manuscript, not an application codebase. The "code" here is a
small set of shell scripts that protect and assemble the author's words. Read
this before editing anything.

## The one rule

> Do not change anything that is verbatim from the author.

Source material the author spoke or wrote is **SOURCE-LOCKED** and must be
preserved byte-for-byte. The whole project depends on being able to prove a
locked file was never silently altered.

## Status vocabulary (from `manuscript/MANIFEST.md`)

- **SOURCE-LOCKED** — preserved exactly; never silently edited.
- **CANON-DRAFT** — selected into the working book; may receive author-approved revision.
- **VARIANT** — alternate draft retained outside canon.
- **REFERENCE** — governing/reference doc (decisions, timeline, audit, etc.).
- **PLACEHOLDER** — proof-of-concept, not author prose.
- **MISSING** — required by the outline, not yet drafted.
- **NEEDS-RULING** — blocked on an author decision.

## How a correction gets made

1. The verbatim source snapshot stays untouched.
2. A proposal is logged with the author (see `OPEN-RULINGS.md`).
3. The author rules yes / no / with-changes.
4. The change is applied only to the CANON-DRAFT working copy.
5. `manuscript/MANIFEST.md` records the approved edit.

When two sources disagree on a fact, we never average them — we bring both to
the author and write the one true version in canon, noting the conflict in the
register. Memory + context, not invention.

## Adding or updating a chapter

- Source narrative currently lives in the root files `TWLD-MANUSCRIPT-THE-FIRST-10.md`
  and `TWLD-CHAPTERS-11-18.md`. Eventually these move into `chapters/` (see
  `scripts/migrate-sources.sh`).
- When a chapter is drafted, update its row in `manuscript/MANIFEST.md` from
  MISSING to CANON-DRAFT (or VARIANT), and add it to `scripts/build-order.txt`.
- Never hand-edit `build/read-aloud.md`. Always regenerate it.

## Local workflow

```bash
# Generate the read-aloud build (writes build/read-aloud.md)
scripts/build-read-aloud.sh

# Verify integrity: SOURCE-LOCKED checksums, build is current, rulings tracked
scripts/verify-manifest.sh

# Regenerate checksums ONLY after an intentional, authorized change to a locked file
scripts/gen-checksums.sh
```

CI runs `scripts/verify-manifest.sh` on every push/PR. If it fails, a
SOURCE-LOCKED file drifted, the build is stale/hand-edited, or `OPEN-RULINGS.md`
is missing.

## Open rulings

Anything requiring the author's personal decision (which Note text is canon,
timeline/fact contradictions, unwritten chapters) is tracked in
`OPEN-RULINGS.md`. Do not resolve these yourself — surface them.
