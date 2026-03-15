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
#   GITHUB_MCP_PR_LOOKUP_CMD <repo-slug> <sha>
# first output line: pr_number<TAB>title<TAB>url
# remaining lines: already-formatted review lines (optional)
if [[ -n "${GITHUB_MCP_PR_LOOKUP_CMD:-}" ]]; then
  raw="$(bash -lc "$GITHUB_MCP_PR_LOOKUP_CMD \"$repo_slug\" \"$sha\"" 2>/dev/null || true)"
  first_line="$(printf '%s\n' "$raw" | head -n 1)"
  review_lines="$(printf '%s\n' "$raw" | tail -n +2)"

  if [[ -n "$first_line" ]]; then
    pr_number="$(printf '%s' "$first_line" | cut -f1)"
    pr_title="$(printf '%s' "$first_line" | cut -f2)"
    pr_url="$(printf '%s' "$first_line" | cut -f3)"

    printf 'PR #%s - %s\n' "${pr_number:-<no id>}" "${pr_title:-<no title>}"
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

  echo "Unavailable: GitHub MCP PR lookup returned no data."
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

pr_number="$(gh api "repos/$repo_slug/commits/$sha/pulls" --jq 'if length > 0 then .[0].number else "" end' 2>/dev/null || true)"
if [[ -z "$pr_number" ]]; then
  echo "Unavailable: no linked pull request found for this commit on GitHub."
  exit 0
fi

pr_title="$(gh api "repos/$repo_slug/pulls/$pr_number" --jq '.title // ""' 2>/dev/null || true)"
pr_url="$(gh api "repos/$repo_slug/pulls/$pr_number" --jq '.html_url // ""' 2>/dev/null || true)"
pr_reviews="$(gh api "repos/$repo_slug/pulls/$pr_number/reviews" --jq 'if length == 0 then "" else .[:5] | map("- " + (.user.login // "unknown") + " (" + (.state // "COMMENTED") + ")") | .[] end' 2>/dev/null || true)"

printf 'PR #%s - %s\n' "$pr_number" "${pr_title:-<no title>}"
printf '%s\n' "${pr_url:-<no url>}"
echo ""
echo "Review comments:"
if [[ -n "$pr_reviews" ]]; then
  printf '%s\n' "$pr_reviews"
else
  echo "Unavailable: no review comments found"
fi
