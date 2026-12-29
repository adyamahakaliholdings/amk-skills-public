---
name: "drive-doc-editor"
description: "Edit, revise, or append to an existing Google Doc in Drive (business projects folder or elsewhere) when the Drive connector cannot change a doc's text in place. Use for \"edit/update/fix this doc\" and \"sort IDEA INBOX\"."
---

# Drive Doc Editor

The Google Drive connector can read, create, rename and move files, but it cannot change the text of an existing Google Doc. This skill gives a safe, repeatable way to edit anyway, without losing anything.

## Step 0: check for a real edit tool first

Before using the workaround, look at the tools in this session.

1. If a Drive or Docs tool that writes document content is present (for example one that updates a file's content or inserts text), use it and skip the rest.
2. If the person says the link or the comments must be kept, or the doc is shared with other people, edit in place through the browser (Claude in Chrome or the built-in browser) instead: open the doc's link, make the change, re-read the doc to confirm. Ask before doing this if no browser is connected.
3. Otherwise use Replace and Archive below.

## Replace and Archive

1. **Find the doc.** Use `search_files` by title inside the named folder. If more than one file matches, ask which one. Note its id, title and `parentId`.
2. **Read it in full** with `read_file_content`. If the read looks cut off, stop and say so; never rebuild a doc from a partial read.
3. **Make the edit in the text.** Change only what was asked. Keep every other line, heading, table and link as it was. The read returns Markdown with escape backslashes (for example `\#`, `\*\*`, `\<`); remove those escapes so the new doc renders cleanly, and rebuild tables as plain Markdown tables with a header row.
4. **Create the new version** with `create_file`: same title, same `parentId`, `contentMimeType` `text/markdown`.
5. **Archive the old version** with `update_file`: rename it to `<title> (old YYYY-MM-DD HHMM)` and move it into a folder named `zz Archive` inside the same parent. Create that folder if it does not exist (`contentMimeType` `application/vnd.google-apps.folder`). Never trash or delete the old version unless the person asks.
6. **Verify.** Search the folder once to confirm the new doc has content (file size above 1) and the old one is in the archive.
7. **Report** in two or three lines: what changed, the new link, and that the old link now points to the archived copy.

## What this method loses

Say these plainly the first time the skill is used in a conversation:

- The doc gets a **new link**. Bookmarks and links in other docs point to the archived copy.
- **Comments, suggestions and version history** stay with the archived copy.
- **Sharing** set directly on the old doc does not carry over; folder-level sharing does.
- Images, drawings and special formatting inside the old doc are not carried over. If the doc has any, use the browser route instead.

## Spreadsheets, slides and PDFs

This skill is for Google Docs. For a Sheet, export the rows, rebuild the file with the spreadsheet skill and upload it as a replacement using the same archive steps, or use the browser route. Do not attempt slides or PDFs this way.

## Sorting IDEA INBOX (business projects folder)

When asked to "read IDEA INBOX and sort it":

1. Read the doc. Every non-empty bullet under "New" is one idea.
2. For each idea decide: lane (folder number), cash needed, next step, and whether it conflicts with a decision in the project's START HERE doc.
3. In the reply, list each idea with those four points and ask: start, park or drop.
4. Then run Replace and Archive on IDEA INBOX: move the ideas into the Sorted table with today's date and the person's answer (or "waiting"), and leave three empty bullets under "New".

## Rules

- Edit only the doc named. Do not tidy, rename or move other files.
- If the old doc changed between the read and the replace (check `modifiedTime`), read it again and redo the edit.
- Files uploaded by another agent keep their number and title; put the replacement in the same lane folder.
- Never put keys, passwords or licence signing material into a doc.
- An edit that changes a recorded decision is not just a doc edit: also update the project's START HERE doc and the synced decisions file on the Mac, or say that they still need updating.