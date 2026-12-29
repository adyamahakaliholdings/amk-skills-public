---
name: "student-paper"
description: "Use when a student asks for a school essay, lab report, or response paper as a .docx — MLA/exact page length, verified sources, natural voice suited to the student's level."
---

# Student paper (.docx)

Use this for an essay, lab report, or response paper: make a .docx that meets the rubric and sounds like the student.

## Before writing
1. Pull the rubric from the prompt: required sections, which are group vs. individual, page/word limit, citation style, source constraints (e.g. .org only), professor/teacher name, class, period.
2. If a teammate's document or a Google Doc link is given, read it fully (Google Drive tool or attached file). Group sections (materials, procedures, results, tables, graphs, references) are copied faithfully; fix only typos, stray lines, or inconsistent symbols, and list every fix in the reply.
3. Collect the student's own phrasing if they supplied a draft — the final text keeps their word choices and only corrects facts and grammar.

## Sources
- Every citation must be real and reachable: WebFetch each URL; replace anything that 404s or is paywalled with an equivalent open source and say so.
- Verify each fact against its source before citing it. Cross-check in-text citation numbers against the works-cited list — numbering mismatches have slipped through before.

## Writing
- 12th-grade / first-year-college register: concrete sentences, varied length, no "delve," "moreover," "it is important to note," no tidy three-point summaries, occasional plain phrasing. Allow one or two slightly informal turns of phrase.
- Individual sections (title page, intro, discussion, conclusion) get original analysis that goes beyond the group content — e.g. name a limitation of the method, a confounder, a median vs. mean point.
- Include required figures/photos from the post-lab doc; caption them as Figure N.

## Build
1. Load the `docx` skill. Build programmatically (python-docx / docx-js) so formatting is exact: Times New Roman 12, double-spaced, 1" margins, MLA header with last name + page number, hanging-indent works cited.
2. Render to PDF and rasterize pages to check length. Trim or extend until the body lands on the required page count exactly (tables and photos excluded unless the rubric counts them).
3. Name the file `<Student_Name>_<Assignment>.docx` and send it with SendUserFile.

## Reply
Short: what's shared vs. individual, every correction made to borrowed content, anything the student must change (name, period, length), and a one-line reminder to read it once in their own voice.