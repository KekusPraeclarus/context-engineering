---
description: How to structure and place context files across a layered system — project, subdomain, and feature scopes.
scope: knowledge
status: active
last_verified: 2026-06-01
read_when:
  - You are deciding where a context file belongs, setting up a docs/ layout, or improving an existing repo's structure.
do_not_read_when:
  - You know where the file goes and need help writing its contents (see writing-context-files.md).
---

# Context File Hierarchy in Cursor

Cursor uses a layered context system. Place information at the right level:

```
project-root/
  ├── docs/
  │   ├── README.md                   # Context map and entry point for agents
  │   ├── ARCHITECTURE.md             # High-level architecture overview
  │   ├── TECHNICAL-SPEC.md           # Goals, constraints, and open questions
  │   ├── decisions/                  # Architecture Decision Records
  │   │   ├── 0001-use-zustand-for-state.md
  │   │   ├── 0002-rest-over-graphql.md
  │   │   └── template.md            # ADR template
  │   ├── knowledge/                 # Deep technical knowledge files
  │   │   ├── ditto-policies.md      # Example: niche library reference
  │   │   └── auth-flow.md           # Example: complex subsystem docs
  │   ├── requirements/
  │   │   └── feature-x.prd.md       # Feature specifications
  │   └── architecture/
  │       └── section-a.md           # Directory/section/package docs
  └── ops/
      └── NOTES.md                   # Anything that needs the human's attention, but does not have a specific place
```

## Placement Principles

| Scope | Where | Examples |
|-------|-------|---------|
| Project-wide | `./docs/` at root | Architecture, tech stack, team conventions |
| Subdomain-specific | `./docs/architecture` | Frontend patterns, API design, infra rules |
| Feature-specific | `./docs/requirements/` | PRDs, user stories, acceptance criteria |
| Decision history | `docs/decisions/` | Tech choices, pattern adoptions, deprecations |
| Deep technical | `docs/knowledge/` referenced on demand | Niche library guides, algorithm references |

## Compatibility First

For existing repos, preserve the current context layout where practical. Prefer incremental improvements over renaming or moving established docs:

1. Add or improve `docs/README.md` as the context map.
2. Add frontmatter to important files when it helps agents decide what to read.
3. Split only files that are clearly too large, stale, or mixed-purpose.
4. Keep old paths working until references, commands, and team habits have moved.

The context map should tell a fresh agent where to start and what to skip. Keep it brief:

```markdown
# Project Context

## Start Here
- [Architecture](ARCHITECTURE.md) - System overview and boundaries.
- [Technical Spec](TECHNICAL-SPEC.md) - Product goals, constraints, and open questions.

## Read When Needed
- [Architecture Notes](architecture/) - Module-level patterns.
- [Knowledge Files](knowledge/) - Deep technical references.
- [Decisions](decisions/) - ADRs and historical trade-offs.
```

## Optional Frontmatter

Existing files without frontmatter are still valid. Add selection metadata to files that agents must select carefully — see [selection metadata](selection-metadata.md) for the schema and the meaning of the `scope` and `status` fields.