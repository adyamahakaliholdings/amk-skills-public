# runs on the Mac, inside ~/work
cd ~/work || exit 1
[ -z "$(git ls-files -u)" ] && [ ! -e .git/MERGE_HEAD ] && [ ! -d .git/rebase-merge ] && [ ! -d .git/rebase-apply ] || { echo "STUCK: unfinished merge"; exit 3; }
[ "$(git branch --show-current)" = master ] || { echo "STUCK: not on master"; exit 3; }
git fetch -q || { echo "STUCK: cannot reach GitHub"; exit 3; }
L=$(git diff --name-only --diff-filter=M HEAD)
F=$(echo "$L" | grep -E '\.(md|csv|jsonl?|txt)$' | grep -v '^\.claude/')
echo "LEFT: $(echo "$L" | grep -vxF "${F:-none}" | tr '\n' ' ')"
[ -n "$F" ] || { echo "NOTHING to save"; exit 0; }
cat > /tmp/mac-save-keys.py <<'PY'
import re,sys,subprocess
KEY=re.compile(r"(sk|rk|whsec)_(live|test)_\w{8,}|sk-[\w-]{20,}|gh[pousr]_\w{20,}|github_pat_\w{20,}|AKIA[0-9A-Z]{16}|AIza[\w-]{30,}|xox[abp]-[\w-]{10,}|-----BEGIN [A-Z ]*PRIVATE|eyJ[\w-]{20,}\.|[a-z+]+://[^ /:]+:[^ /@]+@|\bre_\w{16,}|\bcfut_\w{16,}",re.I)
NAMED=re.compile(r"(password|passwd|passcode|passphrase|secret|api[_ -]?key|token|bearer|credential)s?[\"'`*]*\s*(?:[:=]|\bis\b|\s)\s*[\"'`*]*([^\s\"'`]{6,})",re.I)
def bad(line):
    if KEY.search(line): return True
    for m in NAMED.finditer(line):
        v=m[2].strip(".,;)")
        if len(v)>=6 and re.search(r"\d",v) and re.search(r"[A-Za-z]",v) and not re.fullmatch(r"[\w-]*\d{4}-\d\d-\d\d[\w-]*",v): return True
        if re.search(r"[:=]",m[0][len(m[1]):len(m[0])-len(m[2])]) and len(v)>=16 and re.fullmatch(r"[\w+/=-]+",v): return True
    return False
for f in sys.stdin.read().splitlines():
    d=subprocess.run(["git","diff","HEAD","--",f],capture_output=True).stdout.decode("utf-8","replace")
    if any(bad(l[1:]) for l in d.splitlines() if l.startswith("+") and not l.startswith("+++")): print(f,end=" ")
PY
BAD=$(echo "$F" | python3 /tmp/mac-save-keys.py) || { echo "STUCK: the key check failed, nothing saved"; exit 3; }
[ -z "$BAD" ] || { echo "KEY-LIKE text, nothing saved:$BAD"; exit 2; }
[ "$1" = check ] && { echo "WOULD SAVE:"; echo "$F"; exit 0; }
echo "$F" | git commit -q -m "Save the Mac's own notes and list edits" --pathspec-from-file=- || exit 1
if [ "$(git rev-list --count HEAD..origin/master)" != 0 ]; then
  git merge -q --no-edit origin/master >/dev/null 2>&1 || { git merge --abort 2>/dev/null; echo "CLASH with GitHub: saved on the Mac only"; exit 4; }
fi
git push -q origin HEAD:master && echo "SAVED $(echo "$F" | wc -l | tr -d ' ') files: $(echo $F)"
