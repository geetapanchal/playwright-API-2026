---
name: GraphIQ First
alwaysApply: true
---

# GraphIQ First

This workspace has a GraphIQ knowledge graph (`graphify-out/graph.json`) that indexes code, SQL, docs, and media into a queryable graph.

Before broad codebase reads, architecture questions, dependency tracing, or planning an edit, use the GraphIQ MCP tools instead of reading many files:

- `graph_stats` — confirms the graph is built, without loading it.
- `graph_query` — ask a natural-language question, returns a small token-budgeted slice of relevant nodes/edges.
- `graph_explain` — explain one symbol (function, class, table, route) and its neighborhood.
- `graph_path` — shortest path between two named nodes (e.g. a controller and a database table).

Rules:
- NEVER open, read, or attach `graphify-out/graph.json` directly. It can be 10,000-100,000+ tokens; the MCP tools return only a small, relevant slice.
- If `graph_stats` reports no graph, tell the user to run "PSLGraphIQ: Build / Rebuild Knowledge Graph" in VS Code.
- Use the GraphIQ tool output to identify the right files/symbols, then read only those files for the actual edit.
