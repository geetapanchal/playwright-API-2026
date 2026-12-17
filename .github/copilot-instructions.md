# Copilot Instructions

<!-- graphiq-token-saver:start -->
## GraphIQ Token-Saving Workflow

Before non-trivial code explanations, architecture questions, data-flow analysis, dependency tracing, or code edits, check whether `graphify-out/graph.json` exists in the workspace.

If the graph exists, use GraphIQ as a **focused lookup tool** — never read or attach the full graph.json:

### How to do a focused lookup

1. **Ask a question:** `@graph how does authentication work?` — returns only ~300-500 tokens of relevant nodes/edges.
2. **Explain a symbol:** `@graph /explain AuthService` — returns the node and its 1-hop neighborhood.
3. **Trace a path:** `@graph /path UserController Database` — returns only the shortest connection.
4. **Check stats:** `@graph /stats` — confirms the graph is built without loading it.

### Rules

- **NEVER** open, read, or attach `graphify-out/graph.json` as file context. It can be large and wastes tokens.
- **NEVER** paste graph JSON into a prompt. Use `@graph` queries which return a budget-capped slice.
- **DO** use the graph query result to identify which source files to read, then open only those files.
- **DO** suggest `@graph /build` if the graph is missing, or `@graph /update` if it may be stale.

A focused graph query costs ~300-500 tokens. Reading graph.json directly can cost 10,000-100,000+ tokens. Always prefer the query.
<!-- graphiq-token-saver:end -->
