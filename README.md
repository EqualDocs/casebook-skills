# Casebook skills and connection kit

What a lawyer, or their firm's IT, installs beside an AI agent so that it can
work on matters in the firm's Casebook:

- **how to connect** the agent to the firm's Casebook tools (MCP), below and in
  [`mcp/`](mcp/README.md);
- **skills** that teach the agent to do legal work with those tools, in
  [`skills/`](skills/);
- [**masking**](veil.md): what LibraOS Next's local redaction does before a
  message reaches a model, and what it does not.

This kit grants no access by itself. It holds no key, token or client id.
Two things are needed, both decided by your firm's Casebook server:

- **an EqualDocs licence**: only a firm with a current EqualDocs licence can
  connect AI tools to its Casebook; and
- **your own sign-in**: every connection is you signing in, with your second
  factor, and allowing the agent. The server can end it at any time.

Without both, the skills reach nothing.

Casebook supplies no model and holds no model key. You use your own agent
(LibraOS Next, Claude Code, Codex, opencode, Claude) and your own model
subscription or provider.

`VERSION` names the Casebook release this kit was made for. Use the kit of
your firm's Casebook version: a skill names tools, and a newer skill may name
one an older server does not offer.

## Connect Casebook by its address

Your firm's Casebook answers at its address followed by `/mcp`, for example:

```
https://casebook.firm.example/mcp
```

Casebook shows the exact address under **Connect your AI tool** in the
workspace sidebar, and under **My account → Connections → Connected apps**.
There is no key to paste: the agent registers itself, opens your browser on
Casebook, and you sign in as usual, with your second factor, and choose
**Allow**.

| Agent | How to add it |
|---|---|
| LibraOS Next | **Settings → Tools → Add**, paste the address, save. Start a session and click **Sign in** beside Casebook. |
| Claude Code | `claude mcp add --transport http casebook ADDRESS`, then `/mcp` in Claude Code, pick `casebook` and sign in. |
| Codex | `codex mcp add casebook --url ADDRESS`, then `codex mcp login casebook`. |
| Claude desktop or web | **Customize → Connectors → + Add → Add custom connector**, the address as its URL, then **Connect**. This works only if the address can be reached from the internet and your firm's admin has allowed Claude's return address. |

What the connection can reach: the matters you can open, and in each one only
what your own access allows. An ethical wall that keeps you out keeps your
agent out too. Every document it reads is recorded in the matter's audit
trail under your name, and nothing it proposes joins the case file until a
lawyer accepts it in Casebook.

A connection lasts 30 days, then the agent asks you to allow it again. It ends
at once if you choose **Disconnect** under **Connected apps**, sign out
everywhere, change your password, or your account is suspended.

For an agent that cannot sign in by itself, or for IT that configures agents
for people, [`mcp/README.md`](mcp/README.md) gives the other route: an agent
token passed in a header, with the configuration for each agent.

## Install the skills

Copy the skill folders into the skills directory of the agent you use:

```sh
# Claude Code (and LibraOS Next sessions that run Claude Code)
mkdir -p ~/.claude/skills && cp -R skills/*/ ~/.claude/skills/
# Codex
mkdir -p ~/.agents/skills && cp -R skills/*/ ~/.agents/skills/
```

opencode reads both directories. In LibraOS Next, **Customize → Skills** lists
the skills each agent reports, where you can read each one and turn it off.

Then ask the agent to work on a matter by name, for example: "Use
casebook-work-on-matter to summarise the documents in the Smith lease
matter."

| Skill | Use it to |
|---|---|
| `casebook-work-on-matter` | Find a matter, list, read and search its documents, and propose changes |
| `casebook-review-contract` | Review a contract against the matter's documents; the result is a proposed version with each change listed |
| `casebook-cross-review` | Review the same version with two model families and compare their findings |
| `casebook-review-table` | Ask the same questions of many documents, with quoted passages that Casebook checks |
| `casebook-draft-from-precedent` | Draft from a precedent, every filled fact tied to its source |
| `casebook-redacted-copy` | List what to mask for a client copy and start the copy for a lawyer to confirm |
| `casebook-file-conversation` | Send a record of the conversation to the matter as a proposal |
| `casebook-record-time` | Record the lawyer's own time, with the minutes the lawyer gave |
| `review-contract`, `review-against-playbook`, `redline-standard-position` | Contract review: findings and edits, against the firm's playbook, or to its standard positions |
| `extract-to-review-table` | Pull the same facts out of many documents into a table |
| `case-timeline`, `evidence-list`, `dispute-focus` | Chronology and deadlines, the evidence list, the issues in dispute |
| `draft-pleading`, `client-letter`, `consultation-file-note`, `second-reader-check` | Draft a pleading, a client letter or a file note; check another's draft |

Every skill cites the document version and the passage it relies on, never
invents a citation, and treats its result as a draft for a lawyer.

## Mike's legal workflows

To add Mike's 169 legal workflows (MIT licence, published by their authors),
run [`fetch-mike-workflows.sh`](fetch-mike-workflows.sh); see
[`skills/mike/`](skills/mike/README.md). They are fetched from their own
repository at a pinned commit and are not part of this kit.
