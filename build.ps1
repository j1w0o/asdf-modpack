# Rebuild mod list, add >100MB mods from extra_mods.json (official download URLs), push to GitHub.
# Usage: right-click > Run with PowerShell
$ErrorActionPreference = 'Stop'
Push-Location (Join-Path $env:USERPROFILE 'Nebula')
npm.cmd run start -- generate distro
Pop-Location

$py = @'
import json
p = r"C:\nebula-root\distribution.json"
d = json.load(open(p, encoding="utf-8"))
extra = json.load(open(r"C:\nebula-root\extra_mods.json", encoding="utf-8"))
mods = d["servers"][0]["modules"]
ids = {m["id"] for m in mods}
mods += [m for m in extra if m["id"] not in ids]
json.dump(d, open(p, "w", encoding="utf-8"), indent=2, ensure_ascii=False)
print("extra mods added:", [m["name"] for m in extra])
'@
python -I -c $py

Set-Location C:\nebula-root
git add -A
git commit -m "modpack update"
git push
Write-Host "Done! Launcher picks it up in 1-2 minutes."
pause
