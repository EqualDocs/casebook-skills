---
name: casebook-record-time
description: Record a lawyer's own time on a Casebook matter - the minutes, the day and a description of the work - when the lawyer asks for it, with a description that says only what was done. Use when a lawyer says to record, log, book or enter their time, hours or minutes on a matter in their firm's Casebook.
compatibility: Needs the firm's Casebook MCP endpoint connected under the lawyer's own sign-in.
metadata:
  tools: "list_matters record_time"
---
# Record the lawyer's time

A time entry is a statement by the lawyer that they did this work, for this
long, on this day. It can end up on a client's invoice. So the lawyer says
what to record; you write it down.

This is bookkeeping help, not legal advice and not advice on what may be
billed.

## Only when asked, only what was said

- Record time only when the lawyer asks. Never add an entry as a routine last
  step of other work.
- The minutes are the lawyer's figure. Never invent or estimate a duration
  from the length of the conversation, and never round it up. If the lawyer
  gave no figure, ask.
- The entry is for the lawyer you are signed in as. You cannot record time
  for anyone else, and should not try.
- Your own work is not the lawyer's time. If the lawyer wants the time they
  spent reviewing your draft recorded, that is their figure to give.

## Settle the entry

1. Call `list_matters` and confirm the matter with the lawyer. Do not record
   to a matter you guessed.
2. Agree the day (`work_date`, written like 2026-12-31; ask if "yesterday"
   could be mistaken) and the `minutes`.
3. Write the `description` as it should read on an invoice: what was done,
   in the lawyer's terms. If the work was on a document, name the document.
   Keep out anything privileged or internal that a client's invoice should
   not carry, and keep your reasoning out of it.
4. Ask whether the time is billable if the lawyer has not said and it is not
   obvious; set `billable` to false for time that is not to be billed.
5. Read the entry back to the lawyer before you record it.

## Record it

Call `record_time` with the `matter_id`, `minutes`, `work_date`,
`description` and, if needed, `billable`. The entry is added at once under
the lawyer's name and recorded in the matter's audit trail. There is no
proposal step for time, unlike a document, which stays out of the case file
until a lawyer accepts it: that is why you read the entry back first.

No rate is set here. The rate, and whether and when the entry is invoiced,
are settled in the firm's billing, not by you.

If the matter is archived the entry is refused. Tell the lawyer; do not
record it to another matter.

## Tell the lawyer

- what was recorded: matter, day, minutes, description, billable or not;
- if you named a document in the description, which one, with the version id
  you worked from; and if the description rests on a passage you read, that
  it is your summary of that passage and theirs to correct;
- that a wrong entry is corrected or removed in Casebook by them: you have no
  tool to change or remove one.
