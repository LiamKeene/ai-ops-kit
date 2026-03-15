#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=/dev/null
source "$script_dir/../../lib/common.sh"

repo_slug="${COMMIT_CONTEXT_REPO_SLUG:-}"
sha="${COMMIT_CONTEXT_SHA:-}"

if [[ -z "$repo_slug" ]]; then
  echo "Unavailable: repository origin is not a GitHub remote."
  exit 0
fi

# MCP-first path:
#   GITHUB_MCP_CI_LOOKUP_CMD <repo-slug> <sha>
# expected one line: provider<TAB>status<TAB>url
if [[ -n "${GITHUB_MCP_CI_LOOKUP_CMD:-}" ]]; then
  line="$(bash -lc "$GITHUB_MCP_CI_LOOKUP_CMD \"$repo_slug\" \"$sha\"" 2>/dev/null | head -n 1 || true)"
  if [[ -z "$line" ]]; then
    echo "Unavailable: GitHub MCP CI lookup returned no data."
    exit 0
  fi

  provider="$(printf '%s' "$line" | cut -f1)"
  state="$(printf '%s' "$line" | cut -f2)"
  url="$(printf '%s' "$line" | cut -f3)"
  printf '%s - %s - %s\n' "${provider:-GitHub}" "${state:-<no status>}" "${url:-<no link>}"
  exit 0
fi

if ! has_cmd gh; then
  echo "Unavailable: GitHub CLI (gh) is not installed."
  exit 0
fi

if ! gh auth status -h github.com >/dev/null 2>&1; then
  echo "Unavailable: gh is not authenticated for github.com."
  exit 0
fi

state="$(gh api "repos/$repo_slug/commits/$sha/status" --jq '.state // ""' 2>/dev/null || true)"
url="$(gh api "repos/$repo_slug/commits/$sha/status" --jq '.statuses[0].target_url // ""' 2>/dev/null || true)"

if [[ -z "$state" ]]; then
  echo "Unavailable: no GitHub commit status found for this commit."
  exit 0
fi

printf 'GitHub Actions - %s - %s\n' "$state" "${url:-<no link>}"
