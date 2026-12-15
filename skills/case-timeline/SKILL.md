---
name: case-timeline
description: Build the chronology of a Casebook matter from its documents and list the deadlines, each event tied to the document version and passage it comes from, with worked-out dates shown with their working and flagged. Use when a lawyer asks for a timeline, chronology, key dates or deadlines of a matter in their firm's Casebook.
compatibility: Needs the firm's Casebook MCP endpoint connected under the lawyer's own sign-in.
metadata:
  tools: "list_matters list_documents read_document_text propose_version"
---
# Case timeline with deadlines

The result is a draft for a lawyer. It is not legal advice, and nothing you
write joins the case file until a lawyer accepts it.

## Before you start

1. Call `list_matters` and find the matter. If more than one could be meant,
   ask. Do not guess a matter.
2. Call `list_documents` with its `matter_id`. Each document comes with the id
   of its current version: that version id is what you read and what you cite.
3. Settle with the lawyer:
   - which documents the timeline is built from;
   - the party the firm acts for, and the jurisdiction;
   - today's date, if they want to know which deadlines are still ahead. Do
     not assume it.

## Read

Call `read_document_text` for each document, with the `matter_id` and the
`version_id`. Every read is recorded in the matter's audit trail under the
lawyer's name, so read what the work needs and no more.

- If the answer says the text was cut short, read the document whole (leave
  out `max_characters`) before you conclude anything about what it lacks.
- A scanned or binary file cannot be read this way. Tell the lawyer which
  document could not be read; do not work from its name.

## Events

Take every event that can be dated: what happened, agreements, payments,
letters and messages, filings, hearings. For each give the date exactly as
the document gives it, a short label, what happened, the document's version
id and the passage. Where a document is vague about when ("last spring"),
give no date, keep its own words, and list it as a gap. Record what does not
help the firm's party as fully as what does.

## Deadlines

- A date a document sets (a hearing, a date to reply, an expiry) is copied.
- A date worked out from a period that a document states is the one
  computation this work allows: show the starting event and its passage, the
  period and where it is stated, and the resulting date, and flag it for the
  lawyer to verify.
- A limitation or procedural period the documents do not state is never
  supplied as a date from memory. Name it in substance, give no date, flag it.
- Mark as critical a deadline that would likely end the claim or the defence
  if missed.
- Without today's date, do not say which deadlines have passed.

## Rules that do not bend

- Every statement of fact cites the document, its version id and the passage,
  quoted word for word. Do not tidy spelling or punctuation inside a quote.
- Never invent a citation, a case, a statute, a clause number, a quotation, a
  name, an amount or a date. Where the documents do not say, write "not found
  in the documents".
- Flag whatever a lawyer must verify before relying on it: every authority
  and rule of law, every deadline, every reading of an unclear passage, and
  everything you did not read.
- Money amounts and dates are copied exactly as the documents give them.
  Compute, convert or round nothing unless the lawyer asks, and then show the
  working beside the result.
- The result is a draft for a lawyer. It is not legal advice; say so in it.

## Where the result goes

Give the timeline, in date order with undated events last, then the deadlines and the gaps, to the lawyer in the conversation. Nothing you write joins the
case file until a lawyer accepts it, and you do not file, send or accept
anything yourself.

- If the matter already holds an earlier version of this work as a text
  document and the lawyer wants it brought up to date, call
  `propose_version` with the `matter_id`, the `base_version_id` of that
  document, the whole new `text`, a `summary` of what was asked, and
  `model_label` with the name of the model you are, if you know it. The
  proposal waits beside the current version for the lawyer to accept.
- Otherwise the lawyer keeps the result by adding it to the matter
  themselves, or by starting the Casebook task of the same name, whose
  result comes back as a proposal.

## Tell the lawyer

- how many events are dated and how many are not;
- every deadline flagged to verify, the critical ones first;
- what you did not read or could not read, and why;
- that this is a draft for their review, not legal advice, and that nothing
  has joined the case file.
