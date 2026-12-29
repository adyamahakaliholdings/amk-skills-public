#!/usr/bin/env python3
"""Make sure every Orca bot on the Pi, Mac and PC has the model router, brain, carry-on and Muse rules in SOUL.md.
Exit 0 = something to tell the owner (rule added, incomplete, or an error). Exit 1 = all fine, or a computer was just offline."""
import base64, subprocess, sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
HERE = Path(__file__).parent
RULES = [("## Which model a worker gets", (HERE / "rule.md").read_text(), ["--model", "`medium` for Sonnet"]),
         ("## Second brain and the notes vault", (HERE / "brain.md").read_text(), ["mem find", "second-brain", "add_note"]),
         ("## Carry on without asking again", (HERE / "carryon.md").read_text(), ["safety check", "spending money"]),
         ("## Muse: credits for pictures and video", (HERE / "muse.md").read_text(), ["muse-image", "muse-video", "subscription"])]
code = "RULES = " + repr(RULES) + "\n" + (HERE / "on_machine.py").read_text()
b64 = base64.b64encode(code.encode()).decode()
MESH = Path.home() / "agent" / "mesh_cli.py"

def look(m):
    try:
        if m == "pi":
            r = subprocess.run([sys.executable, "-c", code], capture_output=True, text=True, timeout=30)
        else:
            py = "python" if m == "my-windows-pc" else "python3"
            cmd = f'{py} -c "import base64;exec(base64.b64decode(\'{b64}\').decode())"'
            r = subprocess.run([sys.executable, str(MESH), "sh", "--timeout", "40", m, cmd], capture_output=True, text=True, timeout=50, cwd=MESH.parent)
    except subprocess.TimeoutExpired:
        return m, ["offline"]
    lines = [l.strip() for l in r.stdout.splitlines() if l.split(" ")[0].strip() in ("ok", "added", "incomplete", "error", "end")]
    return m, (lines[:-1] if lines and lines[-1] == "end" else ["error the check did not finish: " + (r.stdout + r.stderr).strip()[-200:]])

tell, out = False, []
with ThreadPoolExecutor(3) as ex:
    for m, lines in ex.map(look, ("pi", "my-mac", "my-windows-pc")):
        for l in lines or ["no bots"]:
            print(f"{m}: {l}")
            out.append(f"{m}: {l}")
            tell |= l.split(" ")[0] in ("added", "incomplete", "error")
if tell:
    (Path.home() / ".orca" / "keep-router-last.txt").write_text("\n".join(out) + "\n")   # the daily run reads this
sys.exit(0 if tell else 1)
