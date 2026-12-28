# TWLD — Branch, Pull Request & New Note Reconciliation (2026-12-24)

This document records the careful audit of (1) the newly uploaded file `a-note-from-the-king.md` and (2) all branches and open pull requests on `dwaynebroussard67-art/TWLD`. No verbatim author text was altered or overwritten.

---

## 1. Why there were three branches on the repo (and how they were reconciled)

On 2026-12-24 before reconciliation, GitHub had three remote branches:

1. **`main`** (`a0bcf2c`) — the default branch, containing merged PRs #1–#8 plus the author's direct upload of `a-note-from-the-king.md` (2026-12-24).
2. **`dwaynebroussard67-art-patch-1`** (`7015f0c`) — created automatically by GitHub on 2026-12-13 when `twld-conversation-archive.zip` was uploaded through the GitHub web UI ("Add files via upload"), which opened **PR #9**.
3. **`arena/78e5a635-twld`** (`dd15120`) — created by an earlier Arena.ai agent session on 2026-12-13, which opened **PR #10** editing `TWLD-TIMELINE.md` and was left unmerged.

*(This Arena.ai session also operates on its own session-tracked branch, `arena/5fc428f5-twld`, branched from `main` at `a0bcf2c`.)*

### Actions taken to put everything cleanly on `main`

- **PR #9 (`dwaynebroussard67-art-patch-1` — `twld-conversation-archive.zip`):** Audited in full (all 6 files unpacked and read), then **merged into `main`** via `gh pr merge 9 --merge`. The original `.zip` remains untouched on `main` for provenance, and its six markdown files have been extracted verbatim into `source-snapshots/twld-conversation-2026-12-13/` so they are readable and searchable directly in the repository.
- **PR #10 (`arena/78e5a635-twld` — `TWLD-TIMELINE.md`):** Audited against the source files. **Closed unmerged** (`gh pr close 10`) because all four CodeRabbit review findings were independently verified **true** (details in §3 below), including a fabricated first-person quotation. The valid, corrected Recovery / Rebirth timeline material — together with the newly unpacked prison/post-cell testimony from PR #9 — has been integrated cleanly into `TWLD-TIMELINE.md` (§5–§7), `TWLD-HOLES-AND-FACT-REGISTER.md` (§6), and `manuscript/MANIFEST.md`, and merged to `main` via this session's PR.
- **Stale remote branches:** Once PR #9 is merged and PR #10 is closed, stale remote branches `dwaynebroussard67-art-patch-1` and `arena/78e5a635-twld` are deleted so no unmerged branches remain. (`arena/5fc428f5-twld` remains only as this active Arena session's tracking branch and can be deleted once the session ends.)

---

## 2. Audit of PR #9 (`twld-conversation-archive.zip`)

All six files inside `twld-conversation-archive.zip` were extracted verbatim to `source-snapshots/twld-conversation-2026-12-13/`:

