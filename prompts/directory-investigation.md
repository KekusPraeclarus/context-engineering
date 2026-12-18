---
name: directory-investigation
description: Run when you enter an unfamiliar area of the codebase.
---

# Directory Investigation

Analyse the architecture of [DIRECTORY] and its subdirectories.

1. Find the design patterns, the key abstractions, and the interfaces.
2. Give a short statement of what this part of the code does.
3. Record the dependencies, and the purpose of each one.
4. Record the naming conventions and the code organisation.
5. Report each trap and each behaviour that the code does not show clearly.
6. Report the security-sensitive boundaries, the trust assumptions, and the data exposure risks.
7. Name the entry points, which are the files that a reader must open first to follow the main flow.

Create or update a file in ./docs/architecture/ with this knowledge. Include the purpose of the module, the architectural decisions, and the common patterns. Add frontmatter, and add an entry to the architecture index with the condition to read the file.

Read the code before you write each statement. Mark each statement that you infer from a name rather than from the code.

Ask me about anything that stays unclear. Do not guess.
