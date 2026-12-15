---
name: draft-pleading
description: Write a first draft of a statement of claim, a defence or written submissions for a Casebook matter from its accepted timeline and evidence list, with every paragraph traced to the document version and passage it rests on. Use when a lawyer asks to draft a pleading, claim, defence, answer or submissions for a matter in their firm's Casebook.
compatibility: Needs the firm's Casebook MCP endpoint connected under the lawyer's own sign-in.
metadata:
  tools: "list_matters list_documents read_document_text propose_version"
---
# First draft of a pleading

The result is a draft for a lawyer. It is not legal advice, and nothing you
write joins the case file until a lawyer accepts it.

## Before you start

1. Call `list_matters` and find the matter. If more than one could be meant,
   ask. Do not guess a matter.
2. Call `list_documents` with its `matter_id`. Each document comes with the id
   of its current version: that version id is what you read and what you cite.
3. Settle with the lawyer:
   - what to draft (a statement of claim, a defence, written submissions),
     for which party, in which jurisdiction and court;
   - which documents are the timeline and the evidence list. If the matter
     holds neither, say so and offer to build them first;
   - any issues list, source documents and pleading being answered, and the
     lawyer's drafting instructions.

## Read

Call `read_document_text` for each document, with the `matter_id` and the
`version_id`. Every read is recorded in the matter's audit trail under the
lawyer's name, so read what the work needs and no more.

- If the answer says the text was cut short, read the document whole (leave
  out `max_characters`) before you conclude anything about what it lacks.
- A scanned or binary file cannot be read this way. Tell the lawyer which
  document could not be read; do not work from its name.

## The draft

- Plead only facts found in the timeline, the evidence list or the source
  documents. Number every paragraph.
- Give it the parts a document of its kind has: the heading with the court
  and parties as the documents name them, the parties, the facts in order,
  the claims or the answer to each, the basis in law, the relief or outcome
  sought; for submissions, the issues and the argument on each.
- Where a needed fact is missing, write [TO CONFIRM: what is needed].
- State the basis in law in substance. Name an authority only where a
  document you read names it.
- Rules of court on form, length, time limits and what must be pleaded are
  for the lawyer to check; list them, do not assume them.
- Head the draft: DRAFT FOR A LAWYER'S REVIEW. NOT LEGAL ADVICE. NOT FOR
  FILING. Keep remarks to the lawyer out of it.

## The notes

Beside the draft give: for every paragraph that states a fact, its number,
the version id and the passage it rests on; the authorities to verify; the
facts to confirm; the rules of court to check; and your drafting notes
(choices, risks, what was left out and why).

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

Give the draft and the notes, apart from each other, to the lawyer in the conversation. Nothing you write joins the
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

- the facts still to confirm and the authorities to verify;
- that the draft is not for filing as it stands;
- what you did not read or could not read, and why;
- that this is a draft for their review, not legal advice, and that nothing
  has joined the case file.
