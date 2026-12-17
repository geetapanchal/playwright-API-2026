---
applyTo: "**/graphify-out/**"
---

# Do NOT read or attach files from graphify-out/

This folder contains the GraphIQ knowledge graph (graph.json, graph.html).
These files can be very large (10,000–100,000+ tokens) and should NEVER be read, opened, or attached as context.

Instead, use focused GraphIQ queries that return only a small, budget-capped slice:

- `@graph <your question>` — retrieves ~300-500 tokens of relevant nodes and edges
- `@graph /explain <NodeName>` — explains one symbol and its neighborhood
- `@graph /path <From> <To>` — shortest path between two concepts
- `@graph /stats` — graph overview without loading the file

These queries are cheap. Reading graph.json directly consumes more tokens with small tasks.

Always give the output summary in brief bullet points.
