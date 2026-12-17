# CLAUDE.md

<!-- graphiq-token-saver:start -->
## GraphIQ Token-Saving Workflow (Claude Code)

This workspace has a GraphIQ knowledge graph (`graphify-out/graph.json`) that indexes code, SQL, docs, and media into a queryable graph. The graph is exposed to Claude Code as an MCP server named `graphiq` (registered in `.mcp.json`), and a `PreToolUse` hook (`.claude/settings.json`) automatically nudges you toward it before search/read tool calls.

Before broad codebase reads, architecture questions, dependency tracing, or planning an edit, use the GraphIQ MCP tools instead of reading many files:

- `graph_stats` — confirms the graph is built, without loading it.
- `graph_query` — ask a natural-language question, returns a small token-budgeted slice of relevant nodes/edges.
- `graph_explain` — explain one symbol (function, class, table, route) and its neighborhood.
- `graph_path` — shortest path between two named nodes (e.g. a controller and a database table).

Rules:
- NEVER open, read, or attach `graphify-out/graph.json` directly. It can be 10,000-100,000+ tokens; the MCP tools return only a small, relevant slice.
- If `graph_stats` reports no graph, tell the user to run "PSLGraphIQ: Build / Rebuild Knowledge Graph" in VS Code.
- Use the GraphIQ tool output to identify the right files/symbols, then read only those files for the actual edit.
- Never auto-load old session notes, completed-task logs, or archived docs as routine context — treat them as zero-token until the user explicitly asks for them.
-- At the end of each response, report the actual measured token usage for that turn (derived from the session's remaining-token counter, e.g. "~2,400 tokens used this turn"), AND a with/without-GraphIQ comparison for that same response (estimate the "without" cost via the equivalent grep + full-file-read path, as done in prior comparisons). This roughly doubles the token cost of every response — the user has explicitly accepted that tradeoff to see savings on every turn.
<!-- graphiq-token-saver:end -->
