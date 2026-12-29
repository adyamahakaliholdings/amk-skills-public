# amk-skills

**Start with big-three. It picks the right tool for you. The rest is a toolbox your agent opens only when it needs something.**

A skill is a short instruction sheet for your agent (your coding helper). The big three help you decide, plan, and check. Your agent picks the tools it needs to do the work.

## For you (humans): the big-three toolkit.

| When | Use | Copy this prompt |
|---|---|---|
| **Decide what to do.** Ask three expert guides (pstack, Matt Pocock, and Addy Osmani) and blend their answers into one plan. | [`big-three`](skills/big-three/SKILL.md) | `Use big-three to plan my idea. Explain the plan in simple words. Do not build yet.` |
| **Build the whole thing.** Write down what "done" means, build it, and check it. | [`big-three-loop`](skills/big-three-loop/SKILL.md) | `Use big-three-loop to build my idea. Work on a branch, open a draft pull request, and show me the preview. Do not merge.` |
| **Check finished work.** See what passed, what failed, and the proof. | [`big-three-review`](skills/big-three-review/SKILL.md) | `Use big-three-review to check this finished change. Show me a pass/fail table with proof.` |

### Beginner guides

- [How real development works](docs/how-real-development-works.md): plan, save small steps, check, preview, then share. Copy: `Plan this first, work on a branch, run the checks, and show me a preview before anything goes live.`
- [Skills Dojo](docs/skills-dojo.md): a small practice room for learning these steps. Copy: `Use big-three to help me practice with a tiny to-do list app. Explain each step like I am five.`
- [Goal Card playbook](docs/goal-card-playbook.md): a short recipe that tells your agent when a job is finished. Copy: `Use big-three to turn my idea into a Goal Card with four checks we can mark pass or fail.`

### Starter kit

Your agent has these tools ready to go. Tell it what you need in plain words, and it opens the right one. You do not need to learn their names.

| When you want to... | Copy this prompt | What your agent may use |
|---|---|---|
| Understand something | `I do not understand. Explain this like I am five.` | `eli5`, `how`, `why`, `bro`, `wait-what` |
| Decide and plan | `Use big-three to ask me what I want, then split the job into small steps.` | `grill-me`, `interview-me`, `to-spec`, `planning-and-task-breakdown`, `checklist`, `premortem`, `goal-card-loop` |
| Build and save | `Build this in small steps on a branch and open a draft pull request.` | `incremental-implementation`, `git-workflow-and-versioning`, `pr` |
| Test or fix | `Something is broken. Find out why, fix it, and show me a test that proves it.` | `tdd`, `test-driven-development`, `diagnosing-bugs`, `debugging-and-error-recovery` |
| Check before sharing | `Is this safe and ready? Show me a preview and what else this change could break.` | `code-review-and-quality`, `blast-radius`, `shipping-and-launch`, `security-and-hardening` |
| Learn from a job | `What went wrong this time, and how can we stop it from happening again?` | `retro`, `correct` |
| Make or check a helper bot | `Help me make a helper bot, or check the one I already use. Ask me a few simple questions first.` | `bot-builder` |

## Install

macOS and Linux:

```sh
git clone https://github.com/adyamahakaliholdings/amk-skills-public.git "$HOME/amk-skills"
cd "$HOME/amk-skills"
bash install.sh
```

Windows (PowerShell):

```powershell
git clone https://github.com/adyamahakaliholdings/amk-skills-public.git "$env:USERPROFILE\amk-skills"
cd "$env:USERPROFILE\amk-skills"
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1
```

Agents read every installed skill's short description on every turn, so installing fewer skills leaves more room in their short-term memory. The default install adds only the big three and the starting tools in `skills/`.

The installer links skills into the skills folders for Claude, Codex, and Gemini under your home folder. Existing skills are saved as backups. Keep the clone where it is, because the links point to it. To update, run `git pull --ff-only`.

## For your agent: the toolbox.

**You do not need to read or learn any of these.** Your agent opens them on its own when big-three points to one. Like a cook reaching into a drawer: you order the meal, and the cook picks the spoon.

- **Installed by default:** the three guides in `skills/` that big-three asks (`poteto-help`, `ask-matt`, `using-agent-skills`), plus the starter-kit skills above.
- **Not installed by default:** the rest live in `toolkit/`. Your agent looks in [`toolkit/INDEX.md`](toolkit/INDEX.md) and loads only the skill it needs.

Your agent can add tools from the cloned folder:

```sh
bash install.sh --toolkit <name>   # add one skill listed in toolkit/INDEX.md
bash install.sh --all              # add every skill (not recommended for daily use)
```

On Windows, use `.\install.ps1 -Toolkit <name>` or `.\install.ps1 -All`.

## Maintainers

```sh
node scripts/skills-index.mjs . --write   # refresh skills-index.json after changing skills
bash tests/test-install.sh               # check the installer
```

## Licenses

The author's own skills are under the MIT [LICENSE](LICENSE). Skills from other people keep their own licenses, listed in [THIRD_PARTY_NOTICES](THIRD_PARTY_NOTICES).
