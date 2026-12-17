---
name: graphiq-first
description: "Use when: saving AI tokens, answering architecture or codebase questions, tracing dependencies or data flow, planning code edits, or checking graphify-out/graph.json before reading many files."
---

# GraphIQ First

Use this workflow to reduce token usage by consulting GraphIQ's knowledge graph before broad code reads.

## Workflow

1. Check whether `graphify-out/graph.json` exists in the workspace.
2. If it exists, use GraphIQ graph context to find relevant files, symbols, routes, tables, concepts, and relationships.
3. Read only the source files needed to confirm behavior or make the requested edit.
4. If the graph is missing, suggest `@graph /build`.
5. If the graph may be stale, suggest `@graph /update`.

## Rules

- Do not load the entire graph JSON into a prompt.
- Prefer focused graph queries, path lookups, node explanations, and visual graph inspection.
- Use normal source reads after GraphIQ identifies the likely files and symbols.
- If GraphIQ does not contain enough context, say so and continue with targeted workspace search.
