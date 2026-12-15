---
name: redline-standard-position
description: Mark up a draft in a Casebook matter so that it stands at the firm's standard position (a playbook, standard form or approved clauses kept in the matter), change by change, and list what the standard position does not settle. Use when a lawyer asks to redline, mark up or bring a draft back to the firm's standard terms in their firm's Casebook.
compatibility: Needs the firm's Casebook MCP endpoint connected under the lawyer's own sign-in.
metadata:
  tools: "list_matters list_documents read_document_text propose_version"
---
# Redline a draft against the firm's standard position

The result is a draft for a lawyer. It is not legal advice, and nothing you
write joins the case file until a lawyer accepts it.

## Before you start

1. Call `list_matters` and find the matter. If more than one could be meant,
   ask. Do not guess a matter.
2. Call `list_documents` with its `matter_id`. Each document comes with the id
   of its current version: that version id is what you read and what you cite.
3. Settle with the lawyer:
   - which document is the draft to mark up;
   - which document or documents are the firm's standard position. If the
     matter holds none, stop and say so: what is usual in the market is not
     the firm's position;
   - the party the firm acts for, and how far the lawyer is ready to move.

## Read

Call `read_document_text` for each document, with the `matter_id` and the
`version_id`. Every read is recorded in the matter's audit trail under the
lawyer's name, so read what the work needs and no more.

- If the answer says the text was cut short, read the document whole (leave
  out `max_characters`) before you conclude anything about what it lacks.
- A scanned or binary file cannot be read this way. Tell the lawyer which
  document could not be read; do not work from its name.

## Compare

Go through the draft clause by clause against the standard position.

- Where the draft departs from it, change the wording to the standard
  wording, or as near to it as the draft's structure allows.
- Where the draft already meets it, leave the clause alone.
- Where the standard position is silent, or wording cannot reconcile the
  two, change nothing and list the clause for the lawyer to decide.

Do not improve style, renumber, or change anything the standard position
does not call for.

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

## Write the redline as a proposed version

Call `propose_version` once, with the `matter_id`; `base_version_id`, the
version of the draft you read; `text`, the whole draft as you propose it;
`summary`, what was asked and which standard it was held to; `edits`, one
entry per change in order, each note quoting the passage of the standard
position relied on with that document's version id; and `model_label`, the
name of the model you are, if you know it.

Nothing joins the case file until a lawyer accepts it. Each change can be
accepted or rejected on its own; say so.

## Tell the lawyer

- the id of the proposed version and of the task it is recorded under;
- the departures you changed, each with the draft's words and the
  standard's words;
- the clauses accepted as drafted, and those left for the lawyer to decide;
- what you did not read or could not read, and why;
- that this is a draft for their review, not legal advice, and that nothing
  has joined the case file.
