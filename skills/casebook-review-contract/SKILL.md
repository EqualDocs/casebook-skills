---
name: casebook-review-contract
description: Review a contract in a Casebook matter against the matter's other documents (a playbook, term sheet, earlier draft, instructions) and return the findings as a proposed version with each change listed, for a lawyer to accept or reject. Use when a lawyer asks to review, mark up, check or redline an agreement that is in their firm's Casebook.
compatibility: Needs the firm's Casebook MCP endpoint connected under the lawyer's own sign-in.
metadata:
  tools: "list_matters list_documents read_document_text propose_version"
---
# Review a contract against the matter's documents

The result is a draft for a lawyer. It is not legal advice, and nothing you
write joins the case file until a lawyer accepts it.

## Before you start

1. Call `list_matters` and find the matter. If more than one could be meant,
   ask. Do not guess a matter.
2. Call `list_documents` with its `matter_id`. Each document comes with the id
   of its current version: that id is what you read and what you cite.
3. Settle with the lawyer:
   - which document is the contract under review;
   - which documents it is reviewed against (a playbook, a term sheet, the
     client's instructions, an earlier signed version);
   - whose side the firm is on, and anything they already know they want.
   If the matter holds nothing to review against, say so and ask whether to
   review against the lawyer's stated positions only. Do not review against a
   standard you made up.

## Read

Call `read_document_text` for the contract and for each reference document,
with the `matter_id` and the `version_id`. Every read is recorded in the
matter's audit trail under the lawyer's name, so read what the review needs and
no more.

- A long document comes in parts. If the answer says it is truncated, call
  again with `offset` set to the next offset it gave, until it is not. Read
  it whole before you draw a conclusion about what it does not contain.
- A Word document is read as its text. A PDF is not: the tool says so.
- A scanned or binary file cannot be read this way. Tell the lawyer which
  document could not be read; do not review it from its name.

## Findings

For each finding give:

- the clause of the contract, quoted word for word, with the document's name
  and the version id it was read from;
- the passage of the reference document it is measured against, quoted word
  for word, with that document's name and version id;
- what the difference is, and what you propose.

Rules that do not bend:

- Every claim cites a document version and a passage. A claim you cannot tie
  to a passage is marked as your own observation, apart from the findings.
- Never invent a citation, a clause number, a case, a statute or a quotation.
  If you did not read it through a tool in this conversation, you do not cite
  it. Law outside the matter's documents is for the lawyer to check; say so.
- Quote exactly. Do not tidy spelling, numbering or punctuation in a quote.
- Say plainly what you did not review: documents not read, schedules missing,
  text that was cut short.

## Write the result as a proposed version

Call `propose_version` once, with:

- `matter_id`, and `base_version_id`: the version of the contract you read;
- `text`: the whole text of the contract as you propose it. Keep everything
  you do not change exactly as it was;
- `summary`: what was asked, in a sentence or two, naming the documents it was
  reviewed against;
- `edits`: one entry per change, in the order they appear in the text. In
  each, `before` is the text as it was, word for word; `after` is the text as
  you propose it; `note` says why in a sentence and names the reference
  document, its version id and the passage relied on;
- `model_label`: the name of the model you are, if you know it. Leave it out
  if you do not; do not guess.

Listing each change lets the lawyer accept or reject them one by one. A
finding that needs no change to the text (a risk to raise with the client, a
missing schedule) goes in your answer to the lawyer, not into the text.

The proposal waits beside the current version. It changes nothing. Do not
describe it as filed, saved to the case file or final.

## Tell the lawyer

- the id of the proposed version and of the task the proposal is recorded
  under, as the tool returned them;
- the findings, each with its two citations;
- what was not reviewed;
- that the proposal is a draft, that only they can accept it, and that each
  change can be accepted or rejected on its own.

Accepting or discarding is the lawyer's act, in Casebook. Never try to accept
a proposal yourself, by any means, and never tell a client or anyone else that
a proposed text is the firm's position.
