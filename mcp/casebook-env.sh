# Source this file from your shell profile (it is not run on its own):
#
#   . /path/to/casebook/next/mcp/casebook-env.sh
#
# It puts your agent token into CASEBOOK_AGENT_TOKEN, for clients that take a
# bearer token from an environment variable (LibraOS Next's own server list,
# Codex, opencode, and Claude Code's ${VAR} form). The agent token is the one
# casebook agent-token (or casebook open) fetched, read with casebook on
# your PATH.
#
# Your session token is not put in the environment. An agent started from this
# shell is handed the agent token, which opens the Casebook tools and nothing
# else.
#
# A shell that was open before you fetched a new agent token still holds the
# old one: open a new shell, or source this file again, and restart the client.

# The token is the one kept for your current sign-in only: after you sign in
# again, as someone else or to another server, CASEBOOK_AGENT_TOKEN is
# cleared until you fetch a new one, and so it is when casebook cannot be
# asked. casebook agent-token --cached prints it without asking the server.

if _casebook_agent="$(casebook agent-token --cached 2>/dev/null)" && [ -n "$_casebook_agent" ]; then
  CASEBOOK_AGENT_TOKEN="$_casebook_agent"
  export CASEBOOK_AGENT_TOKEN
else
  unset CASEBOOK_AGENT_TOKEN
fi
unset _casebook_agent
