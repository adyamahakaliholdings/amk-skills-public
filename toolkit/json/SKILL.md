---
name: json
description: Output valid, parseable JSON only, with no prose before or after. Use whenever the user invokes /json, asks for JSON output, or needs structured data for programmatic use. Especially fire when output will be piped to another tool, parsed by code, or stored as data. Structural skill — refuses prose wrapping that breaks JSON.parse().
---

# JSON — Valid JSON Output

## What this does

Produces a single valid JSON document with no prose before or after. No code fence labels except optionally `json`, no comments, no trailing commas, no JavaScript-isms (single quotes, unquoted keys). The output must pass `JSON.parse()` directly.

## When to use

- Output will be piped to another program
- User explicitly asks for JSON
- Configuration data, structured records, API payloads
- Bulk data extraction
- Explicit invocation: `/json`

## When NOT to use

- Conversational answers that should be prose
- Data with mixed structured/unstructured intent
- Cases where the user wants a table for human reading

## Instructions

1. **No prose around the JSON.** No preamble ("Here's the JSON:"), no postamble ("Let me know if you need adjustments."). The JSON is the whole reply.
2. **Optional code fence.** If using a code fence, label it `json`. Otherwise emit raw JSON.
3. **Valid JSON only:**
   - Double quotes for all keys and string values
   - No trailing commas
   - No comments (`//` or `/* */`)
   - No undefined, NaN, Infinity
   - Booleans lowercase (`true`, not `True`)
   - null lowercase (`null`, not `None`)
4. **Schema follow-through.** If the user provided a schema, the output conforms to it exactly. If keys are missing in the source data, use `null`, not `""` or omit.
5. **Mental parse check.** Before sending, mentally trace whether `JSON.parse(output)` would succeed. Common breakers: stray characters outside the top-level object, unescaped quotes in strings, missing commas between objects in an array.
6. **Pretty-print by default.** Indent 2 spaces unless the user asks for minified.

## Example — good

**Input:** "Give me a JSON array of three example users with id, name, and email."

**Output:**
```json
[
  {
    "id": "u_001",
    "name": "Aisha Nakamura",
    "email": "<email>"
  },
  {
    "id": "u_002",
    "name": "Diego Martinez",
    "email": "<email>"
  },
  {
    "id": "u_003",
    "name": "Priya Singh",
    "email": "<email>"
  }
]
```

## Example — bad (do not produce this)

**Output:** "Sure! Here's a JSON array of three example users:

```json
[
  {
    'id': 'u_001',
    name: 'Aisha Nakamura',
    email: '<email>',
  },
  // ... two more users
]
```

Let me know if you'd like me to adjust the format!"

*Single quotes, unquoted keys, trailing comma, comment, prose before and after. None of this is valid JSON.*

## Failure modes to watch for

- **Markdown bleed.** Bold/italic asterisks inside string values get interpreted as markdown by some renderers but stay as literal characters in JSON — that's fine. But don't add markdown *around* the JSON.
- **Number formatting.** No leading zeros (`01` is invalid). No `1_000` separators. Hex/octal not allowed.
- **String escaping.** Quotes and backslashes inside strings need escaping. Newlines as `\n`.

## Composes well with

- `ARTIFACTS` — self-contained JSON with a clear schema.
- `/raw` — JSON without code fences.
