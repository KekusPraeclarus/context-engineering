---
description: <One sentence an agent can use to decide whether to read this file.>
status: active
last_verified: YYYY-MM-DD
---

# Architecture

## Overview

<!-- What the system does, and how the parts fit. Keep it to the level that a
     new agent needs before it opens a file. -->

## Directory Tree

<!-- The top levels only, with one line per entry. Give the purpose, not the
     content. -->

```text
<tree>
```

## Components

<!-- One short section per major component: its responsibility, and the module
     doc that holds the detail. -->

- **<Component>**: <responsibility>. Detail in `docs/architecture/<file>.md`.

## Boundaries

<!-- Where the system meets something that it does not control: a user, a
     network, a chain, a third-party API, another team's service. Name the
     trust level of each side. -->

## Dependency Direction

<!-- The layers or modules, and which may depend on which. A review checks
     each import against this list. -->

## Data Flow

<!-- The path of the important data through the components. Name the point
     where each validation happens. -->

## Deployment Reality

<!-- Where the code runs, what it depends on at runtime, and which environments
     exist. An agent guesses this wrong without a statement. -->
