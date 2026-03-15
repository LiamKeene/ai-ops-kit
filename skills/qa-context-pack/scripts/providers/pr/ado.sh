#!/usr/bin/env bash
set -euo pipefail

sha="${COMMIT_CONTEXT_SHA:-}"

# MCP path:
#   ADO_MCP_PR_LOOKUP_CMD <sha>
# first output line: pr_id<TAB>title<TAB>url
# remaining lines: already-formatted review lines (optional)
if [[ -n "${ADO_MCP_PR_LOOKUP_CMD:-}" ]]; then
  raw="$(bash -lc "$ADO_MCP_PR_LOOKUP_CMD \"$sha\"" 2>/dev/null || true)"
  first_line="$(printf '%s\n' "$raw" | head -n 1)"
  review_lines="$(printf '%s\n' "$raw" | tail -n +2)"

  if [[ -n "$first_line" ]]; then
    pr_id="$(printf '%s' "$first_line" | cut -f1)"
    pr_title="$(printf '%s' "$first_line" | cut -f2)"
    pr_url="$(printf '%s' "$first_line" | cut -f3)"

    printf 'PR #%s - %s\n' "${pr_id:-<no id>}" "${pr_title:-<no title>}"
    printf '%s\n' "${pr_url:-<no url>}"
    echo ""
    echo "Review comments:"
    if [[ -n "$review_lines" ]]; then
      printf '%s\n' "$review_lines"
    else
      echo "Unavailable: no review comments found"
    fi
    exit 0
  fi

  echo "Unavailable: ADO MCP PR lookup returned no data."
  exit 0
fi

echo "Unavailable: Azure DevOps PR provider requires ADO_MCP_PR_LOOKUP_CMD."
