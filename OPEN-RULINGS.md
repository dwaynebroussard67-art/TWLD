# Open Rulings — decisions that require the author

These items cannot be resolved by an editor or tooling; they need Dwayne's
personal ruling. They are tracked here so the integrity check and the build
pipeline stay honest. **Do not guess or auto-resolve any of these.**

Status vocabulary: `OPEN` (needs decision) · `PENDING` (decision made, not yet applied) · `RESOLVED`.

---

## R1. Which version of "A Note from the King" is canon?  (OPEN)

Four copies of the same Note exist with divergent text:

| File | Role | Notes |
|---|---|---|
| `a-note-from-the-king.md` | SOURCE-LOCKED upload (2026-12-24) | Most recent standalone upload; includes Tewahedo sentence; drops "The King is alive, active, and present!" |
| `Note` | SOURCE-LOCKED upload (2026-11-10) | Same prose; heading `**A Note from the King**`; keeps closing line; no HTML comment |
| `manuscript/interludes/01-there-was-never-separation.md` (INT-I) | CANON-DRAFT, placed as Interlude I | **Omits** the entire Tewahedo sentence; 3 paragraphs reworded; keeps closing line |
| `manuscript/companion/notes/00-a-note-from-the-king.md` | CANON-DRAFT companion copy | Verbatim copy of the 2026-12-24 upload |

**Specific sub-decisions:**
1. Does `a-note-from-the-king.md` (2026-12-24) **replace** the Note body in INT-I?
2. Does `"The King is alive, active, and present!"` stay or go?
3. Is `1 Enoch 100:5` added or stays omitted?
4. Where does this Note sit in the companion Notes order (vs. the 19 website Notes)?

**Risk if unresolved:** a build could pull in the wrong variant of the same Note.

---

## R2. Note IX reconciliation  (OPEN)

`NOTES-FROM-THE-KING-WEBSITE.md` IX ("He isn't trying to kill you") sits against
the Note's "he would end your life." Reconcile when Note IX is placed.

---

## R3. Timeline / fact contradictions  (OPEN)

Logged in `TWLD-HOLES-AND-FACT-REGISTER.md` and `TWLD-TIMELINE.md`. For a memoir
branded "100% the truth," these must be reconciled to a single true version.

- 2013 prison entry / Sept 5, 2013 vow **vs.** 2015 arrest at age 33.
- Five college degrees — three of them unidentified.
- Sebastian age 8 & Gabriel age 5 vs. other dated references.
- Jan 12 "Rebirthday" site copy vs. confirmed book timeline.
- Angel's publishing name.

See `TWLD-HOLES-AND-FACT-REGISTER.md` §6 for the current open-items list.

---

## R4. NEEDS-RULING manifest rows  (OPEN)

These canon rows are blocked on author decisions (see `manuscript/MANIFEST.md`):

- **16** `chapters/16-gladiators-graduation.md` — age 14 vs 15–16.
- **19** `chapters/19-closet-and-covenant.md` — Naomi 13 vs 15.
- **20** `chapters/20-five-year-forge.md` — retitle; 5-year vs 6-month.
- **02** `chapters/02-the-stolen-garden.md` — apply settled kenosis correction.

---

## R5. Missing chapters  (OPEN — author to write)

Per `manuscript/MANIFEST.md`, the following are MISSING/PARTIAL and must be
authored before a complete read-aloud build is possible:

- Front matter: FM-a, FM-b, FM-c, FM-d
- Chapters: 03, 04, 05, 07, 09, 12, 26, 27, 28, 30
- Partial: 25, 29, 31
- Companion: poetry/, art/anastasis.md (texts + rights/license)

Until these exist, `build/read-aloud.md` is a partial draft with MISSING markers.
