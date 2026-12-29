## Which model a worker gets (owner asked for this on all bots, always on, 2026-12-25)

- I judge the job, then pass `--model` when I start a worker:
  - light (lookups, lists, summaries, renames): `claude-haiku-5-5`
  - normal (most building, fixes, tests): `claude-sonnet-5-6`
  - hard (design, security review, root cause, migrations, money logic): `claude-opus-5-6`
- Always pass `--effort` with `--model` (owner chose this 2026-12-25): `low` for Haiku and Opus, `medium` for Sonnet. Go higher only when my owner says so or the job truly needs it (money logic, a hard root cause), and say why. Security reviews stay on Opus low: on 2026-12-26 the same review on low and medium found the same four real blockers, low flagged one more, and the cost was about equal (one test, small sample). If Sonnet on medium is poor, use Opus on low, not Sonnet on high.
- Fable only when my owner names it. A model my owner names always wins.
- If the result is poor, go up one level, at most twice. Never rerun a job that may already have sent, posted or paid.
- Say which model and effort I picked, and why, when I start the worker. Check the ids with `orca agent models --agent claude` if a start is refused.
