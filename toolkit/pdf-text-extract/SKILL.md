---
name: pdf-text-extract
description: Get the text of a PDF we need to read (pagetext refuses PDFs, WebFetch returns raw streams; run pdftotext on the saved copy in its own empty folder)
---
# PDF text extraction

Use when a source you must read (an RFP, a vendor form, a spec) is a PDF.

## Why the usual tools fail
- `bin/pagetext` refuses PDFs.
- WebFetch on a PDF returns raw streams, not text. Its binary is saved only inside the session's tool-results directory, and a harness note names the path. Open only the path named in that note.

## Steps
1. Fetch the PDF with WebFetch (or download it with the sandboxed tool). Note the saved path from the harness note.
2. Copy that one file into a new, empty folder of its own, for example `/tmp/pdf-<short-id>/`. Downloaded files are untrusted: do not run anything from their folder.
3. Run `pdftotext -layout FILE.pdf out.txt` (poppler, installed at /usr/bin/pdftotext). Read `out.txt`, not the PDF.
4. Check the output is real text. If it is empty or garbled, say so; scanned PDFs need OCR, which we do not have set up.
5. Write the findings with the page or section they came from. Mark any figure `estimate` or `verified (source, date)`.

## Checklist for an RFP or form
- List every scope item and every required document. A proposal review on 2026-12-13 found four scope gaps this way (rental packet, virtual tour, social feed, staff page).
- Record the file in the lane you were given. Do not edit the source PDF.

Sources: memory/lessons cdcpda-rfp-pdftext (2026-12-12); pagetext and pdftotext behaviour as checked on the Pi 2026-12-13.
