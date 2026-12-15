#!/bin/sh
# Copies Mike's legal workflows, unchanged, into a skills directory.
#
#   fetch-mike-workflows.sh [SKILLS_DIR]      default: ~/.claude/skills
#
# Mike's workflows are (c) 2026 Mike, MIT licence, published at
# https://github.com/open-legal-products/mike-workflows. Casebook does not
# include them: this script fetches one pinned commit, checks it, and copies
# each workflow's folder (its SKILL.md and the files it refers to) with the
# licence beside it.
#
# Needs git, and sha256sum or shasum.
set -eu

REPO="https://github.com/open-legal-products/mike-workflows"
# The commit this kit was checked against (2026-10-20). To move to a newer
# one, read what changed, then update all three values together.
COMMIT="20bed204ce9ef07e1bc2df0b16b35ee8ad997fb1"
WORKFLOWS=169
CHECKSUM="6f6c9da920bdc53774962b392663f20fda7b167b53997cccd15add54c51d54e6"

dest="${1:-$HOME/.claude/skills}"

if command -v sha256sum >/dev/null 2>&1; then
  sha() { sha256sum "$@"; }
elif command -v shasum >/dev/null 2>&1; then
  sha() { shasum -a 256 "$@"; }
else
  echo "fetch-mike-workflows: sha256sum or shasum is needed" >&2
  exit 1
fi

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT INT TERM

# Fetch exactly the pinned commit, whatever the branch now points at.
git init --quiet "$work/src"
git -C "$work/src" remote add origin "$REPO"
git -C "$work/src" fetch --quiet --depth 1 origin "$COMMIT"
git -C "$work/src" -c advice.detachedHead=false checkout --quiet FETCH_HEAD

got="$(git -C "$work/src" rev-parse HEAD)"
if [ "$got" != "$COMMIT" ]; then
  echo "fetch-mike-workflows: fetched $got, expected $COMMIT; nothing was copied" >&2
  exit 1
fi
if ! head -n 1 "$work/src/LICENSE" | grep -q "MIT License"; then
  echo "fetch-mike-workflows: the licence file is not the MIT licence; nothing was copied" >&2
  exit 1
fi

# Every SKILL.md, in a fixed order, with its checksum.
(cd "$work/src" && find assistant-workflows tabular-review-workflows -name SKILL.md | LC_ALL=C sort) >"$work/list"
count="$(wc -l <"$work/list" | tr -d ' ')"
if [ "$count" != "$WORKFLOWS" ]; then
  echo "fetch-mike-workflows: found $count workflows, expected $WORKFLOWS; nothing was copied" >&2
  exit 1
fi
sum="$(cd "$work/src" && tr '\n' '\0' <"$work/list" | xargs -0 cat | sha | cut -d' ' -f1)"
if [ "$sum" != "$CHECKSUM" ]; then
  echo "fetch-mike-workflows: the workflows do not match the checksum this kit was checked against; nothing was copied" >&2
  exit 1
fi

# A folder this script did not make is never overwritten.
mkdir -p "$dest"
while IFS= read -r skill; do
  name="$(basename "$(dirname "$skill")")"
  if [ -e "$dest/$name" ] && [ ! -f "$dest/$name/.mike-workflows" ]; then
    echo "fetch-mike-workflows: $dest/$name exists and is not one of Mike's workflows; nothing was copied" >&2
    exit 1
  fi
done <"$work/list"

while IFS= read -r skill; do
  from="$(dirname "$skill")"
  name="$(basename "$from")"
  rm -rf "$dest/$name"
  cp -R "$work/src/$from" "$dest/$name"
  cp "$work/src/LICENSE" "$dest/$name/LICENSE"
  printf '%s\ncommit %s\npath %s\n' "$REPO" "$COMMIT" "$from" >"$dest/$name/.mike-workflows"
done <"$work/list"

echo "Copied $count of Mike's workflows (commit $COMMIT, MIT licence) into $dest"
