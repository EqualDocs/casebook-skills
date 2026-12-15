---
name: consultation-file-note
description: Turn the transcript of a consultation, which the lawyer has put in a Casebook matter as a document, into a file note - who took part, what was raised, advised and agreed, and what follows, every entry quoted from the transcript. Use when a lawyer asks for a file note, attendance note or meeting note from a transcript in their firm's Casebook.
compatibility: Needs the firm's Casebook MCP endpoint connected under the lawyer's own sign-in.
metadata:
  tools: "list_matters list_documents read_document_text propose_version"
---
# File note from a consultation transcript

The result is a draft for a lawyer. It is not legal advice, and nothing you
write joins the case file until a lawyer accepts it.

## Before you start

1. Call `list_matters` and find the matter. If more than one could be meant,
   ask. Do not guess a matter.
2. Call `list_documents` with its `matter_id`. Each document comes with the id
   of its current version: that version id is what you read and what you cite.
3. Settle with the lawyer:
   - which document is the transcript. Casebook records and transcribes
     nothing, and neither do you: without a transcript there is no note;
   - who took part, if the transcript does not name its speakers;
   - any other documents to read for names and context only.

## Read

Call `read_document_text` for each document, with the `matter_id` and the
`version_id`. Every read is recorded in the matter's audit trail under the
lawyer's name, so read what the work needs and no more.

- If the answer says the text was cut short, read the document whole (leave
  out `max_characters`) before you conclude anything about what it lacks.
- A scanned or binary file cannot be read this way. Tell the lawyer which
  document could not be read; do not work from its name.

## The note

Head it as a draft file note for the lawyer's review, naming the transcript
and its version id, and saying it is not legal advice. Then, in this order:

1. Participants, each with their role as the transcript labels them or as
   the lawyer told you. Where a speaker cannot be told, write "speaker not
   identified". Do not guess.
2. Issues the client raised.
3. Advice given, only as the transcript shows the lawyer giving it.
4. Key facts and dates.
5. What was agreed.
6. What was left open or disputed.
7. Next steps, and whose each is.
8. For the lawyer to verify: a deadline mentioned, a possible conflict of
   interest, a document the client must keep. Matters to check, not
   conclusions.
9. Not in the transcript: what a file note would normally hold and this
   record does not say.

Every entry ends with the passage of the transcript it rests on. What is in
quotation marks is word for word: never paraphrase inside them, and leave a
point out sooner than rebuild words you cannot find. Add no advice of your
own, pass no judgement on the consultation, and estimate no time or fee.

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

Give the file note to the lawyer in the conversation. Nothing you write joins the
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

- the matters flagged for them to verify;
- which speakers could not be identified;
- what you did not read or could not read, and why;
- that this is a draft for their review, not legal advice, and that nothing
  has joined the case file.
