#!/bin/sh
# Prints the header that signs a request to the firm's Casebook MCP endpoint,
# as one JSON object, for a client that takes its headers from a command
# (Claude Code's headersHelper). This is `casebook agent-token --header`.
#
# The header carries your agent token, never your session token. If there is
# no agent token yet, or you have signed in again since it was fetched, a new
# one is fetched first. Nothing is copied into a client's configuration.
#
# Needs casebook on your PATH.
set -eu
if ! command -v casebook >/dev/null 2>&1; then
  echo "casebook: the casebook program is not on your PATH" >&2
  exit 1
fi
exec casebook agent-token --header
