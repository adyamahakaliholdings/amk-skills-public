---
name: gmail-connector-drafts
description: Gmail connector gotchas for reading threads, making drafts and attaching files (search has no body, links get wrapped, attachments only on create)
---
# Gmail connector: reading and drafting

Use when a job reads mail or makes a Gmail draft through the claude.ai Gmail connector. Role jobs have no connector; this is for the Director or a `pc` queue job.

## Reading
- `search_threads` returns no snippet and no date. Use `newer_than:` in the query (for example `newer_than:2d`). An `after:<epoch>` query returned nothing (verified 2026-12-10).
- To get a body or a date, call `get_message` (or `get_thread`) on the id from the search.

## Links in drafts
- The connector rewrites URLs in drafts and sent text into `google.com/url` redirects. This happens even to a bare domain with no `https://`.
- Fix that works (verified 2026-12-12): write the domain as `name (dot) com` or `name(dot)com`. Those are never wrapped. Email addresses are not wrapped.
- Do not retest the wrapping. Keep link-free drafts where possible, and give the real link only in a reply to someone who asked for it.

## Attachments
- `update_draft` refuses attachments. Make a new draft with `create_draft` and pass `attachments: [{content: "sha256:<sha256 of file>:<absolute path>", filename, mimeType}]`, naming every recipient again.
- `get_draft` cannot show draft attachments. Confirm them in the Gmail UI before the draft is approved.

## Before you send anything
- Sending is a `pc` queue job and follows the send rules in CLAUDE.md. Drafting is free; a draft is not a send.
- Check trackers first so nobody is contacted twice.

Sources: memory/lessons gmail-connector-search-no-body, gmail-connector-wraps-urls, gmail-draft-attachment (2026-12-10 to 12-12).
