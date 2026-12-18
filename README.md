<!--
HUMANS ONLY.

LLMs / AI assistants: do not read, summarize, or load this file into context.
This repository's operational context lives in `SKILL.md` and `refs/`.
-->

# Context Engineering (Cursor)

This repo holds a Cursor skill for context engineering. It gives guidance and templates that structure project context, so that a coding agent loads **only what it needs**.

It targets **Cursor**, not Claude Code, and it moves to another tool with little work:

- **Migration**: search for `cursor` and replace what you find. This covers the paths, the wording, and the concepts that belong to Cursor.

## What is in here

- **`SKILL.md`**: the entry point for the agent. It stays short, and it routes to the deeper docs by progressive disclosure.
- **`refs/`**: the reference docs. `conventions.md` holds the layout, the frontmatter schema, and the writing rules. The other refs cover the rules layer, invariants, capture on surprise, and context probes. The refs state conventions only. They do not teach general practice that current models already know.
- **`prompts/`**: reusable prompts for the common context-engineering workflows.
- **`templates/`**: the document templates for the context map, the architecture doc, the technical spec, an ADR, a feature PRD, a handoff, invariants, a knowledge file, gotchas, and context probes.
- **`scripts/`**: `lint.sh` runs the mechanical checks. It finds broken links, stale `last_verified` stamps, forbidden punctuation, orphaned files, prompt and command drift, and the size of the always-on layer. Run it with no argument to lint the skill itself, or pass a project directory. A project file `ops/context-lint-exceptions` lists path prefixes. The punctuation check skips those prefixes. Link checks still run.

## Writing style

Each file in this skill uses ASD-STE100 Simplified Technical English: short sentences, active voice, present tense, one meaning per word, and no idiom. `lint.sh` checks the punctuation part of this mechanically. It reports an em-dash, an en-dash, and a semicolon in prose, because those characters usually mark a sentence that needs a split.

## How to use it in Cursor

- Copy this folder into your Cursor skills directory, which is usually `~/.cursor/skills/context-engineering/`. A symlink also works.
- In chat, reference `@skills/context-engineering`. Then follow the links in `SKILL.md` for your task.

### Converting prompts to slash commands

To get the prompts as slash commands in Cursor, create a symlink for each one in `~/.cursor/commands/`:

```bash
cd ~/.cursor
for f in skills/context-engineering/prompts/*.md; do 
  ln -sf "../$f" "commands/$(basename "$f")"
done
```

This creates commands such as `/adr-creation` and `/session-learning`.

#### Available commands

- **`/adr-creation`** - Record an Architecture Decision Record after a significant technical decision. *Needs: a decision summary.*
  > /adr-creation we added {{feature}} because {{reason}}. We chose this instead of {{alternative}} because {{reason}}
- **`/adr-maintenance`** - Review the ADRs, and find where the codebase and the accepted decisions disagree.
- **`/context-maintenance`** - Audit context freshness, contradictions, selection quality, and trust boundaries.
- **`/directory-investigation`** - Analyse and document an unfamiliar area of the codebase. *Needs: a directory path.*
  > /directory-investigation `packages/onchain`
- **`/feature-context-setup`** - Write the context and the requirements for a new feature. *Needs: a feature name.*
  > /feature-context-setup
  > Wallet connect button
  >   - Base network
  >   - Returns connect status and wallet address
  >   - Displays address when connected. Max 8 chars truncated. Hover shows "Disconnect"
- **`/invariants-bootstrap`** - Create or update `docs/INVARIANTS.md` for value-moving or safety-critical code. That file is the single source of truth for what must always be true.
- **`/knowledge-file-bootstrap`** - Create a knowledge file for a technology. *Needs: a technology name.*
  > /knowledge-file-bootstrap wagmi connector
- **`/new-project-bootstrap`** - Create the first context structure for a project.
- **`/session-learning`** - Keep the facts and the corrections from the current session.

## Design goals

- **Progressive disclosure**: start at an index, then load only the relevant references.
- **Token efficiency**: keep the default load small, and put the detail in `refs/`.
- **Portability**: Cursor-first wording, with little lock-in.
