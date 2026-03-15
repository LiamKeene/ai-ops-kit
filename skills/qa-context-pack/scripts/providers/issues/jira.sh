#!/usr/bin/env bash
set -euo pipefail

subject="${COMMIT_CONTEXT_SUBJECT:-}"
body="${COMMIT_CONTEXT_BODY:-}"
keys="$(printf '%s\n%s\n' "$subject" "$body" | grep -Eo '[A-Z][A-Z0-9]+-[0-9]+' | sort -u || true)"

if [[ -z "$keys" ]]; then
  echo "Unavailable: no issue keys found in commit subject/body"
  exit 0
fi

if [[ -z "${JIRA_MCP_LOOKUP_CMD:-}" ]]; then
  echo "keys found:"
  while IFS= read -r key; do
    [[ -z "$key" ]] && continue
    printf -- '- %s: Unavailable: set JIRA_MCP_LOOKUP_CMD to enable Jira MCP enrichment\n' "$key"
  done <<< "$keys"
  exit 0
fi

echo "keys found:"
while IFS= read -r key; do
  [[ -z "$key" ]] && continue

  # Command contract:
  # JIRA_MCP_LOOKUP_CMD is a shell command prefix that accepts one issue key arg.
  # Example: JIRA_MCP_LOOKUP_CMD='jira-mcp-lookup'
  # Expected output (single line): summary<TAB>status<TAB>assignee<TAB>url
  line="$(bash -lc "$JIRA_MCP_LOOKUP_CMD \"$key\"" 2>/dev/null | head -n 1 || true)"

  if [[ -z "$line" ]]; then
    printf -- '- %s: Unavailable: Jira MCP lookup returned no data\n' "$key"
    continue
  fi

  summary="$(printf '%s' "$line" | cut -f1)"
  status="$(printf '%s' "$line" | cut -f2)"
  assignee="$(printf '%s' "$line" | cut -f3)"
  url="$(printf '%s' "$line" | cut -f4)"

  summary="${summary:-<no summary>}"
  status="${status:-<no status>}"
  assignee="${assignee:-<unassigned>}"
  url="${url:-<no link>}"

  printf -- '- %s: %s - %s - %s - %s\n' "$key" "$summary" "$status" "$assignee" "$url"
done <<< "$keys"
