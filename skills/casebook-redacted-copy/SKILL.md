---
name: casebook-redacted-copy
description: Make a redacted copy of a document for a client in Casebook - build the list of names and identifying terms to mask, each with the passage it appears in, start the copy, report what was masked - and leave reading and confirming the copy to the lawyer. Use when a lawyer asks to redact, mask or anonymise a document in their firm's Casebook before sending it out.
compatibility: Needs the firm's Casebook MCP endpoint connected under the lawyer's own sign-in.
metadata:
  tools: "list_matters list_documents read_document_text start_redaction get_redaction"
---
# Prepare a redacted copy for a client

Casebook makes a redacted copy itself, without any model: it masks the names
and terms a lawyer lists, and finds email addresses, phone numbers and long
numbers (account, passport and identity numbers) by pattern. Your part is the
list, and starting the copy once the lawyer has agreed the list. You cannot
confirm the copy: no tool does, and only a lawyer may.

This is help for a lawyer, not legal advice. Whether a detail must be masked,
and whether the copy may go to this client, is the lawyer's decision.

## Read the document

1. Call `list_matters`, then `list_documents` with the `matter_id`, and settle
   with the lawyer which document is to be sent and to whom.
2. Call `read_document_text` with the `matter_id` and the `version_id`. The
   read is recorded in the audit trail under the lawyer's name. Read the whole
   text: a name in a schedule you did not read will not be on your list.
3. If the document cannot be read (a PDF, or a scanned page with no text),
   you cannot build the list from it. Say so. The lawyer can still give you
   the terms themselves.
   Casebook refuses to redact a file whose text it cannot reach rather than
   pass it through unmasked. If it refuses, tell the lawyer; do not offer a
   workaround.

## Build the list of terms

Ask the lawyer what must not reach this client: usually other parties, other
clients, individuals, addresses, account names, project code names. Then list
every form in which each appears in the text:

- the full name and every shorter form used ("Margaret Holloway", "Ms
  Holloway", "MH", a defined term such as "the Seller");
- names inside email addresses, file names, signatures and footers;
- spellings and misspellings as they stand in the document.

For each term give the passage it appears in, word for word, with the
document's name and the version id you read. Do not list a term you did not
see in the text, and never invent a passage to justify one.

List separately what you noticed that a list of terms will not catch, so the
lawyer looks for it when reading:

- a person identifiable from a description, a role, a date or a place;
- details in a table, a header, a footnote or a tracked change;
- anything in an image, a scan or an attachment, which is not text.

## Agree the list, then start the copy

Show the lawyer, before anything is made:

- the terms, one per line;
- the passages behind them, with document name and version id;
- the list of what terms and patterns will not catch.

When the lawyer has agreed the list, call `start_redaction` with the
`matter_id`, the `version_id` you read and the `terms`. Email addresses,
phone numbers and long numbers are masked by pattern unless the lawyer wants
one left: then set `emails`, `phones` or `numbers` to false. Do not start a
copy the lawyer has not asked for.

The answer is the report: the redacted copy's own version id, how often each
term was masked, and how many addresses and numbers. `get_redaction` returns
the same report later, with whether a lawyer has confirmed the copy. Give the
lawyer:

- the redacted copy's version id, and the version id it was made from;
- the report, and every term that was masked zero times: a term that matched
  nothing was probably spelled differently in the text;
- again, the list of what terms and patterns will not catch.

If a term was missed, start a new copy with the corrected list; the earlier
copy stays unconfirmed.

## What the lawyer must do, and you must say

Say this every time, in your own words:

- Casebook made the copy as a new version beside the original, which is
  unchanged, and reports what it masked. It does not claim nothing was missed, and neither
  do you.
- A lawyer must read the redacted copy from beginning to end and confirm it.
  Until a lawyer has confirmed it, it cannot be sent as the redacted copy,
  and nothing joins the case file as settled until a lawyer accepts it.
- Confirming is the lawyer's own act, done under their own sign-in, not
  through you. Never confirm, send or share on their behalf, by any means.

This is about what is sent to a client. It is not a way to keep details from
a model: you have just read the document in full. If the lawyer wants their
model provider to see less, that is a different tool on their own computer,
and Casebook has no part in it.
