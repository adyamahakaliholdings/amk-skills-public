#!/usr/bin/env python3
"""Generate the agent-only toolkit index."""
import json, re, sys
from pathlib import Path

root = Path(sys.argv[1] if len(sys.argv) > 1 else ".")
data = json.loads((root / "skills-index.json").read_text(encoding="utf-8"))
lines = [
    "# For your agent: the toolbox.",
    "",
    "Your agent opens these only when big-three routes it there. You do not need to read or learn them.",
    "",
]
for skill in sorted(data["skills"], key=lambda x: x["slug"]):
    path = skill["path"]
    if not path.startswith("toolkit/"):
        continue
    desc = " ".join(skill["description"].split())
    match = re.search(r"\bUse\b.*", desc)
    short = match.group(0) if match else desc
    if len(short) > 140:
        short = short[:137].rsplit(" ", 1)[0].rstrip(" ,;:.-") + "..."
    name = path.split("/")[1]
    lines.append(f"- [{name}]({name}/SKILL.md): {short}")
(root / "toolkit/INDEX.md").write_text("\n".join(lines) + "\n", encoding="utf-8")
