---
name: new-project-bootstrap
description: Run when setting up context engineering for a new project.
---

# New Project Bootstrap

Analyse this codebase and create initial context files:

1. Create ./docs/ with:
   - `TECHNICAL-SPEC.md` - North star, deliverables, tech stack, open questions/decisions
   - `ARCHITECTURE.md` - Architecture overview, high-level directory tree, system boundaries.
   - `README.md` - Context map and agent entry point. Explain what to read first, what to read only when needed, and how to keep these files [updated](context-maintenance.md).

   These docs' structures can be flexible - adapt it on a project-by-project basis. Include any sections that you think you'd find useful if you were reading this project for the first time.

2. For each major subdirectory, create ./docs/architecture/[comprehensive-name].md files with:
   - Module purpose and responsibility
   - Design patterns used
   - Key abstractions
   - Important source files to inspect before editing
   - Known gotchas and security-sensitive boundaries

   Keep the architecture directory organised with a concise index file. Ensure that a fresh session can easily find what it's looking for

3. Add lightweight frontmatter to important docs when useful:
   - `description`
   - `scope`
   - `status`
   - `last_verified`
   - `read_when`
   - `do_not_read_when`

4. Identify any niche technologies that need [knowledge files](./knowledge-file-bootstrap.md) and list them for manual research.

Do not include secrets, credentials, tokens, private keys, or customer data in context files.