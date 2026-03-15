#!/usr/bin/env bash
set -euo pipefail

sha="${COMMIT_CONTEXT_SHA:-}"

# MCP path:
#   ADO_MCP_CI_LOOKUP_CMD <sha>
# expected one line: provider<TAB>status<TAB>url
if [[ -n "${ADO_MCP_CI_LOOKUP_CMD:-}" ]]; then
  line="$(bash -lc "$ADO_MCP_CI_LOOKUP_CMD \"$sha\"" 2>/dev/null | head -n 1 || true)"
  if [[ -z "$line" ]]; then
    echo "Unavailable: ADO MCP CI lookup returned no data."
    exit 0
  fi

  provider="$(printf '%s' "$line" | cut -f1)"
  state="$(printf '%s' "$line" | cut -f2)"
  url="$(printf '%s' "$line" | cut -f3)"
  printf '%s - %s - %s\n' "${provider:-Azure DevOps}" "${state:-<no status>}" "${url:-<no link>}"
  exit 0
fi

echo "Unavailable: Azure DevOps CI provider requires ADO_MCP_CI_LOOKUP_CMD."
