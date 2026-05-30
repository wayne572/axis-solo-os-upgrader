# Axis Solo OS — Version & Changelog

Current standard: **v4**

## v4 (2026-05-30)

Adds three layers on top of the v3 Solo OS:

- **CARE_PACKAGE/** — the OS Care Plan: monthly memory audit, platform change
  watch, build update log, AI usage & ROI tracker, care operating standard.
- **GOVERNANCE/** — control register, agent freeze protocol, and source-trust /
  prompt-injection check.
- **TEMPLATES/** — tone & style profile.

New commands: `AXIS: CARE REVIEW`, `AXIS: UPGRADE MY OS`.

Regulated-sector builds (care, health, education, finance, legal, recruitment)
get a matching special-category-data rule added to governance.

## How upgrades work

This upgrader is non-destructive. It only adds what's missing and merges new
instructions; it never deletes your work. A full backup is taken first.
See `MANIFEST.md`.
