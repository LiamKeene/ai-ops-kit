# PR/CI MCP Integration (GitHub and ADO)

Prefer MCP-native enrichment in Codex chat sessions. Use script adapter commands when running shell scripts directly.

## GitHub

Script providers:

- `PR_PROVIDER=github`
- `CI_PROVIDER=github_actions`

Optional MCP command adapters:

- `GITHUB_MCP_PR_LOOKUP_CMD <repo-slug> <sha>`
  - First line: `pr_id<TAB>title<TAB>url`
  - Remaining lines: review comment lines (already formatted)
- `GITHUB_MCP_CI_LOOKUP_CMD <repo-slug> <sha>`
  - One line: `provider<TAB>status<TAB>url`

If MCP command adapters are not set, GitHub providers fall back to `gh` CLI.

## Azure DevOps

Script providers:

- `PR_PROVIDER=ado`
- `CI_PROVIDER=ado_pipelines`

Required MCP command adapters:

- `ADO_MCP_PR_LOOKUP_CMD <sha>`
  - First line: `pr_id<TAB>title<TAB>url`
  - Remaining lines: review comment lines (already formatted)
- `ADO_MCP_CI_LOOKUP_CMD <sha>`
  - One line: `provider<TAB>status<TAB>url`

If these adapter commands are not set, ADO providers return `Unavailable` with setup guidance.

## Example

```bash
export PR_PROVIDER=github
export CI_PROVIDER=github_actions
export GITHUB_MCP_PR_LOOKUP_CMD='github-mcp-pr-lookup'
export GITHUB_MCP_CI_LOOKUP_CMD='github-mcp-ci-lookup'
bash skills/commit-context-pack/scripts/commit_context_pack.sh HEAD~1
```

```bash
export PR_PROVIDER=ado
export CI_PROVIDER=ado_pipelines
export ADO_MCP_PR_LOOKUP_CMD='ado-mcp-pr-lookup'
export ADO_MCP_CI_LOOKUP_CMD='ado-mcp-ci-lookup'
bash skills/commit-context-pack/scripts/commit_context_pack.sh HEAD~1
```
