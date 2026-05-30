# AXIS: UPGRADE MY OS — Upgrade Playbook

This file tells Claude exactly how to upgrade a Solo Operator OS to the current v4
standard **without losing any of the user's work or memory.**

The user triggers it by opening their OS folder in Claude and typing:

```text
AXIS: UPGRADE MY OS
```

Claude then follows the steps below, in order, and stops if anything looks wrong.

---

## Golden Rule

**Add and improve. Never delete the user's work.**

If you are ever unsure whether a file holds the user's work, treat it as work and
leave it alone. Back up before changing anything.

---

## Step 1 — Confirm you are in the right place

Check the current folder contains `CLAUDE.md` and `START_HERE.md`.
Also confirm the upgrade payload exists at `_UPGRADE/template/` (or wherever this
pack was unzipped).

If either is missing, stop and tell the user in plain English what to do.

## Step 2 — Back up first

Make a full copy of the OS folder named `<folder>.backup-<today's date>` before
touching anything. Confirm the backup exists. If a backup from today already
exists, reuse it.

## Step 3 — Learn who this user is

Read `PERSONAL_CONTEXT.md`. Note their name, sector, voice, and any standing
rules. You will use this to tailor the new safety layers (Step 5).

If they work in **care, health, education, finance, legal, recruitment, or any
regulated field**, the new governance layer must reflect that (see Step 5).

## Step 4 — NEVER touch these (the user's work)

Do not edit, overwrite, or delete any of:

- `PERSONAL_CONTEXT.md`
- `SETUP_QUESTIONNAIRE.md` (if filled in)
- Everything in `BUSINESS/`, `COMMAND_CENTRE/`, `DECISIONS/`, `IDEAS/`,
  `KNOWLEDGE/`, `LIFE_ADMIN/`, `RELATIONSHIPS/`, `ROUTINES/`, `TRACKERS/`
- Any existing `CARE_PACKAGE/BUILD_UPDATE_LOG.md`,
  `AI_USAGE_AND_ROI_TRACKER.md`, `MONTHLY_MEMORY_AUDIT.md`,
  `PLATFORM_CHANGE_WATCH.md` records
- Anything that looks like the user's notes, memory, or saved content

These are off-limits. Read them only to understand context.

## Step 5 — Add the new v4 layers (only if missing)

For each of these, if the folder/file does **not** already exist, create it from
`_UPGRADE/template/`, then tailor it to the user:

- `CARE_PACKAGE/` — operating standard, monthly memory audit, platform change
  watch, build update log, AI usage & ROI tracker
- `GOVERNANCE/` — control register, agent freeze protocol, source-trust /
  prompt-injection check
- `TEMPLATES/TONE_AND_STYLE_PROFILE.md` — set to the user's actual voice from
  `PERSONAL_CONTEXT.md`

**Tailoring:** if the user is in a regulated/sensitive field, add the matching
data rule to `GOVERNANCE/AI_OS_CONTROL_REGISTER.md` and the care-package audit.
Example for care: "Service-user / resident / patient data is special category
data and must never be stored. Anonymise real examples."

If a layer already exists, leave the user's version in place.

## Step 6 — Refresh the instruction files (merge, don't replace)

For `CLAUDE.md`, `START_HERE.md`, `README.md`, `SIMPLE_USER_GUIDE.md`,
`FIRST_7_DAYS_GUIDE.md`, `V4_OPERATING_LOGIC.md`, `SOLO_MODULES.md`,
`SHIPPING_CHECKLIST.md`, `SOLO_ACCEPTANCE_TESTS.md`:

1. Compare the user's file with the `_UPGRADE/template/` version.
2. **Add any new v4 sections that are missing** — especially the
   "Governance And Care Package" references, the `AXIS: CARE REVIEW` command,
   and the `AXIS: UPGRADE MY OS` command.
3. **Keep every piece of the user's personalisation** (their name, their
   sector-specific workflows, their wording).
4. Never strip a personalised section just because the generic template doesn't
   have it.

If a file has no personalisation and is purely generic instructions, you may
replace it wholesale with the newer template version.

## Step 7 — Log the upgrade

Append a row to `CARE_PACKAGE/BUILD_UPDATE_LOG.md`: date, what changed, reason,
and confirm the user's work was preserved.

## Step 8 — Quick check

Run the acceptance-test desk check from `SOLO_ACCEPTANCE_TESTS.md`: confirm each
command and safety rule has a file behind it and nothing contradicts.

## Step 9 — Report in plain English

Tell the user:

- what's new (the layers and commands added)
- confirm their work, trackers, and memory are exactly as they left them
- where the backup is
- one suggested next action

Keep it warm, short, and jargon-free.
