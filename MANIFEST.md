# Upgrade Manifest — What Changes, What's Protected

Plain-English record of how the upgrader treats every part of your Solo OS.
Both the script (`upgrade.ps1`) and the Claude command (`AXIS: UPGRADE MY OS`)
follow these rules.

## Always protected — your work (never edited or deleted)

| Area | What it holds |
|---|---|
| `PERSONAL_CONTEXT.md` | Who you are, your preferences, standing rules |
| `SETUP_QUESTIONNAIRE.md` | Your setup answers |
| `BUSINESS/` | Your business/project tracker |
| `COMMAND_CENTRE/` | Your daily priorities |
| `DECISIONS/` | Your decision log |
| `IDEAS/` | Your idea-to-action notes |
| `KNOWLEDGE/` | Your personal knowledge base |
| `LIFE_ADMIN/` | Your admin tracker |
| `RELATIONSHIPS/` | Your relationship memory |
| `ROUTINES/` | Your weekly / 30-day review notes |
| `TRACKERS/` | Your active loops |
| `CARE_PACKAGE/` logs & records | Your build log, ROI, memory audit, platform watch entries |

## Added if you don't have it yet (the upgrade)

| Area | What it adds |
|---|---|
| `CARE_PACKAGE/` | Ongoing care: monthly memory audit, platform watch, build log, ROI tracker, operating standard |
| `GOVERNANCE/` | Control register, freeze protocol, source-trust / prompt-injection check |
| `TEMPLATES/` | Tone & style profile in your voice |

## Refreshed by the Claude command only (merged, never blindly overwritten)

The instruction files — `CLAUDE.md`, `START_HERE.md`, `README.md`,
`SIMPLE_USER_GUIDE.md`, `FIRST_7_DAYS_GUIDE.md`, `V4_OPERATING_LOGIC.md`,
`SOLO_MODULES.md`, `SHIPPING_CHECKLIST.md`, `SOLO_ACCEPTANCE_TESTS.md`.

New v4 sections and commands are merged in; your personalisation is kept.
The script (`upgrade.ps1`) leaves these alone — only the `AXIS: UPGRADE MY OS`
command touches them, and only by adding what's missing.

## Safety net

A full timestamped backup of your whole folder is made **before** anything
changes: `<your folder>.backup-<date>`. If you ever want the old version back,
it's right there.
