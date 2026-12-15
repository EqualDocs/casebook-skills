---
name: evidence-list
description: List the evidence in a Casebook matter's documents - what each item is, the fact it goes to prove, which side relies on it, what must be established before it, and an order of presentation. Use when a lawyer asks for an evidence list, exhibit list, proof chart or what proves what in a matter in their firm's Casebook.
compatibility: Needs the firm's Casebook MCP endpoint connected under the lawyer's own sign-in.
metadata:
  tools: "list_matters list_documents read_document_text propose_version"
---
# Evidence list: what each item proves and depends on

The result is a draft for a lawyer. It is not legal advice, and nothing you
write joins the case file until a lawyer accepts it.

## Before you start

1. Call `list_matters` and find the matter. If more than one could be meant,
   ask. Do not guess a matter.
2. Call `list_documents` with its `matter_id`. Each document comes with the id
   of its current version: that version id is what you read and what you cite.
3. Settle with the lawyer:
   - which documents are, or describe, the evidence;
   - whether the matter holds an accepted issues list to tie each item to;
   - the party the firm acts for, and where the proceedings are or would be.

## Read

Call `read_document_text` for each document, with the `matter_id` and the
`version_id`. Every read is recorded in the matter's audit trail under the
lawyer's name, so read what the work needs and no more.

- If the answer says the text was cut short, read the document whole (leave
  out `max_characters`) before you conclude anything about what it lacks.
- A scanned or binary file cannot be read this way. Tell the lawyer which
  document could not be read; do not work from its name.

## The list

Give each item a reference of its own (E1, E2 and so on) and say:

- what it is and of what kind (document, testimony, physical, digital,
  expert, other), with its version id and the passage that shows it;
- the fact it goes to prove, and which side relies on it;
- the issue it goes to, in the words of the issues list when there is one;
- what it depends on: an item that must be established first, as a contract
  is shown to be genuine before its terms are relied on. Use references from
  the list only, and let nothing depend on itself, directly or in a circle;
- what may stand in the way of relying on it (whether it is genuine, hearsay,
  privilege, a missing original, a translation), as a question for the
  lawyer, not a ruling;
- how strong you think it is, with the reason.

Then propose an order of presentation, foundations first, and list as gaps
the evidence that documents refer to but that is absent, and evidence that
ought to be obtained. Evidence that hurts the firm's party is listed as fully
as evidence that helps.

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

Give the list, the proposed order and the gaps to the lawyer in the conversation. Nothing you write joins the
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

- the items, with what each proves and depends on;
- the obstacles you raised, as questions: what is admissible is for the
  lawyer to check;
- what you did not read or could not read, and why;
- that this is a draft for their review, not legal advice, and that nothing
  has joined the case file.
