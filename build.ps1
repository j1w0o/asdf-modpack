# Rebuild mod list, add >100MB mods from extra_mods.json (official download URLs), push to GitHub.
# Usage: right-click > Run with PowerShell
$ErrorActionPreference = 'Stop'
Push-Location (Join-Path $env:USERPROFILE 'Nebula')
npm.cmd run start -- generate distro
Pop-Location
python -I C:\nebula-root\add_extra.py
Set-Location C:\nebula-root
git add -A
git commit -m "modpack update"
git push
Write-Host "Done! Launcher picks it up in 1-2 minutes."
pause
