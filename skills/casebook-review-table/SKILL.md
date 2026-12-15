---
name: casebook-review-table
description: Build a review table in a Casebook matter - the same questions asked of many documents, one row per document, every answer resting on passages quoted word for word that Casebook checks against the document. Use when a lawyer asks to compare, tabulate, extract terms from or run due diligence across several documents in their firm's Casebook.
compatibility: Needs the firm's Casebook MCP endpoint connected under the lawyer's own sign-in.
metadata:
  tools: "list_matters list_documents read_document_text list_review_tables create_review_table write_review_cells get_review_table"
---
# Build a review table across many documents

A review table is a working paper for a lawyer. It is not legal advice. Its
answers are a model's reading until a lawyer has checked them, and nothing in
it becomes part of a document in the case file until a lawyer accepts it.

## Set up

1. Call `list_matters`, then `list_documents` with the `matter_id`. Agree with
   the lawyer which documents go in the table. Note the current version id of
   each: an answer is about that version, not about the document in general.
2. Agree the questions. Good questions can be answered from the page: "What
   is the governing law?", "Is there a cap on liability, and what is it?",
   "What notice does termination for convenience need?". Split a question
   that asks two things.
3. Call `list_review_tables`. If a table with these questions already exists,
   ask whether to add to it. Otherwise call `create_review_table` with
   `matter_id`, a short `title`, and `questions` in column order. Keep the
   `review_id` it returns.

## Read and answer

For each document, call `read_document_text` with the `matter_id` and the
`version_id`. Each read is recorded in the audit trail under the lawyer's
name. Read the whole text: an answer of "the document does not say" is only
honest if you read all of it. If the answer says the text is truncated, call
again with `offset` set to the next offset it gave, until it is not.

For each question, write one cell:

- `version_id`: the version you read;
- `question`: its position in the table, 0 for the first;
- `answer`: brief. When the document does not answer the question, say
  exactly that. Do not fill a gap with what such documents usually say;
- `citations`: the passages the answer rests on. In each, `quote` is the
  passage word for word as it stands in the document, and `page` is given
  only when you know it.

Rules that do not bend:

- Never invent a citation. Quote only text you read through the tool in this
  conversation, exactly, without correcting or shortening it inside the quote.
- An answer with no passage behind it has no citations and says why (the
  document is silent; the schedule is missing).
- A document that cannot be read (a scan with no text) gets no cells. Report
  it to the lawyer by name.
- Do not answer for a version you did not read, even if another version of
  the same document gave the answer.

Send the cells with `write_review_cells`: `matter_id`, `review_id`, `cells`
(at most 500 in one call; send more in further calls), and `model_label` with
the name of the model you are if you know it. Writing a cell again replaces
it, so a corrected answer is written the same way.

## Check what Casebook found

Casebook checks every quoted passage against the document and marks it found
or not found. Call `get_review_table` with the `matter_id` and `review_id`
and look at every citation.

- A passage marked not found is a fault in your cell, not in the checker.
  Read the document again, quote the passage exactly, and write the cell
  again. If you cannot find the words in the document, withdraw the claim:
  write the cell again saying the document does not answer the question.
- Never reword a quote until it happens to match, and never drop a citation
  to hide that it was not found.

## Tell the lawyer

- the table's title and id, the documents covered with their version ids, and
  the documents left out and why;
- how many cited passages were found and how many were not, after your
  corrections;
- where documents differ from one another: that is where to read first;
- that the table is a draft to check against the documents, not a conclusion,
  and that a "found" mark means the words are in the document, not that the
  answer drawn from them is right.

If the lawyer wants the table turned into a change to a document, that is a
separate piece of work with its own proposal for them to accept.
