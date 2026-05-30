# Upgrade Your Axis OS to the Latest Version

This safely brings your Axis OS up to the latest version without losing any of
your work, notes, or memory. A full backup is made before anything changes.

It takes about 5 minutes.

---

## The easy way (recommended)

### 1. Download the upgrade

Click this link - it will download a zip file:

> **[Click here to download the upgrade](https://github.com/wayne572/axis-solo-os-upgrader/archive/refs/heads/main.zip)**
>
> (Your zip will be called `axis-solo-os-upgrader-main.zip`.)

### 2. Unzip it into your OS folder

- Find the zip in your **Downloads** folder.
- Right-click it, choose **Extract All**.
- Move the unzipped **upgrade folder** so it sits **inside your Axis OS folder**
  (the folder that has your `CLAUDE.md` and `START_HERE.md` in it).

### 3. Run the upgrade in Claude

- Open your Axis OS folder in Claude (the way you normally use it).
- Type this and send it:

```text
AXIS: UPGRADE MY OS
```

Claude will:

- back up everything first
- add the new safety and care features
- refresh your instructions
- **keep all your work, trackers, and memory exactly as they are**
- tell you in plain English what changed

That's it. Done.

---

## If you'd rather not use Claude for it

You can run the included script instead. It adds the new files and backs
everything up, but it won't refresh your instruction files (the Claude command
does that part).

- Open the unzipped folder.
- Right-click **`upgrade.ps1`**, choose **Run with PowerShell**.

### If Windows blocks the script

Windows sometimes blocks downloaded scripts. To allow this one:

1. Right-click `upgrade.ps1`, choose **Properties**.
2. Tick **Unblock** at the bottom, click **OK**.
3. Right-click, choose **Run with PowerShell** again.

---

## Your safety net

Before anything changes, the upgrader copies your **whole folder** to a backup
named `your-folder.backup-<date>`. Nothing is ever lost. If you want the old
version back, it's right there.

Full detail of what's protected vs added: see `MANIFEST.md`.

---

## Stuck?

Message Wayne and he'll walk you through it.
