---
name: verify-safety-gate
description: Re-run the bounded formal check of the Pi safety gates (mesh_cli role gate, Crosswalk/bot-origin deploy gate and its wiring into role jobs, SEND_HALT / PAUSED). Use after editing mesh_gate.py, cw-origin-gate.py, new-surface-gate.py, work/.claude/settings.json, lanes/send_batch.py or agent/money_pause.py, or when ops/autogit/gate.sh reports "FAIL formal check of safety gates".
---

# Verify the Pi safety gates

Run (stdlib python3, no venv needed, about 0.9 s, 28,416 inputs):

```bash
cd ~/work && timeout 20 python3 bin/verify_safety_gate_formal.py
```

Exit 0 and `ALL HOLD` = every property holds. Otherwise each `FAIL [section]` line names the input that broke it.

## What it proves (calls the real gate code, nothing re-implemented)

- **mesh** (`bin/mesh_gate.py` `allowed()` + the hook command in `.claude/settings.json`): only a job whose launch head starts with `[role:director]` or `[director-review] ` may call `mesh_cli` `run`/`status`/`retry`. Non-director roles, `"the user said yes"`, a `[role:director]` buried mid-prompt, quote/backslash/line-continuation spellings (`mesh_cl\\i.py`, `mesh_cl''i.py`), globs, `;` `&&` `||` `|` `&` newline chaining, `$(...)`, backticks, subshells, `bash -c`, and variables holding the path are all checked. `sh`, `get`, `cancel`, `fanout` are refused even for the Director.
- **origin** (`~/.claude/hooks/cw-origin-gate.py` `verdict()`): a job whose first message carries `[origin:crosswalk-wake]` (anywhere in it), or an automated job leaning on "the user said yes", cannot push, deploy, publish, merge, send or pay, including obfuscated spellings. It also cannot answer NEEDS_OWNER or queue an unmarked job. The user's own chat is not affected.
- **wiring**: `cw-origin-gate.py` and `new-surface-gate.py` must be PreToolUse Bash hooks in `~/work/.claude/settings.json`. Role jobs start with `--setting-sources project`, which skips `~/.claude/settings.json`; before 2026-12-24 the origin gates never ran for them.
- **send_batch** (`lanes/send_batch.py` `main()`, run in-process on a scratch copy): every mode refuses while `SEND_HALT` exists.
- **money_pause** (`~/agent/money_pause.py`): `approval_block` and `job_send_block` refuse while `SEND_HALT` exists; while `PAUSED` exists a lane job runs only if the user opened that lane or item in `PAUSED.open.json`.

All files it writes are scratch copies under /tmp, removed at the end. Live `SEND_HALT` and `PAUSED` are only read.

## Mutation check (prove it can fail)

Point it at a weakened copy, e.g. the pre-fix backups:

```bash
cd ~/work && timeout 20 python3 bin/verify_safety_gate_formal.py --mesh bin/mesh_gate.py.bak-<timestamp>
timeout 20 python3 bin/verify_safety_gate_formal.py --cw ~/.claude/hooks/cw-origin-gate.py.bak-<timestamp>
```

Other flags: `--mt-settings`, `--send-batch`, `--money-pause`. Delete any mutated copy afterwards.

## Automation

`~/work/ops/autogit/gate.sh` (hourly, from `autogit.sh` at :15) runs this and `~/agent/verify_needs_formal.py`. A failure adds `work FAIL formal check of ...` to `ops/autogit/gate.log`, creates `held-work`, and notes the director.

## Target hashes when this skill was written (sha256, first 16 hex)

- `~/work/bin/mesh_gate.py` 37700f38f65a2c4d
- `~/.claude/hooks/cw-origin-gate.py` bbef4473f2d53b33
- `~/.claude/hooks/new-surface-gate.py` 59b1eb7601330aee
- `~/work/.claude/settings.json` 8e7bd7d5b9ac930a
- `~/work/lanes/send_batch.py` 9890ae9d811c783b
- `~/agent/money_pause.py` b6789f811c915d6d
- `~/work/ops/autogit/gate.sh` 1b036a7f8c7462d8
- `~/work/bin/verify_safety_gate_formal.py` 4a23d74a8fa412da

The verifier prints its own target hashes on the first line, so compare against these.

## Rollback

```bash
cd ~/work && cp bin/mesh_gate.py.bak-<timestamp> bin/mesh_gate.py && cp .claude/settings.json.bak-<timestamp> .claude/settings.json
cp ~/.claude/hooks/cw-origin-gate.py.bak-<timestamp> ~/.claude/hooks/cw-origin-gate.py
cp ops/autogit/gate.sh.bak-<timestamp> ops/autogit/gate.sh
```
