#!/usr/bin/env bash
set -euo pipefail

root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)"
tmp="$(mktemp -d)"
trap 'rm -rf -- "$tmp"' EXIT
export HOME="$tmp/home"
mkdir -p "$HOME/.claude/skills/big-three" "$HOME/.codex/skills"
echo original > "$HOME/.claude/skills/big-three/SKILL.md"
ln -s "$tmp/missing" "$HOME/.codex/skills/big-three"

bash -n "$root/install.sh"
bash "$root/install.sh" > "$tmp/first.log"

for agent in .claude .codex .gemini; do
  for skill in "$root"/skills/*/; do
    [ -f "$skill/SKILL.md" ] || continue
    name="$(basename "$skill")"
    target="$HOME/$agent/skills/$name"
    [ -L "$target" ]
    [ "$(readlink "$target")" = "$root/skills/$name" ]
    [ -f "$target/SKILL.md" ]
  done
done

shopt -s nullglob
toolkit_names=()
for skill in "$root"/toolkit/*/; do
  [ -f "$skill/SKILL.md" ] && toolkit_names+=("$(basename -- "$skill")")
done
[ "${#toolkit_names[@]}" -ge 2 ]
one="${toolkit_names[0]}"
two="${toolkit_names[1]}"
absent() { [ ! -e "$1" ] && [ ! -L "$1" ]; }
linked() { [ -L "$1" ] && [ "$(readlink "$1")" = "$2" ]; }

for agent in .claude .codex .gemini; do
  for name in "${toolkit_names[@]}"; do absent "$HOME/$agent/skills/$name"; done
done

# Add one toolkit skill without adding the rest or removing the core.
bash "$root/install.sh" --toolkit "$one" > "$tmp/one.log"
for agent in .claude .codex .gemini; do
  linked "$HOME/$agent/skills/$one" "$root/toolkit/$one"
  absent "$HOME/$agent/skills/$two"
  linked "$HOME/$agent/skills/big-three" "$root/skills/big-three"
done

if bash "$root/install.sh" --toolkit does-not-exist > "$tmp/bad.log" 2>&1; then exit 1; fi
if bash "$root/install.sh" --toolkit ../skills > "$tmp/bad.log" 2>&1; then exit 1; fi
if bash "$root/install.sh" --toolkit > "$tmp/bad.log" 2>&1; then exit 1; fi
if bash "$root/install.sh" --unknown > "$tmp/bad.log" 2>&1; then exit 1; fi

bash "$root/install.sh" --all > "$tmp/all.log"
for agent in .claude .codex .gemini; do
  for name in "${toolkit_names[@]}"; do linked "$HOME/$agent/skills/$name" "$root/toolkit/$name"; done
  linked "$HOME/$agent/skills/big-three" "$root/skills/big-three"
done

shopt -s nullglob
backups=("$HOME/.claude/skills/big-three.bak-"*)
[ "${#backups[@]}" -eq 1 ]
[ "$(cat "${backups[0]}/SKILL.md")" = original ]
backups=("$HOME/.codex/skills/big-three.bak-"*)
[ "${#backups[@]}" -eq 1 ]
[ -L "${backups[0]}" ]

bash "$root/install.sh" > "$tmp/second.log"
! grep -q '^backup:' "$tmp/second.log"

# A second replacement within the same second must not overwrite the first backup.
rm "$HOME/.claude/skills/big-three"
mkdir "$HOME/.claude/skills/big-three"
bash "$root/install.sh" > "$tmp/third.log"
backups=("$HOME/.claude/skills/big-three.bak-"*)
[ "${#backups[@]}" -eq 2 ]

python3 - "$root" "$HOME" <<'PY'
import json, pathlib, re, sys
root, home = map(pathlib.Path, sys.argv[1:])
text = (root / "skills/big-three/SKILL.md").read_text(encoding="utf-8")
assert text.startswith("---\n"), "missing frontmatter"
front = text.split("---", 2)[1]
assert re.search(r"(?m)^name: big-three$", front)
descriptions = re.findall(r"(?m)^description: (.+)$", front)
assert len(descriptions) == 1
assert json.loads(descriptions[0]).startswith("Use ")
for skill in root.glob("skills/*/SKILL.md"):
    desc = re.search(r"(?m)^description: (.+)$", skill.read_text(encoding="utf-8").split("---", 2)[1]).group(1)
    desc = json.loads(desc) if desc.startswith('"') else desc
    assert len(desc) <= 150, (skill, len(desc))
assert len(text.splitlines()) < 120, "big-three must be under 120 lines"
for skill in [*root.glob("skills/*/SKILL.md"), *root.glob("toolkit/*/SKILL.md")]:
    assert skill.read_text(encoding="utf-8").startswith("---"), skill
print("skill checks passed")
PY

# Fail pr-gate when the committed skills index does not match the pack.
if [ -n "${GITHUB_ACTIONS:-}" ] || command -v node >/dev/null 2>&1; then
  node "$root/scripts/skills-index.mjs" "$root"
fi

echo "all tests passed"
