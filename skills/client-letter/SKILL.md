---
name: client-letter
description: Draft a letter or follow-up email to a client from the documents of a Casebook matter, with every fee, amount and date copied from a source and listed for the lawyer to check before sending. Use when a lawyer asks to write, draft or follow up with a client by letter or email about a matter in their firm's Casebook.
compatibility: Needs the firm's Casebook MCP endpoint connected under the lawyer's own sign-in.
metadata:
  tools: "list_matters list_documents read_document_text propose_version"
---
# Client letter or follow-up email

The result is a draft for a lawyer. It is not legal advice, and nothing you
write joins the case file until a lawyer accepts it.

## Before you start

1. Call `list_matters` and find the matter. If more than one could be meant,
   ask. Do not guess a matter.
2. Call `list_documents` with its `matter_id`. Each document comes with the id
   of its current version: that version id is what you read and what you cite.
3. Settle with the lawyer:
   - who the client is and what the letter is to say or ask;
   - which documents it draws on (a file note, instructions, the engagement
     terms, earlier correspondence);
   - the language or languages to write in.

## Read

Call `read_document_text` for each document, with the `matter_id` and the
`version_id`. Every read is recorded in the matter's audit trail under the
lawyer's name, so read what the work needs and no more.

- If the answer says the text was cut short, read the document whole (leave
  out `max_characters`) before you conclude anything about what it lacks.
- A scanned or binary file cannot be read this way. Tell the lawyer which
  document could not be read; do not work from its name.

## The letter

- Write as the lawyer would to a client: warmly, plainly, briefly. Say what
  has happened, what the client is asked to do and by when, and how to reach
  the firm.
- Every fee, amount, date and deadline is copied exactly from a document.
  Where the documents give none, state none: write [TO CONFIRM: what is
  needed] in its place.
- Do not describe the client's matter beyond what the documents say. Where
  they say little, ask the client instead of assuming.
- Address the client by the name the documents use; with none, use a neutral
  greeting, never an email address. Respect how the client asked to be
  contacted.
- Give no view on the merits and no advice the documents do not record the
  lawyer as giving.
- With more than one language, write the whole letter in each, in the order
  given.
- Head it: DRAFT. NOT SENT. FOR A LAWYER'S REVIEW. Then a subject line, the
  letter, and a signature left for the lawyer.

## The notes

Beside the letter list each fact, amount and date in it with the version id
and the passage it comes from; what to confirm before sending; and what the
lawyer asked for that the documents do not support.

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

Give the letter and the notes to the lawyer in the conversation. Nothing you write joins the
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

You send nothing. The letter is the lawyer's to send.

## Tell the lawyer

- what must be confirmed before sending;
- what you did not read or could not read, and why;
- that this is a draft for their review, not legal advice, and that nothing
  has joined the case file.
