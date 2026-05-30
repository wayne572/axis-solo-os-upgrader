<#
  Axis Solo OS — Safe Upgrader (Windows)
  --------------------------------------
  WHAT IT DOES
    1. Finds your Solo OS folder (the folder this upgrader was unzipped into).
    2. Makes a full timestamped backup of it first.
    3. ADDS any new files/folders from the new version that you don't already have.
    4. NEVER overwrites anything you already have — so your work and memory are safe.

  WHAT IT DOES NOT DO
    - It does not edit or delete any file you already have.
    - It does not touch your trackers, notes, decisions, memory, or personal context.
    - Updated *instructions* (CLAUDE.md etc.) are applied by the paste-in
      "AXIS: UPGRADE MY OS" command inside Claude, not by this script.

  HOW TO RUN
    - Right-click this file -> Run with PowerShell.
    - If Windows blocks it, see README.md ("If Windows blocks the script").
#>

$ErrorActionPreference = 'Stop'

function Write-Step($m) { Write-Host "`n==> $m" -ForegroundColor Cyan }
function Write-Ok($m)   { Write-Host "    [added]   $m" -ForegroundColor Green }
function Write-Skip($m) { Write-Host "    [kept]    $m" -ForegroundColor DarkGray }

# --- Locate folders -----------------------------------------------------------
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$PayloadDir = Join-Path $ScriptDir 'template'

# Your OS folder is the folder this upgrader sits inside.
$Target = Split-Path -Parent $ScriptDir

if (-not (Test-Path $PayloadDir)) {
    Write-Host "ERROR: Can't find the 'template' folder next to this script. Re-download and unzip the whole pack together." -ForegroundColor Red
    Read-Host "Press Enter to close"; exit 1
}

# Sanity check: does the target look like a Solo OS?
$looksLikeOS = (Test-Path (Join-Path $Target 'CLAUDE.md')) -and (Test-Path (Join-Path $Target 'START_HERE.md'))
if (-not $looksLikeOS) {
    Write-Host "ERROR: This doesn't look like your Solo OS folder." -ForegroundColor Red
    Write-Host "Expected to find CLAUDE.md and START_HERE.md in:`n  $Target" -ForegroundColor Red
    Write-Host "Fix: move this whole upgrade folder INSIDE your Solo OS folder, then run it again." -ForegroundColor Yellow
    Read-Host "Press Enter to close"; exit 1
}

Write-Step "Your Solo OS folder"
Write-Host "    $Target"

# --- Backup first -------------------------------------------------------------
$stamp = Get-Date -Format 'yyyy-MM-dd_HHmmss'
$Backup = "$Target.backup-$stamp"
Write-Step "Backing up everything first (nothing is lost)"
Copy-Item $Target $Backup -Recurse -Force
Write-Host "    Backup saved to:`n    $Backup"

# --- Files we will NEVER overwrite (your work) --------------------------------
# We are non-destructive by default (only add missing files), but these are
# also explicitly protected so a future change can never touch them.
$ProtectedDirs = @('BUSINESS','COMMAND_CENTRE','DECISIONS','IDEAS','KNOWLEDGE',
                   'LIFE_ADMIN','RELATIONSHIPS','ROUTINES','TRACKERS')
$ProtectedFiles = @('PERSONAL_CONTEXT.md','SETUP_QUESTIONNAIRE.md',
                    'CARE_PACKAGE\BUILD_UPDATE_LOG.md',
                    'CARE_PACKAGE\AI_USAGE_AND_ROI_TRACKER.md',
                    'CARE_PACKAGE\MONTHLY_MEMORY_AUDIT.md',
                    'CARE_PACKAGE\PLATFORM_CHANGE_WATCH.md')

function Is-Protected($rel) {
    foreach ($d in $ProtectedDirs)  { if ($rel -like "$d\*") { return $true } }
    foreach ($f in $ProtectedFiles) { if ($rel -ieq $f)      { return $true } }
    return $false
}

# --- Add missing files (the actual upgrade) -----------------------------------
Write-Step "Adding new version files (only what you're missing)"
$added = 0; $kept = 0
Get-ChildItem $PayloadDir -Recurse -File | ForEach-Object {
    $rel  = $_.FullName.Substring($PayloadDir.Length).TrimStart('\')
    $dest = Join-Path $Target $rel

    if (Test-Path $dest) {
        Write-Skip $rel
        $kept++
        return
    }
    if (Is-Protected $rel) {
        # protected + missing = a brand-new tracker layer, safe to add
    }
    $destDir = Split-Path -Parent $dest
    if (-not (Test-Path $destDir)) { New-Item -ItemType Directory -Path $destDir -Force | Out-Null }
    Copy-Item $_.FullName $dest -Force
    Write-Ok $rel
    $added++
}

# --- Done ---------------------------------------------------------------------
Write-Step "Done"
Write-Host "    Added new files : $added"
Write-Host "    Kept your files : $kept (untouched)"
Write-Host "    Backup          : $Backup"
Write-Host "`nNEXT STEP (recommended):" -ForegroundColor Yellow
Write-Host "  Open your OS folder in Claude and paste:  AXIS: UPGRADE MY OS"
Write-Host "  That refreshes your instructions and tailors the new safety layers to you."
Read-Host "`nPress Enter to close"
