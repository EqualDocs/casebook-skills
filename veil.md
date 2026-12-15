# Masking what a model sees

A lawyer who does not want their model provider to read names and identifiers
can turn on masking in LibraOS Next, on their own computer. This page says how,
from the plugin's own published description, and what it does not do.

Casebook neither configures this nor checks that it is on. The server never
sees a masked message or the table that maps placeholders back. Like the model
itself, it is the lawyer's own choice.

## What it is called

Veil is LibraOS's name for its de-identification work. Inside LibraOS Next it
reaches a lawyer as a plugin named **Local redaction**, which finds details
with the published `veil-detect` model and a set of rules. There is also a
separate Veil firewall, described at the end.

## Turn it on in Next

From the plugin's description in the LibraOS Next repository
(`agentd/plugins/redact/README.md`) and Next's plugin guide
(`docs/user/plugin-catalogues.md`):

1. Open **Customize → Plugins** in the sidebar and install **Local
   redaction**.
2. Choose **Set up** beside it in **Settings → Plugins**. It needs Python 3.10
   or newer and about 2 GB of disk. The computer that runs Next builds a
   Python environment, downloads the model and checks it.
3. Turn it on once setup has finished.

From then on, when you send a message, names, organisations, places, contact
details, identity numbers, financial and credential strings and dates in it
and in its attachments are replaced with placeholders such as `[PERSON_1]`.
You are shown the change and confirm or edit it before it is sent. Replies
show the original values in place of the placeholders. The map from one to the
other stays on the computer that runs Next and is deleted with the
conversation.

## What it does not cover

These limits are the plugin's own, and they decide what it is worth to a
lawyer using Casebook.

- **It masks. It does not encrypt.** The provider still receives the whole
  message, with placeholders where the identifiers it found were.
- **It lowers what a provider sees and does not remove it.** Redaction can
  miss details; the plugin says to read the change before you send it. What is
  left can still identify a person or a deal.
- **It covers what you send from the composer, and nothing else.** That is the
  text you type and the files you attach: text files, Word documents and PDFs
  with a text layer. The plugin states that what agents read from your files,
  tool output and workspace context is not covered.

  For Casebook this is the limit that matters most. A document your agent
  reads through a Casebook tool, or opens in the matter's folder, goes to your
  provider as it is, unmasked. To have a document masked, attach it to the
  message yourself instead of asking the agent to read it.
- **The agent only ever sees placeholders, and files it writes keep them.** If
  the agent writes a draft or proposes a version from a masked message, the
  text may carry `[PERSON_1]` where a name belongs. Read every proposal for
  placeholders before you accept it.
- **A message with an image or another kind of file is stopped**, and so is a
  scanned PDF with no text. There is no reading of images.
- **It is not a compliance control.** It is a way to send less. It does not
  make a disclosure to a provider permitted where it was not, and it is no
  substitute for the terms you have with your provider or your professional
  duties. Whether to send a document to a model at all remains the lawyer's
  decision.

## This is not the redacted copy for a client

Casebook's own redaction makes a copy of a document to send to a client. It is
made on the server without any model, and a lawyer reads and confirms it. It
has nothing to do with what a model sees. The two are separate and neither
does the other's job.

## The Veil firewall

LibraOS also describes a Veil firewall: a program on the lawyer's computer
that sits between a client and the provider, masks identifiers on the way out
and restores them in the answer, for requests routed through it. Its limits
are stated in the same terms: it reduces exposure and does not remove it, it
leaves dates, amounts and places in because a model needs them to reason, it
protects only requests that go through it, and it is not a compliance control.

How to install it, and whether it works with the agents Next runs, is not
verified here: no public documentation for it was found.

## Not verified

- That **Local redaction** is listed in the official plugin catalogue a new
  install of Next shows. Its description is in Next's repository; the
  catalogue was not opened.
- Installing, setting up and using the plugin. None of it was run.
- Whether the plugin acts on messages to every agent Next runs, or only some.
- Anything about installing or running the Veil firewall.
