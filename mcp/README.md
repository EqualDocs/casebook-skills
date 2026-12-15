# Connect an agent to Casebook

The firm's Casebook server answers tool calls at one address:

```
https://<your firm's Casebook server>/mcp
```

It speaks MCP over HTTP (JSON-RPC in a POST request) and takes a bearer
token. A tool call passes the same access rules as the lawyer does: a matter
they may not see is not there for their agent either. There is no shared key.

An agent that can sign in to an MCP server by itself (LibraOS Next under
**Settings → Tools**, Claude, Claude Code, Codex) needs only the address: it
registers, opens the lawyer's browser on Casebook to sign in and allow it, and
gets its own short-lived bearer token. See
[Connect Casebook in Next with its address](../README.md#connect-casebook-by-its-address).
The rest of this page is the IT route: an agent token passed in a header.

Replace `https://casebook.firm.example` in every snippet with your firm's
address.

## Two tokens: yours, and your agent's

`casebook login SERVER` (through your browser) writes your **session token**
to one file, readable only by you:

| System | File |
|---|---|
| Linux | `~/.config/casebook/config.json` |
| macOS | `~/Library/Application Support/casebook/config.json` |
| Windows | `%AppData%\casebook\config.json` |

(`CASEBOOK_CONFIG` names another file, if set.) The session is you: it syncs
your folders, and it is what accepts a result or confirms a redacted copy. A
session lasts 30 days; `casebook logout` ends it at once.

Your agent is given something narrower, an **agent token**. It opens the
tools at `/mcp` as you, and the server refuses it everywhere else. The tools
take nothing else: a session token sent to `/mcp` is refused as if no token
were sent, so a client set up with the session by mistake fails at once. No tool
accepts a proposal, confirms a redacted copy or sends anything out of the
firm, so an agent holding only this token cannot do those things by any
means. `casebook open MATTER` starts LibraOS Next with the agent token it
kept while the server still takes it, and fetches one otherwise, so opening
a second matter leaves the first window's tools working.
For any other client, fetch one after each `casebook login`:

```sh
casebook agent-token
```

It asks the server with your session and writes the agent token to
`agent-token` beside `config.json` (`NAME.agent-token` beside a session file
`NAME.json`), readable only by you, with the server, session and person it
is for. It is used only while those match your current sign-in. The agent token ends
when the session ends, and fetching a new one ends the one before.
`casebook-agent-token.sh` here runs the same command, for setups that name
the script.

**Give a client the agent token, never the session token, and do not paste
either into a configuration file.** A project file such as `.mcp.json` or
`opencode.json` is easily committed, synced or shared. Let the client read
the agent token one of two ways:

- **From the environment.** Add this line to your shell profile. It sets
  `CASEBOOK_AGENT_TOKEN` each time a shell starts, from
  `casebook agent-token --cached`, which prints the kept token only while it
  is for your current sign-in and never asks the server:

  ```sh
  . /path/to/casebook/next/mcp/casebook-env.sh
  ```

  After you fetch a new agent token, open a new shell and restart the client:
  a running program keeps the token it started with.

- **From a command**, where the client supports one (Claude Code does).
  [`casebook-headers.sh`](casebook-headers.sh), which runs
  `casebook agent-token --header`, prints the header with the agent token
  each time the client connects, and fetches a new one first if you have
  signed in again.

The scripts are for macOS and Linux and need `casebook` on your `PATH`. On
Windows, run `casebook agent-token` and set `CASEBOOK_AGENT_TOKEN` from the
`agent-token` file, or give the client `casebook agent-token --header` as its
headers command; this has not been tried.

### What this does not cover

The agent token limits what the agent can do with what it is handed. It does
not stop an agent that can run commands as you from reading your files, and
your session token is in one of them. Two things an agent with a shell could
still do, and what to do about each:

- **Read `config.json` and use your session.** Keep the agent out of that
  directory: in Claude Code, deny reading it in the permission settings; in
  other agents, use their sandbox or file rules. Do not approve a command
  that reads it.
- **Put a file into a matter folder's `files/`,** which becomes a document at
  your next sync. Read what a sync is about to send before you run it.

Keeping the two tokens apart for good needs the `casebook` program itself to
fetch the agent token and to keep the session where an agent cannot read it.
It does not do that yet.

## LibraOS Next 0.7.0

### Connect Claude from Next

Fetch the agent token, source the environment script from your shell profile,
then restart Next. Open **Customize → Connectors → Add connector**. Choose
**Claude** for the agent and **URL (HTTP)** for the transport. Enter the name
`casebook`, your firm's MCP URL, and this line under **Headers**:

```text
Authorization: Bearer ${CASEBOOK_AGENT_TOKEN}
```

Click **Add** and look for `casebook` under **Claude**. Next writes a Claude
Code user connector, so it is available in each matter folder. With the same
environment variable in your terminal, `claude mcp list` should show it
connected. This was checked in Next 0.7.0 with Claude Code and a Casebook
agent token. Use the instructions below to configure Codex or opencode
directly.

### Next's own server list

Next can also supply an MCP server to the agent sessions it starts. Quit Next
before editing its settings file. On Linux and macOS, the default path is
`~/.agentd-desktop/userdata/settings.json`. With a custom Next home, use
`userdata/settings.json` inside that directory. Merge this entry into the
existing `mcpServers` object, then start Next and open a new thread:

```json
{
  "mcpServers": {
    "casebook": {
      "enabled": true,
      "transport": {
        "type": "http",
        "url": "https://casebook.firm.example/mcp",
        "headers": [
          {
            "name": "Authorization",
            "value": "Bearer ${CASEBOOK_AGENT_TOKEN}",
            "sensitive": false
          }
        ]
      }
    }
  }
}
```

Next resolves `${CASEBOOK_AGENT_TOKEN}` when an agent session starts. It uses
the app environment and can read login-shell variables on macOS and Linux.
Keep the literal variable reference in the file.

In 0.7.0 the **Tools** page at `#/settings/tools` is hidden from Settings
navigation. Saving the environment reference there with **Secret** unchecked
wrote the entry above. With **Secret** checked, the same editor wrote this
header row and kept the value in Next's secret store:

```json
{"name": "Authorization", "value": "", "sensitive": true, "valueRedacted": true}
```

Next creates the secret store entry when you save through the editor. Use the
environment reference example for edits to the settings file.

## Claude Code

With the command (user scope, so it applies in every matter folder):

```sh
claude mcp add-json --scope user casebook '{
  "type": "http",
  "url": "https://casebook.firm.example/mcp",
  "headersHelper": "/absolute/path/to/casebook/next/mcp/casebook-headers.sh"
}'
```

Claude Code runs the helper each time it connects, and again if a call is
refused, so a new sign-in is picked up. Nothing secret is stored: the entry in
`~/.claude.json` holds the path of the script.

Or with the environment variable, in `~/.claude.json` (user scope) or a
`.mcp.json` in a project folder:

```json
{
  "mcpServers": {
    "casebook": {
      "type": "http",
      "url": "https://casebook.firm.example/mcp",
      "headers": { "Authorization": "Bearer ${CASEBOOK_AGENT_TOKEN}" }
    }
  }
}
```

If `CASEBOOK_AGENT_TOKEN` is not set, Claude Code warns in `claude mcp list` and
sends the text unexpanded, which the server refuses. Do not use
`claude mcp add --header "Authorization: Bearer <token>"`: that writes the
token itself into the configuration.

Check with `claude mcp list`: the line for `casebook` should say connected.
Both forms were tried with Claude Code 2.1.345 against a running Casebook
server and connected, with a session token, before agent tokens existed; in
neither was the token written to Claude Code's configuration. The server now
refuses a session token at `/mcp`. They have not been tried again in Claude
Code with an agent token.

## Codex

In `~/.codex/config.toml` (or `.codex/config.toml` in a trusted project):

```toml
[mcp_servers.casebook]
url = "https://casebook.firm.example/mcp"
bearer_token_env_var = "CASEBOOK_AGENT_TOKEN"
```

`codex mcp list` should show `casebook` with a bearer token from
`CASEBOOK_AGENT_TOKEN`. Codex 0.169.0 read this configuration as written. A Codex
session calling a Casebook tool has not been tried.

## opencode

opencode 2, in `~/.config/opencode/opencode.jsonc` (every project) or
`opencode.jsonc` in a project folder:

```jsonc
{
  "$schema": "https://opencode.ai/config.json",
  "mcp": {
    "servers": {
      "casebook": {
        "type": "remote",
        "url": "https://casebook.firm.example/mcp",
        "oauth": false,
        "headers": { "Authorization": "Bearer {env:CASEBOOK_AGENT_TOKEN}" }
      }
    }
  }
}
```

`"oauth": false` matters: opencode tries an OAuth sign-in on a remote server
unless told the server takes only a header. If `CASEBOOK_AGENT_TOKEN` is not set,
opencode sends an empty value, and the server refuses it. Check with
`opencode mcp list`.

opencode 1 puts the server's name directly under `mcp`, without `servers`.
Neither version was tried: this form is from opencode's documentation only.

## What the endpoint offers

Ask it: `tools/list` returns every tool with its arguments, and each says
whether it changes anything. At the time of writing:

| To | Tools |
|---|---|
| Find your way | `list_matters`, `list_documents`, `get_document`, `list_versions` |
| Search, saying what was not searched | `search_documents` (one matter or every matter you may open), `find_in_document` (every occurrence in one version) |
| Read | `read_document_text` (any version: current, earlier or proposed), `list_library`, `read_library_document_text` |
| Compare two versions on a matter | `compare_versions` |
| Propose, for a lawyer to accept | `propose_version`, `create_document`, `file_conversation` |
| Start a redacted copy, for a lawyer to confirm | `start_redaction`, `get_redaction` |
| Record your own time | `record_time` |
| Assign work or start a worker | `start_task`, `list_tasks`, `get_task` |
| Fill review tables | `create_review_table`, `list_review_tables`, `get_review_table`, `write_review_cells` |
| Read the firm's playbooks, and propose one or a new version for an admin to accept | `list_playbooks`, `read_playbook`, `propose_playbook` |
| Ask EqualDocs for a review, and follow the requests | `request_review`, `list_review_requests`, `get_review_request` |

Plain text and Word documents are read as text. A PDF is not: the tool says
so plainly. A long text or list comes in parts; the answer says it is
truncated and gives the offset to ask for next.

There is no tool that accepts a proposal, none that confirms a redacted copy,
and none that sends anything out of the firm. That is on purpose: those are a
lawyer's acts, done with the lawyer's own session.

## Assign a task to a colleague

With `start_task`, give the user ID of another member in `assigned_to` to
assign work. If a worker cannot start, the assignment succeeds with
`state: "open"`, `started: false` and a `status` naming the recipient.
For your own task a failed start still returns an error.

## Files here

| File | For |
|---|---|
| `casebook-agent-token.sh` | Runs `casebook agent-token`: fetches an agent token with your session and keeps it in the `agent-token` file |
| `casebook-env.sh` | Sets `CASEBOOK_AGENT_TOKEN` in a shell from that file |
| `casebook-headers.sh` | Runs `casebook agent-token --header`, for a client that takes headers from a command |
| `next-settings.json` | The entry for LibraOS Next's settings file |
| `claude-code.json`, `claude-code-helper.json` | Claude Code: the environment form, and the entry for `claude mcp add-json` with the helper |
| `codex-config.toml` | Codex |
| `opencode.jsonc` | opencode 2 |
