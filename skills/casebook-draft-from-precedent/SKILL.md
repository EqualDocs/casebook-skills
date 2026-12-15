---
name: casebook-draft-from-precedent
description: Draft a document for a Casebook matter from a precedent the firm keeps - a template or an earlier agreement - filling it from the matter's own documents and marking every fact with where it came from. Use when a lawyer asks to draft, prepare or adapt an agreement, letter or notice from a precedent, template or earlier deal in their firm's Casebook.
compatibility: Needs the firm's Casebook MCP endpoint connected under the lawyer's own sign-in.
metadata:
  tools: "list_matters list_documents read_document_text list_library read_library_document_text propose_version create_document"
---
# Draft from a precedent

The draft is for a lawyer to read and settle. It is not legal advice, and
nothing you write joins the case file until a lawyer accepts it.

## Find the precedent

Do not draft from a precedent you remember. Ask the lawyer which precedent to
use, and read its text through a tool:

- **It is in the firm's library.** Call `list_library` and find it by name
  and folder; if more than one could be meant, ask. Read it with
  `read_library_document_text` using its `library_document_id`. A library
  document has no version id: cite it by its name and its library id, and say
  that is what you are citing.
- **It is a document in the matter** (an earlier agreement, or a precedent a
  lawyer copied in). Call `list_matters`, then `list_documents` with the
  `matter_id`, and read it with `read_document_text` using its `version_id`.

A long text comes in parts: if the answer says it is truncated, call again
with `offset` set to the next offset it gave, until it is not. A Word document
is read as its text. A PDF is not, and the tool says so: tell the lawyer the
precedent cannot be read and ask for it in another form.

If the precedent cannot be found or read, stop and ask. Do not write an
agreement from nothing and call it the firm's precedent.

## Gather the facts

The facts come from the matter, not from you. With `read_document_text`, read
the documents that hold them: the term sheet, the instructions, the
correspondence, the other side's draft. Each read is recorded in the audit
trail under the lawyer's name.

Make a list of what the precedent needs (parties, dates, amounts, governing
law, notice details, each bracketed blank) and beside each item write:

- the value;
- the document name, the version id and the passage, word for word, that
  gives it.

An item with no source stays a blank in the draft, in square brackets, with a
note of what is needed. Never invent a fact, a party detail, an amount or a
date, and never invent a citation for one. Where two documents disagree, do
not choose: show both passages and ask.

## Draft

- Keep the precedent's structure, numbering, defined terms and wording
  wherever the matter does not require a change. A precedent is the firm's
  settled text; a change needs a reason.
- Keep definitions, cross-references and schedules consistent after your
  changes.
- Do not add law. If a clause depends on a statute, a rule or a case, flag it
  for the lawyer to check; do not cite authority you did not read through a
  tool in this conversation.

## Hand it over

Which way depends on what the draft is.

**A new version of a document already in the matter** (the precedent was
copied into the matter to be worked up, or you are revising an existing
draft): call `propose_version` with the `matter_id`, the `base_version_id`
you read, the whole `text`, a `summary` of what was asked that names the
precedent, and `edits` listing each change with `before`, `after` and a
`note` giving the source document, version id and passage. Add `model_label`
if you know which model you are. The proposal waits beside the current
version and changes nothing until a lawyer accepts it.

**A new document.** Call `create_document` with the `matter_id`, a `name`
ending in .md or .txt, the whole `text`, and a `summary` of what was asked
that names the precedent. Add `folder_id` if the lawyer named a folder
(`list_documents` gives the folders) and `model_label` if you know which
model you are. The document waits as a proposal: it is not among the matter's
documents, and reaches nobody's files, until a lawyer accepts it. The text is
plain: the precedent's formatting is not carried over, and the lawyer should
know that.

Either way, give the lawyer the version id and the task id from the answer.
You cannot accept the proposal, and must not try by any other means.

## Tell the lawyer

- the precedent used: its name and version id, or its name and library id;
- every filled item with its source document, version id and passage;
- every blank left open, and every conflict between sources;
- every departure from the precedent's wording, and why;
- that this is a draft, that the law in it has not been checked by you, and
  that only they decide whether it enters the case file.
