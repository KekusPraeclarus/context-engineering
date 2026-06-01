---
name: directory-investigation
description: Run when entering an unfamiliar area of the codebase.
---

# Directory Investigation

Analyse the architecture of [DIRECTORY] and its subdirectories:

1. Identify design patterns, key abstractions, and interfaces
2. Give a brief overview of what this section of the code does
3. Document dependencies and their purposes
4. Note naming conventions and code organisation
5. Flag any gotchas or non-obvious behaviours
6. Flag security-sensitive boundaries, trust assumptions, and data exposure risks
7. Note when an agent should and should not read this document

Create or update a ./docs/architecture/ file capturing this knowledge.
Include the module's purpose, architectural decisions, and common patterns.
Add concise frontmatter when it helps future agents decide whether to read the file.
If unsure of something, ask me rather than make assumptions