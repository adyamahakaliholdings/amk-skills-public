#!/usr/bin/env bash
# Fetch one skill (folder or file) from an audited, pinned commit.
# Usage: fetch_skill.sh REPO_KEY PATH [MORE_PATHS...]
# Prints the local directory that now holds the requested paths.
set -euo pipefail
key="${1:?repo key}"; shift
[ "$#" -ge 1 ] || { echo "need at least one path" >&2; exit 2; }
case "$key" in
  cre)    repo="ahacker-1/cre-agent-skills";                sha="a9a4e2936a5d55f548544c2677c4876fd7cb6b36"; set -- "$@" "knowledge" ;;
  finsvc) repo="anthropics/financial-services";             sha="60565064557ca77b12f62aa7877f365d111c129d" ;;
  cold)   repo="growthenginenowoslawski/coldoutboundskills"; sha="25c5d85fbb5dd3efec97b0ca457cbbc286547476" ;;
  mkt)    repo="coreyhaines31/marketingskills";             sha="1f837447b20bb6f0e72d87b80ece1c221c362c7d" ;;
  n8n)    repo="czlonkowski/n8n-skills";                    sha="e037563e101749e630e6688d121d04529fe6ee7b" ;;
  lib)    repo="alirezarezvani/claude-skills";              sha="9ca476d8401f8750f92f4a7b31ec68efaa61ab02" ;;
  ecc)    repo="affaan-m/everything-claude-code";            sha="d2ef2680594f9a17526a6e1a2e18b3d242c5d17b" ;;
  *) echo "unknown repo key: $key" >&2; exit 2 ;;
esac
dest="${SKILL_BRAIN_CACHE:-/tmp/skill-brain}/$key"
mkdir -p "$dest"; cd "$dest"
if [ ! -d .git ]; then
  git init -q
  git remote add origin "https://github.com/$repo.git"
  git config extensions.partialClone origin
  git config remote.origin.promisor true
  git config remote.origin.partialclonefilter blob:none
  git sparse-checkout init --no-cone
  git sparse-checkout set "/LICENSE" "/NOTICE"
fi
for p in "$@"; do git sparse-checkout add "/${p#/}"; done
git fetch -q --depth 1 --filter=blob:none origin "$sha"
git checkout -q FETCH_HEAD
[ "$(git rev-parse HEAD)" = "$sha" ] || { echo "commit mismatch" >&2; exit 3; }
echo "$dest"
