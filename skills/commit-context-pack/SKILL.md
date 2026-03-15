---
name: commit-context-pack
description: "Find commits or branches matching a Jira ticket number (e.g., LDOS-1234), retrieve the diff, and explain the changes made."
---

# Commit Context Pack

## Input

Accepts a Jira ticket number in the format `LDOS-1234`.

## Workflow

1. Search for commits and branches containing the ticket number.
2. Retrieve the full diff for the matching commit or branch.
3. Explain the changes in clear, concise terms.

## Output

Provide:
- **Commit/Branch**: SHA, author, date, and commit message
- **Diff**: Complete diff of changes
- **Explanation**: Summary of what changed and why

