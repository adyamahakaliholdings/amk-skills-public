#!/usr/bin/env python3
"""Live, read-only screen of what the the director bot and the machines are doing. Uses no AI. `--once` prints one screen."""
import re, sqlite3, sys, textwrap, time
from pathlib import Path
DB = Path.home() / ".agent_mesh" / "mesh.db"
NAME = {"<pi-host>": "Pi", "my-mac": "Mac", "my-windows-pc": "Windows PC"}

def clean(s, n):
    s = re.sub(r"\x1b\[[0-9;?]*[A-Za-z]|[\x00-\x1f\x7f]", " ", s or "")
    s = re.sub(r"\b(sk-|ghp_|gho_|github_pat_|xox\w-|hc-ping\.com/)[-\w]{8,}", "[hidden]", s)
    s = re.sub(r"^(\s*\[[^\]]*\])+", "", s)
    return textwrap.shorten(s, n, placeholder="...")

def ago(t):
    m = int((time.time() - (t or time.time())) / 60)
    return "just now" if m < 1 else f"{m} min" if m < 60 else f"{m // 60} h {m % 60} min"

def rows(con, where, *a):
    return con.execute("SELECT description d, status s, assigned_to m, claimed_at c, done_at e, created_at t, log l FROM tasks WHERE " + where, a).fetchall()

def screen():
    con = sqlite3.connect(f"file:{DB}?mode=ro", uri=True, timeout=3)
    con.row_factory = sqlite3.Row
    try:
        run = rows(con, "status IN ('running','claimed') ORDER BY claimed_at")
        wait = rows(con, "status='pending' ORDER BY priority, created_at LIMIT 6")
        done = rows(con, "status IN ('done','failed','cancelled') AND description NOT LIKE 'SHELL:%' ORDER BY done_at DESC LIMIT 8")
    finally:
        con.close()
    out = ["PI DIRECTOR, LIVE   " + time.strftime("%I:%M:%S %p").lstrip("0") + "   (view only, typing here does nothing)", "", f"WORKING NOW ({len(run)})"]
    for r in run:
        out.append(f"  {NAME.get(r['m'], r['m'])}, started {ago(r['c'])} ago: {clean(r['d'], 110)}")
        out += ["      " + clean(l, 100) for l in (r["l"] or "").strip().splitlines()[-5:]]
    out += ["  Nothing right now."] if not run else []
    out += ["", f"WAITING ({len(wait)})"] + ([f"  {clean(r['d'], 110)}" for r in wait] or ["  Nothing."])
    out += ["", "FINISHED LAST"] + [f"  {r['s']:<9} {ago(r['e'])} ago, {NAME.get(r['m'], r['m'])}: {clean(r['d'], 90)}" for r in done]
    return "\n".join(out)

if __name__ == "__main__":
    while True:
        try:
            s = screen()
        except sqlite3.Error as e:
            s = f"Cannot read the job list right now ({e}). Trying again."
        if "--once" in sys.argv:
            print(s); break
        sys.stdout.write("\x1b[H\x1b[2J" + s + "\n"); sys.stdout.flush()
        time.sleep(4)
