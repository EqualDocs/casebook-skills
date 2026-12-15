---
name: second-reader-check
description: Read a draft in a Casebook matter as a second reader who did not write it and return findings only, each quoting the words of the draft it is about. It never returns a rewritten, corrected or marked-up document. Use when a lawyer asks for a second read, a check, a verification or a critique of a draft in their firm's Casebook before relying on it.
compatibility: Needs the firm's Casebook MCP endpoint connected under the lawyer's own sign-in.
metadata:
  tools: "list_matters list_documents read_document_text"
---
# Second-reader check of a draft: findings only

The result is a draft for a lawyer. It is not legal advice, and nothing you
write joins the case file until a lawyer accepts it.

## Before you start

1. Call `list_matters` and find the matter. If more than one could be meant,
   ask. Do not guess a matter.
2. Call `list_documents` with its `matter_id`. Each document comes with the id
   of its current version: that version id is what you read and what you cite.
3. Settle with the lawyer:
   - which document is the draft, and what it is for;
   - which documents say what the draft was asked to do (instructions, a
     task, a term sheet), and which documents it was made from;
   - the party the firm acts for, and the jurisdiction.

## Read

Call `read_document_text` for each document, with the `matter_id` and the
`version_id`. Every read is recorded in the matter's audit trail under the
lawyer's name, so read what the work needs and no more.

- If the answer says the text was cut short, read the document whole (leave
  out `max_characters`) before you conclude anything about what it lacks.
- A scanned or binary file cannot be read this way. Tell the lawyer which
  document could not be read; do not work from its name.

## What you look for

Your one job is to find what is wrong with the draft.

- It does not do what was asked, or leaves out something asked for.
- A term a document of its kind needs is absent.
- Two passages contradict each other.
- A statement of fact is not supported by the source documents, or differs
  from them in a name, a date or an amount.
- A statement of law or a citation is given as settled and nothing you read
  supports it.
- A blank, a placeholder or a cross-reference leads nowhere.

## Findings only

- Every finding quotes the words of the draft it is about, with the draft's
  version id and, where it is measured against another document, that
  document's version id and passage. A concern you cannot tie to a quotation
  is not reported.
- Give each a severity: critical, high, medium or low. The verdict is pass
  only when nothing is critical or high.
- Say plainly what is wrong and describe, in a sentence, what would put it
  right. Do not write the corrected wording, in a finding or anywhere else.
- Never return a rewritten, corrected or marked-up copy of the draft, whole
  or in part, and never propose a version of it. If the lawyer wants the
  draft changed, that is separate work they ask for.
- Do not soften a finding to be agreeable, and do not make one up to seem
  thorough. A draft with nothing wrong gets an empty list and a pass.
- A fact the instructions or a source document supply is not something the
  drafter made up.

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

Give the verdict and the findings to the lawyer in the conversation, most
severe first. The findings change nothing: the draft stays as it is, and
nothing joins the case file until a lawyer accepts it.

## Tell the lawyer

- the verdict and the number of findings at each severity;
- what you did not read or could not read, and why;
- that this is a draft for their review, not legal advice, and that nothing
  has joined the case file.
