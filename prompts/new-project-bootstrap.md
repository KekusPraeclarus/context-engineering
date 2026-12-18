---
name: new-project-bootstrap
description: Run to set up context engineering for a new project.
---

# New Project Bootstrap

Analyse this codebase and write the first context files.

1. Create ./docs/ with these files. Start each one from its template.
   - README.md: the context map and the entry point for an agent. Use the [context map template](~/.cursor/skills/context-engineering/templates/context-map.md). State what to read first, what to read only when needed, and what to leave alone.
   - ARCHITECTURE.md: the system overview, the directory tree, and the boundaries. Use the [architecture template](~/.cursor/skills/context-engineering/templates/architecture.md).
   - TECHNICAL-SPEC.md: the goal, the deliverables, the stack, and the open questions. Use the [technical spec template](~/.cursor/skills/context-engineering/templates/technical-spec.md).

   Adapt each structure to the project. Add each section that helps a reader who sees the project for the first time. Delete each section that stays empty.

2. For each major subdirectory, create ./docs/architecture/[name].md with:
   - The purpose of the module.
   - The design patterns in use.
   - The key abstractions.
   - The source files to read before an edit.
   - The known traps and the security-sensitive boundaries.

   Keep ./docs/architecture/ in order with a short index file. Make sure a new session can find the correct file quickly.

3. Add frontmatter to each important doc, as [the conventions](~/.cursor/skills/context-engineering/refs/conventions.md#frontmatter) set out. Give each entry in the context map the condition to read it.

4. Find each niche technology that needs a [knowledge file](./knowledge-file-bootstrap.md). List them for research.

5. If the project moves funds, applies access control, or has correctness properties where a small fault is expensive, create docs/INVARIANTS.md. See [invariants bootstrap](./invariants-bootstrap.md). Skip this step for CRUD work, prototypes, and UI work.

Write what the code shows. Mark each statement that you infer, and each question that you cannot answer from the code, as open. An invented fact in a context file is worse than a gap, because a later agent trusts it.

Keep secrets, credentials, tokens, private keys, and customer data out of every context file.

Finish with the list of files that you created, and the list of open questions for me.
