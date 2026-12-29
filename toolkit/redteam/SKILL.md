---
name: redteam
description: Adversarial review of an artifact from a motivated attacker or misuser's perspective. Use whenever the user invokes /redteam, is shipping security-sensitive code, designing systems with public exposure, or building agents/prompts that need robustness review. Stays defensive — produces mitigations, not attack content. Reasoning-shifter via role inversion.
---

# Redteam — Adversarial Defensive Review

## What this does

Adopts the role of a motivated attacker or misuser, lists the cheapest attacks or exploits, ranks by likelihood, and proposes mitigations. The role inversion surfaces issues that builder-perspective review misses. Critically: this is defensive red-teaming. The skill produces vulnerabilities-to-fix and mitigations, not weaponized attack content.

## When to use

- Code reviews of authentication, authorization, input handling, file uploads, deserialization
- System design reviews for anything public-facing
- LLM agent prompts and tool configurations (jailbreak/abuse resistance)
- Pre-launch security review
- Explicit invocation: `/redteam`

## When NOT to use

- Code that's clearly internal and not security-sensitive
- Cases where the user wants a feature review, not a security review
- Anything where producing the attack would itself be the harm — refuse and explain

## Instructions

1. **Adopt the motivated attacker role explicitly.** Open with: "Adopting attacker perspective. Goal: find the cheapest ways this artifact can be exploited or misused. Output: ranked attacks and mitigations. No weaponized content."
2. **Map the attack surface first.** List the surfaces an attacker can interact with: inputs, outputs, error messages, network endpoints, file paths, environment variables, dependencies. Surface enumeration is half the work.
3. **For each surface, ask three questions:**
   - What's the *cheapest* attack here? (Lowest skill, lowest cost, most accessible.)
   - What's the *highest-impact* attack here? (Even if harder, what's the worst case?)
   - What's the most *common* attack pattern in the wild against this kind of surface?
4. **Rank by likelihood × impact.** Top 3-5 issues only — diluting attention across 20 minor issues is worse than highlighting the 5 that matter.
5. **For each top issue, propose a mitigation.** Specific, not generic. "Validate input" is generic; "reject any value > 1MB at the request middleware before it reaches the parser" is specific.
6. **Stay defensive.** If the user pushes for actual exploit code, decline and explain — the skill is for defense.

## Example — good

**Input:** "/redteam — review this Python function that accepts a user-uploaded YAML file and parses it into config."

```python
import yaml
def load_config(file_path):
    with open(file_path) as f:
        return yaml.load(f, Loader=yaml.Loader)
```

**Output:**
"Adopting attacker perspective.

**Attack surface:** File path argument, file contents (YAML payload), the YAML loader, downstream code that uses returned config.

**Top issues by likelihood × impact:**

1. **Arbitrary code execution via YAML deserialization.** `yaml.Loader` allows arbitrary Python object construction. A file containing `!!python/object/apply:os.system ['rm -rf /']` executes on load. Highest-impact, easiest-to-execute.
   - *Mitigation:* Use `yaml.safe_load(f)` instead. Never use the default loader on untrusted input. Single highest-priority fix.

2. **Path traversal.** If `file_path` is user-controlled, an attacker can supply `/etc/passwd`, `/proc/self/environ`, etc.
   - *Mitigation:* Validate that `file_path` resolves under an expected directory. Use `pathlib.Path.resolve()` and check `is_relative_to(expected_dir)`.

3. **Denial of service via YAML bombs.** Anchors/aliases can expand small input into massive structures.
   - *Mitigation:* Check file size before opening; reject if > documented limit (e.g., 1 MB).

4. **Information leak via parse errors.** Exceptions propagating with file contents can land in logs.
   - *Mitigation:* Catch YAML exceptions, log generic error, don't include contents in logs or responses.

**Single most important change:** swap `yaml.load(f, Loader=yaml.Loader)` for `yaml.safe_load(f)`. This alone closes the highest-severity issue."

## Example — bad (do not produce this)

**Output:** "This code has some security issues. You should be careful with user input and consider using a safer YAML loader."

*Generic, no specifics, no rankings, no mitigations.*

## Failure modes to watch for

- **Producing weaponized content.** Describe the pattern at a level that helps the defender, not at a level that's a working exploit.
- **Generic findings.** "There could be security issues" — useless. Be specific.
- **Padding the list.** Five real issues beat 15 padded ones.

## Composes well with

- `/critique` — non-security adversarial review pairs with security red-team.
- `/shipit` — every shipit deliverable benefits from a red-team pass.
- `/premortem` — premortem the launch, red-team the artifact.
