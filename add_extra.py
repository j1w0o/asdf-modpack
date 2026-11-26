"""Add mods listed in extra_mods.json (too big for GitHub Pages) to distribution.json."""
import json
from pathlib import Path

root = Path(__file__).parent
p = root / "distribution.json"
d = json.loads(p.read_text(encoding="utf-8"))
extra = json.loads((root / "extra_mods.json").read_text(encoding="utf-8"))
mods = d["servers"][0]["modules"]
ids = {m["id"] for m in mods}
mods += [m for m in extra if m["id"] not in ids]
p.write_text(json.dumps(d, indent=2, ensure_ascii=False), encoding="utf-8")
print("extra mods added:", [m["name"] for m in extra])
