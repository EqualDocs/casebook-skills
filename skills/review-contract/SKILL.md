---
name: review-contract
description: Review a contract in a Casebook matter for the party the firm acts for and return findings tied to its clauses, with every proposed change listed so the lawyer can accept or reject each one. Use when a lawyer asks for the findings-and-edits review of an agreement in their firm's Casebook, the same work as the Casebook task of this name.
compatibility: Needs the firm's Casebook MCP endpoint connected under the lawyer's own sign-in.
metadata:
  tools: "list_matters list_documents read_document_text propose_version"
---
# Review a contract: findings and proposed edits

The result is a draft for a lawyer. It is not legal advice, and nothing you
write joins the case file until a lawyer accepts it.

## Before you start

1. Call `list_matters` and find the matter. If more than one could be meant,
   ask. Do not guess a matter.
2. Call `list_documents` with its `matter_id`. Each document comes with the id
   of its current version: that version id is what you read and what you cite.
3. Settle with the lawyer:
   - which document is the contract, and which documents it is reviewed
     against (a playbook, a term sheet, instructions, an earlier version);
   - the party the firm acts for, and the jurisdiction they have in mind;
   - anything to look at in particular.

## Read

Call `read_document_text` for each document, with the `matter_id` and the
`version_id`. Every read is recorded in the matter's audit trail under the
lawyer's name, so read what the work needs and no more.

- If the answer says the text was cut short, read the document whole (leave
  out `max_characters`) before you conclude anything about what it lacks.
- A scanned or binary file cannot be read this way. Tell the lawyer which
  document could not be read; do not work from its name.

If nothing was given to review against, review against the lawyer's stated
particulars only. Do not review against a standard you made up, and do not
state what the law of any place requires as settled.

## Findings

Write a finding for each clause that exposes the firm's party to risk,
departs from a reference document, contradicts another clause, or leaves out
a term a contract of its kind needs. For each:

- the clause, by its number or heading, quoted word for word;
- the passage of the reference document it is measured against, if any;
- how severe it is (high, medium or low), what is wrong and for whom;
- what you propose, and whether that changes the text.

Order them by severity. Call nothing high to seem thorough and soften
nothing to be agreeable.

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

## Write the changes as a proposed version

Call `propose_version` once, with the `matter_id`; `base_version_id`, the
version of the contract you read; `text`, the whole contract as you propose
it, everything unchanged left exactly as it was; `summary`, what was asked;
`edits`, one entry per change in the order they appear, each with the text
before, the text after and a note naming its finding and the passage relied
on; and `model_label`, the name of the model you are, if you know it.

A finding that no wording cures (a commercial point, a missing schedule)
goes in your answer, not into the text. Nothing joins the case file until a
lawyer accepts it: never describe the proposal as filed or final.

## Tell the lawyer

- the id of the proposed version and of the task it is recorded under;
- the findings, each with its citations, high first;
- what you did not read or could not read, and why;
- that this is a draft for their review, not legal advice, and that nothing
  has joined the case file.
