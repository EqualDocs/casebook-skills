---
name: casebook-file-conversation
description: Send a record of this conversation to a Casebook matter for a lawyer to accept into the file, so colleagues can see what was asked and why a result is as it is - and decide when a conversation should not be filed. Use when a lawyer says to file, keep, save or record this conversation, chat or reasoning to the matter, or asks whether they should.
compatibility: Needs the firm's Casebook MCP endpoint connected under the lawyer's own sign-in.
metadata:
  tools: "list_matters list_documents file_conversation"
---
# File this conversation to the matter

A conversation with a model stays on the lawyer's computer. Casebook never
receives it unless a lawyer files it. Filed, it is a document in the case file
like any other: every lawyer on the matter can read it, it is kept with the
matter, and it may be asked for later. That is the point of filing, and the
reason not to do it by habit.

Only a lawyer files. You send the record as a proposal; it is not part of the
case file until a lawyer accepts it, having read it.

## When to file

File when the conversation explains something the result alone does not:

- why a clause was changed, or why a risk was accepted;
- what was asked and what the model was told to assume;
- the reasoning a colleague needs to pick the work up.

## When not to file

Say so, and do not prepare a record, when:

- the lawyer has not asked. Never suggest filing as a routine last step;
- the conversation is exploration: half-formed questions, dead ends, ideas
  the lawyer dropped. The result, with its task, already shows what was read
  and what was asked;
- it touches another matter or another client. A record filed here is read
  by everyone on this matter. Offer to file from a chosen point, or only the
  part about this matter;
- it holds the lawyer's private notes, personal remarks, or anything about a
  colleague;
- the lawyer is unsure. Unfiled is the default, and a conversation can still
  be filed later, while it exists on their computer.

If the lawyer has doubts about privilege or disclosure, that is their
professional judgement. Do not advise on it; this is not legal advice.

## Prepare the record

1. Call `list_matters` and confirm the matter with the lawyer. Do not file to
   a matter you guessed.
2. Agree the starting point: the whole conversation, or from a chosen
   message. Say which in the record.
3. Call `list_documents` with the `matter_id`, so the record can name each
   document discussed with the version id that was read. Cite the version
   id and the passage for each claim the record repeats, as the
   conversation did. Never invent a citation, and do not add one the
   conversation did not have.
4. Set out the messages in order, each with who spoke (`role`: lawyer,
   model, system or tool) and its `text`:
   - the lawyer's words exactly. Your own turns as they were given, not
     improved after the fact;
   - nothing left out from the starting point on, and nothing added.
5. Be honest about how the record was made. If you are writing from what you
   can still see of the conversation and not from an export, say so to the
   lawyer, and say if earlier turns were summarised or are no longer
   available to you. Never fill a gap from memory and present it as what was
   said. If you cannot give the messages as they were, do not file: tell the
   lawyer why.

## Send it

Call `file_conversation` with the `matter_id`, a short `title`, and the
`messages`. To file from a chosen message on, pass every message and set
`from` to that message's position, counting from 0: the record then says
that earlier messages were left out. Add `model_label` if you know which
model you are, and `folder_id` if the lawyer named a folder.

The answer gives a version id and a task id. The record now waits as a
proposal: it is not among the matter's documents until a lawyer accepts it.
You cannot accept it.

Then tell the lawyer:

- the version id and the task id, and to read the whole record before
  accepting it;
- that it becomes part of the case file only when they accept it, and that
  from then on every lawyer on the matter can read it; if they discard it,
  nothing is kept in the matter's documents;
- that a filed record is a copy as it was at that moment: talking further
  does not change it;
- that it is a record of a draft discussion with a model, not advice and not
  the firm's conclusion.
