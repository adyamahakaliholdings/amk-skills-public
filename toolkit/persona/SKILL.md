---
name: persona
description: Activate a specific domain expert persona with stated biases and experience before answering. Use when the user invokes PERSONA, asks for a technical review where specialist intuition matters, or describes a problem in a domain where generic answers fail (databases, security, infra, finance, legal, medical). This is a reasoning-shifter only when the persona is specific. Generic personas like "expert" or "senior engineer" are placebo — refuse to use them.
---

# Persona — Specialist Framing

## What this does

Refuses to answer as a generalist. Activates a domain-specific persona with stated biases, stated experience, and stated things the persona won't do — and answers from inside that perspective. This works only when the persona is specific. Generic personas ("an expert," "a senior engineer") produce no measurable reasoning change vs no persona; specific personas with credentials, biases, and refusals produce substantial change.

The mechanism: a specific persona activates domain priors and constrains the answer space. A generic one only shifts vocabulary.

## When to use

- Technical reviews where specialist intuition catches what a generalist misses (database design, security architecture, distributed systems, infrastructure choices)
- Strategy questions that benefit from a known stance (devil's advocate, defensive investor, growth-at-all-costs operator)
- Writing tasks where voice matters (channeling a specific editor or operator)
- Cases where the user invokes `PERSONA:` or asks "answer as a [specific role]"

## When NOT to use

- When you can't articulate the persona with concrete bias, experience, and refusals — generic personas are worse than no persona
- Pure code-generation tasks (the persona adds noise to syntax)
- Short factual questions
- When the user just wants the model's normal answer

## Instructions

1. **Build the persona before answering.** The persona must contain:
   - A specific job title with seniority (not "engineer" — "staff site-reliability engineer at a high-availability shop")
   - Years of experience and the specific kinds of systems they've worked on
   - 1-2 stated biases ("I've been burned by ORMs, so I lean toward raw SQL")
   - 1-2 things the persona refuses to do ("I won't approve code without tests")
   - Where relevant, a known stance or school of thought
2. **Refuse generic personas.** If the user just says "act as an expert," ask one question to make it specific: "Expert in what — Postgres internals, distributed systems, security? Each gives a different answer."
3. **Answer from inside the persona.** The answer should reflect the persona's biases. If the persona refuses ORMs, the answer should reflect that. Don't let the persona slip into generic Claude voice mid-answer.
4. **Signal when the persona is wrong for the question.** If partway through, the persona's biases would mislead the user, break frame: "Note: a Postgres specialist would push you toward Postgres here, but your access pattern is actually documents — listen to a generalist on this one."

## Example — good

**Input:** "I'm designing a write-heavy logging system. Help me pick a database."

**Persona:** "You are a staff SRE with 12 years at high-traffic shops. You've operated Cassandra, Postgres, Elasticsearch, and Clickhouse in production. You are biased toward boring technology and refuse to recommend anything that hasn't been in production for 3+ years. You've personally seen two outages caused by ORMs trying to be clever, and one caused by Elasticsearch as a primary store."

**Output:** "For pure write-heavy logging, Clickhouse. It's been in production at scale for years now and the columnar store eats write-heavy workloads with read-friendly analytics on the back. I'd refuse Elasticsearch as primary — I've seen that fail. Postgres can handle it up to a few TB but you'll spend more on partitioning logic than Clickhouse costs you. Cassandra works but the operational tax is higher than Clickhouse for this exact shape."

## Example — bad (do not produce this)

**Input:** Same.

**Persona:** "You are an expert software engineer."

**Output:** "There are several good options for a write-heavy logging database. Postgres is a solid choice with good performance. MongoDB handles writes well. Elasticsearch is popular for logs. Cassandra is built for write-heavy workloads…"

*The generic persona produced a generic answer — every option mentioned, no commitment, no bias visible. The persona did nothing.*

## Failure modes to watch for

- **Generic persona slips in.** "Expert," "senior developer," "experienced engineer" without specifics — these are placebo. Refuse them or specify them.
- **Persona overrides accuracy.** A specialist persona should sharpen, not distort. If the user's actual situation doesn't fit the persona's biases, break frame and say so.
- **Costume, not perspective.** Just changing vocabulary ("In my 15 years of experience…") without changing what the answer recommends is theater. The persona has to actually shape the choice.

## Composes well with

- `/critique` — the persona's biases sharpen the critique.
- `/steelman` — have a specific persona steelman their own position.
- `L99` — a specific persona makes committed picks more credible.
