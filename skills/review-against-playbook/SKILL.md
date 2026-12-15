---
name: review-against-playbook
description: Review a contract in a Casebook matter against one of the firm's playbooks, rule by rule, for the party the firm acts for, and return findings that each name the rule they apply, with every proposed change listed so the lawyer can accept or reject it. Use when a lawyer asks to check an agreement against the firm's playbook or negotiation positions, the same work as the Casebook task of this name.
compatibility: Needs the firm's Casebook MCP endpoint connected under the lawyer's own sign-in.
metadata:
  tools: "list_playbooks read_playbook list_matters list_documents read_document_text propose_version"
---
# Review a contract against a playbook

The result is a draft for a lawyer. It is not legal advice, and nothing you
write joins the case file until a lawyer accepts it.

## Before you start

1. Call `list_playbooks` and settle with the lawyer which playbook to hold the
   contract to. If more than one could be meant, ask.
2. Call `read_playbook` with its `playbook_id`. Note the version it gives: say
   which version you reviewed against when you report.
3. Call `list_matters` and find the matter, then `list_documents` with its
   `matter_id`. Each document comes with the id of its current version: that
   version id is what you read and what you cite.
4. Settle with the lawyer:
   - which document is the contract;
   - the party the firm acts for (the playbook's own party unless they say
     otherwise), and the jurisdiction they have in mind;
   - the scope: full (report every rule) or issues only (only the rules the
     contract does not meet);
   - the posture: strict (only the standard position is acceptable) or
     permissive (a fallback position is acceptable too).

## Read

Call `read_document_text` with the `matter_id` and the `version_id`. Every
read is recorded in the matter's audit trail under the lawyer's name. If the
answer says the text was cut short, read the document whole (leave out
`max_characters`) before you conclude that it lacks a clause.

## Apply each rule

For each rule of the playbook, in order:

- If its conditions say it does not apply here, it is not applicable.
- A clause rule: find the clause that deals with its concept. An agreement
  rule: read the contract as a whole.
- Measure what you find against the standard position, then the fallbacks,
  then the positions the firm does not accept, and give a status: acceptable,
  needs review, unacceptable, missing (a required rule the contract does not
  deal with) or not applicable.
- Where the rule's escalation covers the situation, say what it instructs.

Each finding names the rule by its id, quotes the clause word for word with
the passage's version id, gives the position it matches, how severe it is,
and what you propose. Use the playbook's preferred or verbatim sample wording
for a change where it gives some.

## Rules that do not bend

- Review against the playbook and the documents only. Add no position of your
  own, and do not state what the law of any place requires as settled.
- Never invent a citation, a clause number, a quotation, a name, an amount or
  a date. Where the documents do not say, write "not found in the documents".
- Flag whatever a lawyer must verify before relying on it, and everything you
  did not read.
- The result is a draft for a lawyer. It is not legal advice; say so in it.

## Write the changes as a proposed version

Call `propose_version` once, with the `matter_id`; `base_version_id`, the
version of the contract you read; `text`, the whole contract as you propose
it, everything unchanged left exactly as it was; `summary`, what was asked;
`edits`, one entry per change, each naming its finding and rule; and
`model_label`, the name of the model you are, if you know it. Nothing joins
the case file until a lawyer accepts it: never describe it as filed or final.

## Tell the lawyer

- the playbook and the version reviewed against, and the id of the proposed
  version;
- the findings, each with its rule id and citations, most severe first;
- what you did not read or could not read, and why;
- that this is a draft for their review, not legal advice.
