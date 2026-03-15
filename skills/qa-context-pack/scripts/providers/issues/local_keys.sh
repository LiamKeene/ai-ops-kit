#!/usr/bin/env bash
set -euo pipefail

subject="${COMMIT_CONTEXT_SUBJECT:-}"
body="${COMMIT_CONTEXT_BODY:-}"
keys="$(printf '%s\n%s\n' "$subject" "$body" | grep -Eo '[A-Z][A-Z0-9]+-[0-9]+' | sort -u || true)"

if [[ -z "$keys" ]]; then
  echo "Unavailable: no issue keys found in commit subject/body"
  exit 0
fi

echo "keys found:"
while IFS= read -r key; do
  [[ -z "$key" ]] && continue
  printf -- '- %s: Unavailable: issue enrichment provider not configured\n' "$key"
done <<< "$keys"
