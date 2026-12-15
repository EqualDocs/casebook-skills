---
name: casebook-cross-review
description: Review one Casebook document version independently with two model families and record their findings side by side. Use when a lawyer asks for a cross-review of an agreement or draft in a Casebook matter.
compatibility: Needs the firm's Casebook MCP endpoint connected under the lawyer's own sign-in.
metadata:
  tools: "start_review_slot submit_review_findings"
---
# Cross-review a document

## Set up the two slots

1. Confirm the matter, document version id, party, review brief and playbook
   version if the lawyer chose one. Cross-review works only on versions
   uploaded to the firm's Casebook server. Ask the lawyer to sync or file a
   local document as a version on the server first.
2. Ask the lawyer to start a cross-review for that version in Casebook
   and choose agent review. Use its cross-review id and the matter id.
   Casebook binds both slots to the same version and brief. The default
   families are Anthropic in slot A and OpenAI in slot B. Use a different
   model family for each slot.
3. Fill the slot that matches your model family, then arrange for a worker
   or a separate Next agent from the other family to fill the other slot.
   Casebook's tools keep the first reviewer's findings hidden until both
   slots are filled. Give each reviewer the pinned version, the same brief
   and the same playbook if one was chosen. Keep earlier findings out of
   the instructions and the second conversation.

## Review and submit a slot

Read the pinned version and any pinned playbook. If the lawyer chooses to
mask the document for your review, ask them to attach the pinned version in
Next's composer with Local redaction on and review that attachment. Document
text read through a Casebook tool or from a folder reaches the provider
unmasked even with Local redaction on.

For each finding, quote the passage word for word. Keep any placeholders
as read. Never invent a quote or a citation. Say what is wrong and for whom,
and give a section number or heading when a quote repeats. Use high, medium
or low for severity. When applying a playbook rule, name its rule id. Leave
the rule fields out when a finding has no rule. List anything you could not
review and why. Keep replacement wording out of the findings. The result is
a draft for a lawyer and is not legal advice.

Call `submit_review_findings` once for the slot. Give the matter id, the
cross-review id, the slot value a or b, and the nested submission. The
following submission shows one finding.

```json
{
  "matter_id": "<matter id>",
  "cross_review_id": "<cross-review id>",
  "slot": "a",
  "submission": {
    "family": "anthropic",
    "model_label": "<your model name>",
    "masking": "off",
    "masking_tool": "",
    "summary": "Reviewed the payment terms for the supplier.",
    "findings": [
      {
        "category": "payment",
        "severity": "high",
        "title": "Long payment terms",
        "issue": "The supplier carries the cost of the work for 60 days after invoicing.",
        "quotes": ["Payment is due in 60 days."],
        "location_hint": "Section 4.2"
      }
    ],
    "not_reviewed": []
  }
}
```

Use an empty findings list if you found nothing. For masking, use
**document_masked** when you reviewed the document attached through Local
redaction, **messages_masked** when masking was on for messages and you read
the document through a tool or from a folder, **off** when masking was off
or **unknown** when you cannot tell. Give the masking tool's name if known.
The submitter states the model family, model name and masking. Casebook
checks the quotes against the version and cannot verify those statements.

## Hand a slot to an Engine worker

Call `start_review_slot` for the empty slot with the matter id,
cross-review id, slot value a or b, and worker. With the default families,
use **claude** for a or **codex** for b. Use a worker of the chosen family
if the lawyer picked a different family. If the lawyer wants both slots
filled by workers, dispatch each slot separately. Engine gives each worker
the pinned version and brief and returns its findings to its slot. Engine
reports the worker's model family and the worker states its masking.

Tell the lawyer which version you reviewed and which slot you submitted or
started. Once both slots are filled, they can read the findings side by side
in Casebook.
