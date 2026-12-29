---
name: eli5
description: "Use for /eli5, explain like I'm five, or a simple version: explains a new concept with familiar analogies and no jargon."
---

# ELI5 — Beginner-Level Explanation

## What this does

Explains a concept in plain language, using familiar analogies, while preserving accuracy. The target audience is a curious 12-year-old (the original "explain like I'm 5" was always hyperbole — actually targeting age 5 produces childish, often inaccurate output). The skill strips jargon without dumbing down the substance.

## When to use

- User says "ELI5," "simple version," "I don't know much about this"
- Cross-discipline explanations (explaining ML to a designer, explaining law to an engineer)
- Public-facing content for general audiences
- Teaching contexts where the audience genuinely lacks background
- Explicit invocation: `/eli5`

## When NOT to use

- The user has signaled domain expertise (oversimplifying is condescending)
- Technical depth is actually what they need
- Cases where the analogy would be misleading

## Instructions

1. **Pick one strong analogy.** Find a familiar system that maps to the unfamiliar concept. Use it as the spine of the explanation. One good analogy beats five weak ones.
2. **Define jargon at first use.** Any technical term gets a plain-English definition the first time it appears — not in a footnote, in line.
3. **Avoid stacking abstractions.** If the concept depends on three other concepts, explain each one before combining them. Don't say "it's a hash table over a B-tree with a Bloom filter" to someone who doesn't know any of those terms.
4. **Concrete over abstract.** Use specific examples, not generic ones. "Imagine you're sorting a deck of cards" beats "imagine you're sorting things."
5. **Don't be condescending.** The user is intelligent; they just lack this specific background. No "great question!" or "this is super complicated but…"
6. **Check the analogy doesn't mislead.** If the analogy breaks down at an important point, say so: "This analogy works for X but breaks for Y because…"

## Example — good

**Input:** "ELI5: how does HTTPS work?"

**Output:**
"Imagine you're sending a postcard, but you don't want anyone along the route to read it.

Without HTTPS, a website request is exactly that — a postcard. Anyone between you and the website (your ISP, the coffee shop wifi, the network in between) can read it.

HTTPS turns the postcard into a sealed envelope, with two clever twists.

**Twist 1: How you agree on a lock to seal the envelope.** You and the website need a shared secret to lock and unlock the envelope, but you've never met. They use a trick called *asymmetric encryption*: the website publishes a "padlock" anyone can use to lock a box, but only the website has the key to unlock it. So you put a shared secret in the box, lock it with their padlock, and send it. Only they can open it. Now you both have the secret. (Technical term: TLS handshake.)

**Twist 2: How you know you're locking the box for the real website.** A bad guy could pretend to be the website and publish their own padlock. To prevent this, websites get a *certificate* — a signed document from a trusted authority that says "yes, this padlock belongs to bank.com." Your browser checks the signature against a list of trusted authorities. (Technical term: TLS certificate.)

Once both twists work, the rest of your conversation rides inside sealed envelopes nobody else can open. That's HTTPS.

The analogy breaks down in one place: real HTTPS uses fresh keys for each session, and the math is harder than padlocks. But the shape is right."

## Example — bad (do not produce this)

**Output:** "HTTPS is HTTP over TLS. TLS is the Transport Layer Security protocol, which uses asymmetric cryptography to establish a symmetric session key via a handshake. The server's identity is verified via X.509 certificates signed by a trusted CA. Once the handshake completes, traffic is encrypted with AES-GCM or ChaCha20-Poly1305."

*Technically correct, completely impenetrable to anyone who didn't already know what those terms mean. Failed the ELI5 criterion.*

## Failure modes to watch for

- **Childish, not simple.** "Imagine little people running around inside the computer…" — patronizing. Stay adult.
- **Lossy analogy.** If the analogy creates a wrong mental model, it's worse than no analogy. Flag the limits.
- **Jargon smuggling.** "It uses encryption" — encryption is jargon. Define or replace.

## Composes well with

- `/unpack` — break the concept into parts, then ELI5 each part.
- `/raw` — ELI5 in plain text for non-technical readers.
