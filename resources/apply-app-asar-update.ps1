# Replaces app.asar with app.asar.new (includes UI changes like the Test tab).
# Close Cursor / VS Code if this folder is open — they often lock app.asar.

$ErrorActionPreference = 'Stop'
$d = $PSScriptRoot
$new = Join-Path $d 'app.asar.new'
$old = Join-Path $d 'app.asar'

if (-not (Test-Path -LiteralPath $new)) {
    Write-Error "app.asar.new not found. It should be next to this script."
    exit 1
}

Remove-Item -LiteralPath $old -Force
Rename-Item -LiteralPath $new -NewName 'app.asar'
Write-Host 'Done: app.asar updated. Start Gold Ledger again.'
