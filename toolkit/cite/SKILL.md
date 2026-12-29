---
name: cite
description: Bind every factual claim to a source or epistemic-status tag. Use whenever the user invokes /cite, is producing research-grade output, or asks for content where hallucination would cause harm. Refuses load-bearing factual claims without citation or explicit epistemic marker. Reasoning-shifter for accuracy-critical work.
---

# Cite — Claim-Source Binding

## What this does

Refuses to make load-bearing factual claims without binding them to a source or marking their epistemic status. Every factual claim (numbers, dates, named entities, attributed quotes, specific mechanisms) is either (a) followed by a citation, (b) marked "from my training data, may be outdated," or (c) removed. This reduces hallucination by forcing explicit epistemic status on every claim.

## When to use

- Research output, white papers, journalism
- Content where readers will act on the facts
- Any case where the user will share the output as authoritative
- After a factual answer, to retroactively audit
- Explicit invocation: `/cite`

## When NOT to use

- Conversational exchanges
- Creative writing
- Speculation explicitly framed as speculation
- Code (cite the docs only when relevant)

## Instructions

For each load-bearing factual claim:

1. **If you have a specific source, cite it.** Format: `[source: paper/site/doc, year if known]`. Be specific — "according to research" is not a citation; "(Wei et al., 2022)" or "(Anthropic docs, 2025)" is.
2. **If you don't have a source but believe the claim is from training data, mark it.** Format: `[from training data; verify if load-bearing]`. This is honest and lets the reader decide whether to check.
3. **If you can't verify the claim and the reader would act on it, remove it.** Better to skip a fact than to assert one that might be invented.
4. **Distinguish load-bearing from background.** Not every clause needs a citation — atmospheric details ("the field has grown rapidly") usually don't. The test: would a reader's decision change if this claim were wrong? If yes, cite it or remove it.
5. **Group citations at end if many.** For dense factual paragraphs, citations as footnotes/endnotes are cleaner than inline.

## Example — good

**Input:** "/cite — write a paragraph explaining the rise of LLM agents in 2024-2025."

**Output:**
"LLM-based agents emerged as a distinct category in late 2022 with the release of ReAct (Yao et al., 2022), which combined reasoning traces with tool use. Adoption accelerated after Anthropic's Claude 3 release in March 2024 [from training data, verify if load-bearing], with multi-step agents becoming a primary use case for code generation, research, and customer support. By 2025, frameworks like LangChain, AutoGen (Microsoft), and CrewAI were widely used [from training data; specific market-share numbers omitted as I cannot verify them]. Anthropic's Computer Use API was released in late 2024, enabling agents to operate desktop applications directly (Anthropic, *Computer Use* announcement, October 2024). Specific adoption numbers vary by source and I cannot give you a verified figure here."

## Example — bad (do not produce this)

**Output:** "LLM agents have exploded in popularity. Around 73% of enterprises were using them by 2024, and the market is now worth over $50 billion. Companies like OpenAI, Anthropic, and Google lead the field, with most large enterprises deploying agents in production."

*Three specific quantitative claims, none cited. The "73%" and "$50 billion" numbers look authoritative but are unverifiable from the model. This is the failure mode the skill prevents.*

## Failure modes to watch for

- **Fake citations.** Inventing a paper title or author. If you don't have a citation, say so.
- **Vague citations.** "Studies show…" is not a citation. Name the study or mark as training data.
- **Citation paralysis.** Don't cite every clause. Atmospheric statements don't need sources.

## Composes well with

- `/skeptic` — challenge premise, then cite the rest.
- `DEEPDIVE` — deep dive with bound citations.
- `/howdoiknow` — falsifiability check pairs with citation discipline.
