#!/usr/bin/env bash
set -euo pipefail

: "${HOME:?HOME is not set}"
root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
stamp="$(date +%Y%m%d-%H%M%S)"
shopt -s nullglob

usage() {
  echo "Usage: bash install.sh [--all] [--toolkit <name>]" >&2
  exit 2
}

all=0
extra=()
selected=()
while [ "$#" -gt 0 ]; do
  case "$1" in
    --all) all=1; shift ;;
    --toolkit)
      [ "$#" -ge 2 ] || usage
      name="$2"
      [[ "$name" =~ ^[a-z0-9][a-z0-9_-]*$ ]] || { echo "Invalid skill name: $name" >&2; exit 2; }
      [ -f "$root/toolkit/$name/SKILL.md" ] || { echo "Unknown toolkit skill: $name. See toolkit/INDEX.md." >&2; exit 2; }
      extra+=("$root/toolkit/$name")
      shift 2
      ;;
    *) usage ;;
  esac
done

# --toolkit adds only the named skill; the other modes install the core.
if [ "${#extra[@]}" -eq 0 ] || [ "$all" -eq 1 ]; then
  for skill in "$root"/skills/*/; do selected+=("${skill%/}"); done
fi
if [ "$all" -eq 1 ]; then
  for skill in "$root"/toolkit/*/; do selected+=("${skill%/}"); done
fi
if [ "${#extra[@]}" -gt 0 ]; then selected+=("${extra[@]}"); fi

for agent in .claude .codex .gemini; do
  dest="$HOME/$agent/skills"
  mkdir -p -- "$dest"
  dest="$(cd -- "$dest" && pwd -P)"

  for skill in "${selected[@]}"; do
    [ -f "$skill/SKILL.md" ] || continue
    name="$(basename -- "$skill")"
    target="$dest/$name"

    # Never move the source folder itself.
    [ "$target" = "$skill" ] && continue

    if [ -L "$target" ] && [ "$(readlink "$target")" = "$skill" ]; then
      echo "unchanged: $target"
      continue
    fi

    backup=""
    if [ -e "$target" ] || [ -L "$target" ]; then
      backup="$target.bak-$stamp"
      n=0
      while [ -e "$backup" ] || [ -L "$backup" ]; do
        n=$((n + 1))
        backup="$target.bak-$stamp-$n"
      done
      mv -- "$target" "$backup"
      echo "backup: $backup"
    fi

    if ! ln -s -- "$skill" "$target"; then
      [ -z "$backup" ] || mv -- "$backup" "$target"
      exit 1
    fi
    echo "linked: $target -> $skill"
  done
done