| File | What it contains | Editorial / governance flag |
|---|---|---|
| `README.md` | Archive index; notes the corrected start-to-finish Part Two read-through has not been written yet | Clean source index |
| `01-raw-dictation.md` | 9 verbatim dictated segments from the author (2026-12-13): post-prison release & cockiness, Angel Bado, 10-year sentence, Sebastian (8) & Gabriel (5) and the 8-month parish-jail window visit, ultimatum prayer, DOC transfer & 186 IQ test, Allen Correctional → Mercury C1, **September 5, 2013 vow** (1 Samuel 1 / Samuel's mother), Pastor Norman Thomas Jr. (New Life International Church, Lake Charles), GED + culinary arts + Ashland University general studies + North Shore Community College applied sciences at Rayburn, 90-day visits, 6 months pre-release boys say they won't live with him, Angel's arrival & condition ("love her like I do"), Angel's story & **true rock bottom after rescue** (suicide methods already redacted per `TWLD-DECISIONS.md`), and the **ladder of prayer** | **Valuable new verbatim testimony** filling much of the missing prison & post-cell arc. **Chronology conflict flagged:** Sept 5, 2013 vow inside a 10-year sentence (Sebastian 8, Gabriel 5 at entry) conflicts with `TWLD-TIMELINE.md` (born 1982, arrest/cell 2015 at age 33). Both preserved without silent edits. |
| `02-cleaned-readbacks.md` | Claude's cleaned read-backs for Segments 2–8 with flags (186 IQ pushback, 1 Samuel 1 scripture notes, Pastor Norman Thomas Jr. & Ashland Univ. confirmation, framing God's condition as "what came to you", missing 2 of 5 degrees, changing Angel's name for publishing, Gethsemane mirror) | Reference / assistant text |
| `03-gemini-blueprint-v1.md` | Gemini's Part One/Interlude/Part Two "Shadow War" outline v1 | **REFERENCE ONLY — REJECTED.** Violates locked rule (`TWLD-INTERLUDE-DEVICE.md`, `TWLD-CHRIST-SIDE-RULE.md`) against putting invented words in Jesus's mouth/head; author already flagged major errors |
| `04-gemini-blueprint-v2.md` | Gemini's revised "Shadow War" outline v2 | **REFERENCE ONLY — REJECTED.** Same no-Jesus-interiority/speech violation |
| `05-established-facts-and-open-items.md` | Summary of established facts, decisions (suicide methods off the page, 1 Samuel 1 accuracy, voice-in-ear framing, Angel name protection), and 6 open items | Reference summary |

---

## 3. Audit of PR #10 (`arena/78e5a635-twld`) & CodeRabbit review verification

PR #10 modified `TWLD-TIMELINE.md` (+21 lines) to add a post-cell "Recovery / Rebirth arc." Every one of the four CodeRabbit review findings was verified directly against the source files and confirmed **TRUE**:

1. **Wrong source line citation (lines 61 & 66):** PR #10 cited the rehab quote as `nura thread, line ~15193` (`TWLD-NOTES-FROM-THE-KING.md`). Verified: the quote *"One I'm trying to get back into the rehab. Could very soon, I'd like to start teaching in rehab..."* is at `TWLD-NOTES-FROM-THE-KING.md:164–168` (`nura thread, line 13608`). Line 194 (`15193`) is a completely different entry ("You Will Never Fit In").
2. **Conflated Rebirthday / rehab heading & reversed quote order (line 65):** PR #10 titled the bullet *"The Rebirthday / entering rehab"* and spliced `TWLD-SPOKEN-2026-11-10.md:39` (*"the night before I went to rehab"*) ahead of `:37` (*"about my rebirth day. And that should be in the story."*). Verified: the transcript does not confirm whether Rebirthday and entering rehab occurred on the same day.
3. **Over-inferred prior rehab stint (line 66):** PR #10 claimed `"I'm trying to get back into the rehab"` implied an earlier Rebirthday stint preceded Feb 22, 2026. Verified: in context (`TWLD-NOTES-FROM-THE-KING.md:168`), the author is explaining why he wants to reach out to rehabs to *teach* and speak at a Friday 8 PM meeting — it does not prove an earlier Rebirthday rehab stint date.
4. **Fabricated first-person quotation (line 72):** PR #10 put `"I call it a miracle and do not say what it was"` in quotation marks as the author's words. Verified: this exact phrase does **not** appear anywhere in `TWLD-SPOKEN-2026-11-10.md`. Line 14 is the editor's summary question (*"You call it a miracle and do not say what it was."*), while the author's actual words at line 49 are *"a miracle happened in my life that has fundamentally changed the way I view life."* Merging an invented author quote onto `main` would violate the core "MY WORDS ONLY" rule in `Instructions.md`.
5. **Additional verification:** The date `"January 12th — The Rebirthday / Thirty days of rehab"` appears **only** in ministry site page copy (`TWLD-RECOVERY.md` §C, `ThatsWhatLoveDoes.tsx`), which explicitly states it is not confirmed book testimony; it does not appear in `TWLD-SPOKEN-ARCHIVE.md`.

---

## 4. Audit of `a-note-from-the-king.md` (newly uploaded 2026-12-24)

The author uploaded `a-note-from-the-king.md` directly to `main` on 2026-12-24 (commit `a0bcf2c`) as his most recent Note from the King.

### What was done (without changing a single word of his prose)

1. `a-note-from-the-king.md` at repo root remains **100% untouched** (`SOURCE-LOCKED`).
2. A byte-for-byte verbatim canonical copy was placed at `manuscript/companion/notes/00-a-note-from-the-king.md` with a clearly separated editorial HTML provenance header.
3. `manuscript/interludes/01-there-was-never-separation.md` (row `INT-I`) and root `Note` were **left untouched** because both carry explicit instructions not to alter verbatim author text without the author's ruling.

### Exact comparison of the three existing witnesses of this Note

All three share the same opening (*"The devil has the world convinced they need Jesus."*):

| Element | `a-note-from-the-king.md` (2026-12-24, new) | `Note` (2026-11-10, PR #6) | `manuscript/interludes/01-there-was-never-separation.md` (2026-11-14, PR #8, row `INT-I`) |
|---|---|---|---|
| **Heading** | `# A Note from the King` | `**A Note from the King**` | `**A Note from the King**` / `*As received*` |
| **Tewahedo opening sentence** | **Present** (*"The church that kept this faith for sixteen centuries calls itself Tewahedo. *Made one.*... They name a guardian for every soul."*) | **Present** (identical wording) | **MISSING** (omitted entirely) |
| **Testing / suffering sentence** | *"God does not test anyone by letting them be raped. He does not test anyone by letting a child be hurt."* | Identical to `a-note-from-the-king.md` | *"God does not allow anyone to be tested by being raped. God does not allow anyone to be tested by a child being hurt."* |
| **Teacher / pop-quiz / Peter sentence** | *"he is a good teacher. Not the kind who springs a pop quiz you never saw coming just to wreck your grade. He won't ask you to carry..."* | Identical to `a-note-from-the-king.md` | *"he is not the one giving it. He's the teacher. He already taught you what you'd need... The test comes from someone else, an outside proctor who is not on your side."* |
| **Role sentence** | *"When it's a trial of your faith, he's the teacher."* | Identical to `a-note-from-the-king.md` | *"When the trial of your faith begins, he moves from teacher to intercessor and protector, praying for you and standing between you and the proctor."* |
| **"They told you..." opening** | Starts *"What was done to you had nothing to do with God."* | Identical to `a-note-from-the-king.md` | Prepends *"They told you what was done to you was God's doing, or God's allowing. It was not."* |
| **Final sentence** | Ends *"You were never alone in it. And you're not alone now."* | Adds *"The King is alive, active, and present!"* | Adds *"The King is alive, active, and present!"* |
| **HTML sourcing comment** | **Present** (Tabot & guardian-angel statements unverified; `1 Enoch 100:5` omitted pending verse confirmation; Scriptures: John 10:10, James 1:2-3, Luke 22:31-32, Job 1-2, Romans 8:28) | Absent | Absent |

### Sourcing verification of `a-note-from-the-king.md`'s HTML comment (checked 2026-12-24)

- **Tabot / Ark replica in every Tewahedo sanctuary:** Confirmed standard Ethiopian Orthodox Tewahedo practice — every sanctuary/altar has a consecrated *tabot* representing the Ark of the Covenant (PBS / Roderick Grierson & Stuart Munro-Hay; liturgical sources).
- **Guardian angel for every soul:** Confirmed standard Ethiopian Orthodox Tewahedo teaching — every person has a guardian angel, and upon baptism EOTC tradition teaches two guardian angels (one for day, one for night), citing Matthew 18:10 (Nine Saints Ethiopian Orthodox Monastery, *The Angels of God*).
- **1 Enoch 100:5:** Confirmed verbatim: *"And over all the righteous and holy, He will appoint guardians from among the holy angels to guard them as the apple of an eye, until He makes an end of all wickedness and all sin..."* Deliberately omitted from the author's text pending his confirmation.
- **Scriptures cited (John 10:10, James 1:2–3, Luke 22:31–32, Job 1–2, Romans 8:28):** All match the prose.

---

## 5. Decisions waiting on the author

1. **`a-note-from-the-king.md` vs. `INT-I`:** Should the 2026-12-24 verbatim text of `a-note-from-the-king.md` replace the body of `manuscript/interludes/01-there-was-never-separation.md` (restoring the Tewahedo sentence and the "good teacher / pop quiz" wording), should `"The King is alive, active, and present!"` be kept or dropped, and should `1 Enoch 100:5` stay omitted or be added?
2. **Placement in Companion Notes:** Should this Note stay at the front of the Companion Notes collection (before the 19 website Notes), at the end (as Note XX), or only as Interlude I?
3. **2013 vs. 2015 prison timeline:** Confirm actual arrest/sentencing year (2013 vs. 2015), birth year, sons' birth years, and 10-year sentence release year.
4. **Post-release order:** Confirm where the dad visit / night before rehab (`TWLD-SPOKEN-2026-11-10.md` Part Two) and the "January 12th — The Rebirthday / 30 days of rehab" site copy (`TWLD-RECOVERY.md` §C) sit relative to prison release and Angel's 3 years, and whether January 12th belongs in the book.
5. **Remaining open items from PR #9:** The other 2 of the 5 college degrees; what came after waking up alive; whether Angel's name is changed for publishing; exact Friday teaching transcript.
