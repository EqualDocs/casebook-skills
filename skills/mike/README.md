# Mike's legal workflows

[Mike's workflows](https://github.com/open-legal-products/mike-workflows) are
169 legal workflows published as portable `SKILL.md` files: 141 assistant
workflows (contract reviews, drafting, regulatory packs for several
jurisdictions) and 28 tabular review workflows. They follow the Agent Skills
format, so the agents LibraOS Next runs can load them as they are.

Casebook does not include them. They are fetched from their own repository,
unchanged, by a script.

## Licence and attribution

Mike's workflows are © 2026 Mike and published under the MIT licence
("MIT License, Copyright (c) 2026 Mike"). Their authors are named in each
workflow's own `metadata.author`. They are not written, reviewed or endorsed
by EqualDocs, and Casebook's own licence does not apply to them. The script
puts a copy of their licence in every workflow folder it copies, as the
licence requires.

## Load them

```sh
next/fetch-mike-workflows.sh                      # into ~/.claude/skills (Claude Code, opencode)
next/fetch-mike-workflows.sh ~/.agents/skills     # for Codex (opencode reads this too)
```

The script:

1. fetches one pinned commit,
   `20bed204ce9ef07e1bc2df0b16b35ee8ad997fb1` (20 October 2026), and nothing
   newer, whatever the repository's main branch now holds;
2. checks that the commit is that one, that the licence file is the MIT
   licence, that there are exactly 169 `SKILL.md` files, and that their
   contents match a checksum recorded in the script;
3. copies each workflow's folder (its `SKILL.md`, and the template or column
   file it refers to) into the skills directory, one folder per workflow,
   with `LICENSE` and a note of the source commit beside it.

It copies nothing if any check fails, and it never overwrites a folder it did
not make. Running it again replaces its own earlier copies. To remove the
workflows, delete the folders that hold a `.mike-workflows` file.

To move to a newer commit, read what changed upstream first, then change the
commit, the count and the checksum in the script together.

## What to know before using them with Casebook

- **They do not know Casebook.** A Mike workflow says "the uploaded document"
  and "return the completed file". It names no Casebook tool. Used in a matter
  folder, the agent works on the local files; used with the Casebook tools
  connected, tell it which document of which matter to read. The Casebook
  skills in the directory above carry the firm's rules; Mike's do not.
- **The same rules still hold.** Whatever a workflow produces is a draft.
  Nothing joins the case file until a lawyer accepts it, and no workflow makes
  its output legal advice.
- **Tabular reviews ask for a spreadsheet.** Outside Mike's own product, a
  tabular workflow tells the agent to produce an Excel file, or a table in
  text. For a table kept in the matter with checked citations, use
  `casebook-review-table` and take the questions from the workflow's
  `table-columns.yaml`.
- **169 skills is a lot to load at once.** Each loaded skill's description is
  shown to the model in every conversation. Next's **Customize → Skills** pane
  turns single skills off; deleting the folders you do not use is simpler.
- **Jurisdiction.** Many workflows are written for one legal system (the
  packs are named for it). The workflow does not check that it fits your
  matter.
