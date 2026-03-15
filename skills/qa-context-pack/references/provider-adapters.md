# Provider Adapters

Use provider scripts to keep the main workflow decoupled from external systems.
In Codex chat, prefer MCP-native tools when available and keep these scripts as execution fallbacks.

## Provider Selection

Set these environment variables before running `scripts/commit_context_pack.sh`:

- `ISSUES_PROVIDER` (default: `local_keys`)
- `PR_PROVIDER` (default: `github`)
- `CI_PROVIDER` (default: `github_actions`)
- Optional adapter commands:
  - `JIRA_MCP_LOOKUP_CMD` when `ISSUES_PROVIDER=jira`
  - `GITHUB_MCP_PR_LOOKUP_CMD` when `PR_PROVIDER=github`
  - `GITHUB_MCP_CI_LOOKUP_CMD` when `CI_PROVIDER=github_actions`
  - `ADO_MCP_PR_LOOKUP_CMD` when `PR_PROVIDER=ado`
  - `ADO_MCP_CI_LOOKUP_CMD` when `CI_PROVIDER=ado_pipelines`

Examples:

```bash
ISSUES_PROVIDER=none PR_PROVIDER=github CI_PROVIDER=github_actions \
  scripts/commit_context_pack.sh HEAD~1
```

```bash
ISSUES_PROVIDER=jira PR_PROVIDER=ado CI_PROVIDER=ado_pipelines \
  scripts/commit_context_pack.sh <sha>
```

```bash
ISSUES_PROVIDER=jira JIRA_MCP_LOOKUP_CMD='jira-mcp-lookup' \
  scripts/commit_context_pack.sh <sha>
```

## Provider Script Contract

- Location: `scripts/providers/<category>/<provider>.sh`
- Categories: `issues`, `pr`, `ci`
- Input via environment:
  - `COMMIT_CONTEXT_ANCHOR`
  - `COMMIT_CONTEXT_SHA`
  - `COMMIT_CONTEXT_REPO_SLUG`
  - `COMMIT_CONTEXT_SUBJECT`
  - `COMMIT_CONTEXT_BODY`
- Output: plain text content for one section body.
- Failure behavior: print `Unavailable: <reason>` and exit 0 whenever possible.

## Migration Path to MCP

When moving a provider to MCP:

1. Keep provider script path and name stable.
2. Replace internal API calls with MCP tool calls.
3. Keep output shape unchanged so orchestrator remains untouched.

For Jira-specific adapter details, see `references/jira-mcp-integration.md`.
For GitHub and ADO adapter details, see `references/pr-ci-mcp-integration.md`.
