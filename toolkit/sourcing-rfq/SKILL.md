---
name: "sourcing-rfq"
description: "Spec-driven supplier sourcing: turn a fixed spec into an RFQ, compare supplier quotes line by line against the spec, and flag gaps. Use for casters, UMO, import sourcing, any 'get quotes from suppliers' task."
---

# Sourcing RFQ

The user sources against a fixed spec the customer will not change. The job is
never to redesign the spec; it is to find out which supplier meets it, at what
price, with what gap.

## 1. Lock the spec

Build a one-table spec from whatever he gives (datasheet, PDF, email): each
row is one requirement with a value and a unit (dimension, load rating, hole
spacing, grade, purity, quantity, packaging, Incoterm). Ask only for rows that
are blank AND would change the quote. Price basis defaults to EXW unless he
says otherwise.

## 2. Write the RFQ

One email, short, pasteable: spec table, quantity, required confirmations
("confirm you build to these exact dimensions"), what to return (unit price,
MOQ, lead time, tooling cost, sample policy). No fluff, no sales pitch. He
generally does not want samples; ask for build-to-spec confirmation instead.

## 3. Compare quotes

When quotes or catalogs come back, score each supplier against the spec table:
meets / partial / fails / not stated, per row. Convert units so rows compare
(kg vs lb, mm vs in). Then a landed-cost line per supplier: unit price × qty +
tooling + freight (0 when he says freight is covered) + duty if known.

Output: the comparison table, then three lines: best fit, cheapest that meets
spec, and the one open question to send back to each supplier.

## Rules

- Never change or soften a spec row to make a supplier fit.
- "Not stated" is a gap to ask about, not a pass.
- Tables in the reply for one-off work; if they want to keep or share it, build
  it with the Bench Kit (see design-kits).