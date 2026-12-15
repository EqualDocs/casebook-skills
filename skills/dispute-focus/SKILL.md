---
name: dispute-focus
description: Set out the issues in dispute in a Casebook matter from its documents - each side's position put fairly, whether it is a dispute of fact or law, the legal test in substance, and the evidence each side relies on. Use when a lawyer asks for the issues, the points in dispute, the dispute focus or an issues list of a matter in their firm's Casebook.
compatibility: Needs the firm's Casebook MCP endpoint connected under the lawyer's own sign-in.
metadata:
  tools: "list_matters list_documents read_document_text propose_version"
---
# Issues in dispute

The result is a draft for a lawyer. It is not legal advice, and nothing you
write joins the case file until a lawyer accepts it.

## Before you start

1. Call `list_matters` and find the matter. If more than one could be meant,
   ask. Do not guess a matter.
2. Call `list_documents` with its `matter_id`. Each document comes with the id
   of its current version: that version id is what you read and what you cite.
3. Settle with the lawyer:
   - which documents show what each side says (pleadings, correspondence,
     statements, the contract);
   - the party the firm acts for, and the jurisdiction.

## Read

Call `read_document_text` for each document, with the `matter_id` and the
`version_id`. Every read is recorded in the matter's audit trail under the
lawyer's name, so read what the work needs and no more.

- If the answer says the text was cut short, read the document whole (leave
  out `max_characters`) before you conclude anything about what it lacks.
- A scanned or binary file cannot be read this way. Tell the lawyer which
  document could not be read; do not work from its name.

## The issues

For each contested issue give:

- a short title;
- the firm's party's position, and the other side's position put as fairly
  as its own, each with the version id and the passage it is taken from.
  Where the documents do not show the other side's position, write "not
  found in the documents". Do not guess it;
- whether the dispute is about the facts, the law, or how the law applies.
  Keep fact apart from law;
- the legal test in substance, flagged for the lawyer to confirm. Name an
  authority only where a document you read names it, and say where;
- the evidence each side relies on, by version id and passage;
- how much turns on it: high, medium or low.

Points the sides agree on are not issues. A thin set of documents gets a
short list with its gaps named, not a padded one.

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

Give the issues, most significant first, and the gaps to the lawyer in the conversation. Nothing you write joins the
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

- the issues, with both positions;
- every legal test and authority flagged for them to confirm;
- what you did not read or could not read, and why;
- that this is a draft for their review, not legal advice, and that nothing
  has joined the case file.
