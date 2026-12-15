---
name: extract-to-review-table
description: Classify the documents of a Casebook matter and pull out their parties, dates and amounts into a review table, one row per document, every answer resting on passages quoted word for word that Casebook checks against the document. Use when a lawyer asks to classify, index or sort documents, or to extract parties, dates and amounts from them, in their firm's Casebook.
compatibility: Needs the firm's Casebook MCP endpoint connected under the lawyer's own sign-in.
metadata:
  tools: "list_matters list_documents read_document_text list_review_tables create_review_table write_review_cells get_review_table"
---
# Classify documents and extract parties, dates and amounts

The result is a draft for a lawyer. It is not legal advice, and nothing you
write joins the case file until a lawyer accepts it.

## Before you start

1. Call `list_matters` and find the matter. If more than one could be meant,
   ask. Do not guess a matter.
2. Call `list_documents` with its `matter_id`. Each document comes with the id
   of its current version: that version id is what you read and what you cite.
3. Settle with the lawyer:
   - which documents go in the table. Note the version id of each: an answer
     is about that version;
   - anything else to pull out of each document besides its kind, parties,
     dates and amounts.

## Read

Call `read_document_text` for each document, with the `matter_id` and the
`version_id`. Every read is recorded in the matter's audit trail under the
lawyer's name, so read what the work needs and no more.

- If the answer says the text was cut short, read the document whole (leave
  out `max_characters`) before you conclude anything about what it lacks.
- A scanned or binary file cannot be read this way. Tell the lawyer which
  document could not be read; do not work from its name.

## Set up the table

Call `list_review_tables`. If a table with these questions exists, ask
whether to add to it. Otherwise call `create_review_table` with the
`matter_id`, a short `title`, and `questions` in this order: the kind of
document; the parties and others named, with their roles; the dates and what
each is the date of; the money amounts, with currency, and what each is for;
then one question for each further particular the lawyer asked for. Keep the
`review_id` it returns.

## Answer

For each document write one cell per question:

- `version_id`: the version you read;
- `question`: its position, 0 for the first;
- `answer`: brief. Copy names, dates and amounts exactly as written: do not
  tidy a name, convert a currency, add amounts up or make a vague date exact.
  When the document does not answer, write "not found in the documents";
- `citations`: the passages relied on; in each, `quote` is the passage word
  for word, and `page` is given only when you know it.

Never classify a document from its file name. A document that cannot be read
gets no cells; report it by name. Do not carry an answer over from another
document or another version.

Send them with `write_review_cells`: `matter_id`, `review_id`, `cells` (at
most 500 a call), and `model_label` with the name of the model you are, if
you know it.

## Check

Call `get_review_table` and look at every citation. A passage marked not
found is a fault in your cell: read again and quote exactly, or withdraw the
answer. Never reword a quote until it matches, and never drop a citation to
hide that it was not found.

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

The table is a working paper. Nothing in it becomes part of a document in
the case file until a lawyer accepts it.

## Tell the lawyer

- the table's title and id, and the documents covered with their version
  ids;
- how many quoted passages were found and how many were not;
- what you did not read or could not read, and why;
- that this is a draft for their review, not legal advice, and that nothing
  has joined the case file.
