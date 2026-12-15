---
name: casebook-work-on-matter
description: Work on one Casebook matter from LibraOS Next with only the Casebook tools, with no folder synced to the computer - find the matter, list its documents, read them, search them, and propose changes for a lawyer to accept. Use when a lawyer asks to work on, look at, summarise or answer questions about a matter in Casebook, and Casebook is connected in Next by its address.
compatibility: Needs the firm's Casebook MCP endpoint connected under the lawyer's own sign-in.
metadata:
  tools: "list_matters list_documents list_versions read_document_text search_documents find_in_document propose_version"
---
# Work on this matter

Everything here goes through the Casebook tools, as the lawyer who signed in:
you see the matters they can open and nothing else. A matter they are walled
off from, or are not on, answers as one that does not exist. What you write is
a draft for a lawyer, not legal advice, and nothing joins the case file until
a lawyer accepts it.

## Find the matter

1. Call `list_matters`. Each matter has its id, name and reference. If the
   lawyer named the matter, match it by name or reference; if more than one
   could be meant, or none, ask. Keep its `matter_id` for every other call.
2. An archived matter can be read but not changed. Say so before proposing
   anything in one.

## Find and read its documents

1. Call `list_documents` with the `matter_id`. Each document has its id, name,
   folder and the id of its current version. A long list comes in parts: when
   the answer says it is truncated, call again with the `offset` it gives.
2. Read a document with `read_document_text`, giving the `matter_id` and the
   `version_id`. A long text comes in parts: call again with the `offset` the
   answer gives until it is not truncated, or set `max_characters`. A PDF, a
   scan or another binary file cannot be read: say so, name the document, and
   do not guess what it says.
3. To read an earlier version, call `list_versions` with the `matter_id` and
   the `document_id`, then read that version.
4. To find something across the matter, call `search_documents` with the
   `matter_id` and the `query`. To find every place a phrase occurs in one
   version, call `find_in_document`. No match is not proof the text is absent:
   each answer says what it could not search, and you say it too.

Every read of a whole version is recorded in the matter's audit trail under
the lawyer's name. Read what the task needs, not every document.

## Answer and cite

- Cite every statement about a document by its name and its version id, and
  quote the passage it rests on, word for word.
- Never invent a citation, a clause, a date or a party. If the documents do
  not say it, say they do not.
- Say which documents you read and which you did not.

## Propose a change

To change a document, call `propose_version` with the `matter_id`, the
`base_version_id` you read, the whole new `text`, a `summary` of what was
asked, and the single `edits` so each can be accepted or rejected on its own.
The proposal waits beside the current version. Tell the lawyer it is there
and that it changes nothing until a lawyer accepts it in Casebook.
