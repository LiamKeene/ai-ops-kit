# Input Resolution

Use this file to resolve user-provided anchors into one commit SHA before running the context pack workflow.

## Accepted Anchors

1. Commit SHA or git ref (for example `a1b2c3d`, `HEAD~2`, `main`).
2. Pull request number or URL.
3. File path with optional line number (for example `src/app.ts:42`).
4. Ticket key (for example `ABC-123`) when commit linkage is available.
5. Conversational reference to a previously discussed change when context is clear.

## Resolution Precedence

When multiple anchors are present, resolve in this order:

1. Commit SHA/ref
2. Pull request
3. File and optional line
4. Ticket key
5. Conversational context

Prefer deterministic anchors over inferred anchors.

## Resolution Rules

- Normalize all successful resolutions to a full commit SHA.
- If an anchor resolves to multiple commits, return an ambiguity result and ask the user to choose.
- If an anchor resolves to no commits, request a new anchor.
- If conversational context is stale or unclear, treat it as unresolved and ask for a concrete anchor.

## Suggested Prompts for Ambiguity

- "I found multiple matching commits. Which one should I use?"
- "I could not resolve that reference to a commit. Please provide a SHA/ref, file and line, PR, or ticket key."
