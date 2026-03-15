#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: commit_context_pack.sh <sha-or-ref>"
}

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
provider_root="$script_dir/providers"

# shellcheck source=/dev/null
source "$script_dir/lib/common.sh"

run_provider() {
  local category="$1"
  local provider="$2"
  local provider_script="$provider_root/$category/$provider.sh"
  local fallback_script="$provider_root/$category/none.sh"
  local output=""

  if [[ ! -f "$provider_script" ]]; then
    if [[ -f "$fallback_script" ]]; then
      provider_script="$fallback_script"
    else
      printf 'Unavailable: provider script missing for %s (%s)\n' "$category" "$provider"
      return 0
    fi
  fi

  if ! output="$("$provider_script" 2>/dev/null)"; then
    if [[ -f "$fallback_script" && "$provider_script" != "$fallback_script" ]]; then
      output="$("$fallback_script" 2>/dev/null || true)"
    fi
    if [[ -z "${output:-}" ]]; then
      output="Unavailable: provider failed for $category ($provider)"
    fi
  fi

  printf '%s\n' "$output"
}

if [[ $# -lt 1 ]]; then
  usage
  exit 1
fi

anchor="$1"

if ! git rev-parse --git-dir >/dev/null 2>&1; then
  echo "Error: current directory is not a git repository"
  exit 1
fi

if ! sha="$(git rev-parse --verify "$anchor^{commit}" 2>/dev/null)"; then
  echo "Error: unable to resolve '$anchor' to a commit"
  exit 1
fi

author="$(git show -s --format='%an <%ae>' "$sha")"
date="$(git show -s --format='%aI' "$sha")"
subject="$(git show -s --format='%s' "$sha")"
body="$(git show -s --format='%b' "$sha")"
name_status="$(git show --name-status --format='' "$sha")"
numstat="$(git show --numstat --format='' "$sha")"
diff_patch="$(git show --format='' "$sha")"
repo_slug="$(resolve_github_repo)"
issues_provider="${ISSUES_PROVIDER:-local_keys}"
pr_provider="${PR_PROVIDER:-github}"
ci_provider="${CI_PROVIDER:-github_actions}"

export COMMIT_CONTEXT_ANCHOR="$anchor"
export COMMIT_CONTEXT_SHA="$sha"
export COMMIT_CONTEXT_REPO_SLUG="$repo_slug"
export COMMIT_CONTEXT_SUBJECT="$subject"
export COMMIT_CONTEXT_BODY="$body"

printf 'COMMIT\n'
printf 'commit: %s\n' "$sha"
printf 'author: %s\n' "$author"
printf 'date: %s\n' "$date"
printf 'subject: %s\n' "$subject"
printf 'message:\n%s\n\n' "${body:-<none>}"

printf 'CHANGES\n'
printf 'files changed:\n%s\n\n' "${name_status:-<none>}"
printf 'diff stats:\n%s\n\n' "${numstat:-<none>}"
printf 'full diff:\n%s\n\n' "${diff_patch:-<none>}"

printf 'ISSUES\n'
run_provider issues "$issues_provider"
printf '\n'

printf 'PR CONTEXT\n'
run_provider pr "$pr_provider"
printf '\n'

printf 'CI STATUS\n'
run_provider ci "$ci_provider"
printf '\n'

printf 'NOTES\n'
printf -- '- Anchor resolved from %s to %s\n' "$anchor" "$sha"
printf -- '- Providers: issues=%s, pr=%s, ci=%s\n' "$issues_provider" "$pr_provider" "$ci_provider"
if [[ -n "$repo_slug" ]]; then
  printf -- '- Repository slug from origin: %s\n' "$repo_slug"
else
  printf -- '- Repository slug unresolved from origin remote\n'
fi
