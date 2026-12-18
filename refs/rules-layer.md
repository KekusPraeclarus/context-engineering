# The Rules Layer and the Always-On Budget

Content that loads on each turn sets the floor cost of the session, and it takes attention from the task even when it is irrelevant. Audit this layer first.

## Tiers

| Tier | Mechanism | Costs tokens |
|------|-----------|--------------|
| User rules | Cursor Settings > Rules | Each turn of each project |
| Always-on | `AGENTS.md`, `.cursorrules`, `.cursor/rules/*.mdc` with `alwaysApply: true` | Each turn of the project |
| Listings | Skill `description` fields, MCP tool and namespace catalogs | Each turn, as one line or more per entry |
| Auto-attached | `.mdc` with `globs` | Turns that touch matching files |
| Agent-requested | `.mdc` with a `description` and no globs, skill bodies | When the agent selects it |
| Manual | Slash commands, @-mentions, skills with `disable-model-invocation: true` | Only when invoked |
| On-demand docs | `docs/` through the context map | When the agent navigates to it |

Push each piece of knowledge to the lowest tier where it still arrives in time.

User rules hold only knowledge with no project in it. A rule that applies to one language belongs in a skill or a project glob rule, because Cursor cannot scope user rules to files.

A skill description is always-on. Keep it to one sentence that names the trigger, in the form "Use when ...". Set `disable-model-invocation: true` on a skill that runs only on request, so that it costs nothing until you call it.

## What stays always-on

- One paragraph on the project and the deployment reality.
- The map: where things live, as pointers, not content.
- Non-negotiables that prevent damage anywhere: the package manager, the formatting rules, the safety rails.
- The names of the key docs, such as `docs/INVARIANTS.md`, so the agent knows they exist.

Estimate tokens as bytes divided by 4. An always-on layer above a few thousand tokens needs a demotion pass.

## Demotion checklist

For each block, ask in order:

1. Does nearly each turn use it? Then it stays.
2. Does it apply only to certain files? Then make it a glob rule, such as `globs: ["programs/**"]`.
3. Does it apply only to certain tasks? Then make it a skill, an agent-requested rule, or a doc behind the map.
4. Is it a reason or history? Then write an ADR.
5. Is it reference detail? Then move it to `docs/` and link it from the map.

Demotion is not deletion. The always-on layer keeps the pointer, not the payload.

## Glob rules

Use one domain per rule file with tight globs. A rule that attaches everywhere is always-on in disguise. In a monorepo, nest `.cursor/rules/` beside the code it governs. A glob rule stays invisible until a matching file opens, so anything the agent needs during planning belongs in the map.

## Format

`AGENTS.md` is portable across tools. `.cursor/rules/*.mdc` is native and supports metadata. `.cursorrules` is legacy. In an existing repo, keep the current mechanism and audit the size before you migrate. A move of bloat between files is not a demotion.

`scripts/lint.sh <project>` reports the always-on size. Record it on each maintenance pass, and treat unexplained growth as you treat an unexplained new dependency.
