# Runs on each computer. RULES = [(heading, text, words it must have)] is put in front by ensure.py.
# Prints one line per bot: ok | added | incomplete | error.
import os, shutil, tempfile, time
from pathlib import Path
root = Path(os.environ.get("KEEP_ROUTER_BOTS") or Path.home() / ".orca" / "bots")
for d in sorted(root.iterdir()) if root.is_dir() else []:
    p = d / "SOUL.md"
    try:
        if not (d / "bot.json").exists() or not p.exists():
            continue
        s = new = p.read_bytes().decode("utf-8")
        added, bad = [], []
        for head, text, need in RULES:
            if head in new:
                sec = new.split(head, 1)[1].split("\n## ", 1)[0]
                if not all(w in sec for w in need):
                    bad.append(head[3:])
                continue
            new = new.replace("\n## Never", "\n" + text + "\n## Never", 1) if "\n## Never" in new else new.rstrip() + "\n\n" + text
            added.append(head[3:])
        if added:
            keep = root.parent / "soul-before-router"
            keep.mkdir(exist_ok=True)
            shutil.copy2(p, keep / f"{d.name}-{time.strftime('%Y%m%d-%H%M%S')}.md")
            fd, tmp = tempfile.mkstemp(dir=d, prefix=".soul.")
            with os.fdopen(fd, "wb") as f:
                f.write(new.encode("utf-8"))
            shutil.copymode(p, tmp)
            os.replace(tmp, p)
            print("added", d.name, "(" + "; ".join(added) + ")")
        if bad:
            print("incomplete", d.name, "(" + "; ".join(bad) + ")")
        if not added and not bad:
            print("ok", d.name)
    except Exception as e:
        print("error", d.name, type(e).__name__)
print("end")
