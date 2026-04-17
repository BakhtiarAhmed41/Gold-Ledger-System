# Renames resources\app.asar -> app.asar.bak so Electron loads the unpacked resources\app folder.
# If this fails with "file in use", close Cursor/VS Code (or any app with this folder open), then run again.

$ErrorActionPreference = 'Stop'
$dir = $PSScriptRoot
$asar = Join-Path $dir 'app.asar'
$bak = Join-Path $dir 'app.asar.bak'

if (-not (Test-Path -LiteralPath $asar)) {
    if (Test-Path -LiteralPath $bak) {
        Write-Host 'app.asar is already disabled; backup is app.asar.bak'
        exit 0
    }
    Write-Error 'app.asar not found in this folder.'
    exit 1
}

if (Test-Path -LiteralPath $bak) {
    Write-Error 'app.asar.bak already exists. Remove or rename it first, then retry.'
    exit 1
}

Rename-Item -LiteralPath $asar -NewName 'app.asar.bak'
Write-Host 'OK: Electron will use the unpacked app folder. Start Gold Ledger.exe from the parent directory.'
