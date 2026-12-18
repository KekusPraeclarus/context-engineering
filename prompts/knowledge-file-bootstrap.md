---
name: knowledge-file-bootstrap
description: Run when the project adopts a technology that a model can get wrong.
---

# Knowledge File Bootstrap

Create a knowledge file for [TECHNOLOGY]. Follow [the knowledge file conventions](~/.cursor/skills/context-engineering/refs/conventions.md#knowledge-files).

1. Research current official sources. Do not rely on training data for a recent or niche technology.
2. Record the concepts, relationships, and patterns that this project uses, and only those.
3. Link to working code in this project rather than inventing examples.
4. Record the common traps, and each place where a model writes plausible but wrong code: a renamed API, a changed default, a deprecated method.
5. Record the version that the project uses, and the date of each source.

Cite the source for each claim. Mark each claim that you did not verify against the code or the official docs.

Show me the draft before you save it to docs/knowledge/[technology-name].md. Start from the [template](~/.cursor/skills/context-engineering/templates/knowledge-file.md). Split it by subtopic above about 20KB.
