# Jira MCP Integration

Prefer MCP-native Jira enrichment in Codex chat sessions. Use the script adapter only when running the shell orchestrator directly.

## MCP-Native Setup (Preferred)

Register Atlassian MCP once:

```bash
codex mcp add atlassian --url https://mcp.atlassian.com/v1/mcp
```

Verify:

```bash
codex mcp list
```

In Codex chat, the skill can then call Jira MCP tools directly to enrich issue keys.

## Script Mode Fallback (Optional)

When running `scripts/commit_context_pack.sh` in a terminal, keep provider decoupling by setting:

- `ISSUES_PROVIDER=jira`
- `JIRA_MCP_LOOKUP_CMD=<command-prefix>`

`JIRA_MCP_LOOKUP_CMD` must accept one Jira key argument and print one tab-separated line:

`summary<TAB>status<TAB>assignee<TAB>url`

Example:

```bash
export ISSUES_PROVIDER=jira
export JIRA_MCP_LOOKUP_CMD='jira-mcp-lookup'
bash skills/commit-context-pack/scripts/commit_context_pack.sh HEAD~1
```

If the commit contains `LDOS-971`, the script runs:

```bash
jira-mcp-lookup LDOS-971
```

## Adapter Strategy

Point `JIRA_MCP_LOOKUP_CMD` to a thin wrapper script that:

1. Calls your Jira MCP server/tool.
2. Maps the response to tab-separated output.
3. Returns nothing or non-zero on lookup failures.

## Fallback Behavior

- If `JIRA_MCP_LOOKUP_CMD` is not set, keys are listed with `Unavailable` reasons.
- If lookup returns no data, each key gets `Unavailable: Jira MCP lookup returned no data`.
