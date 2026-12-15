#!/bin/sh
# Asks the firm's Casebook server for an agent token and keeps it in a file
# beside your session, readable only by you. The casebook program does this
# itself now: this is `casebook agent-token`, kept for setups that name the
# script. casebook open fetches the token on its own.
#
# An agent token is what your agent is given in place of your session. It
# opens the Casebook tools as you and nothing else: the server refuses it
# everywhere a person acts (accepting a result, confirming a redacted copy,
# sending a link). It ends when your session ends, and asking for a new one
# ends the one before.
#
# Needs casebook on your PATH. Prints nothing but errors.
set -eu
if ! command -v casebook >/dev/null 2>&1; then
  echo "casebook: the casebook program is not on your PATH" >&2
  exit 1
fi
exec casebook agent-token
