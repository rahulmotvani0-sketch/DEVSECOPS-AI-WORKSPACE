#!/usr/bin/env bash
set -euo pipefail

repo="${GITHUB_REPOSITORY:-rahulmotvani0-sketch/DEVSECOPS-AI-WORKSPACE}"
output=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --repo)
      repo="$2"
      shift 2
      ;;
    --output)
      output="$2"
      shift 2
      ;;
    *)
      echo "usage: $0 [--repo owner/name] [--output path]" >&2
      exit 2
      ;;
  esac
done

command -v gh >/dev/null || { echo "gh CLI is required" >&2; exit 1; }
command -v jq >/dev/null || { echo "jq is required" >&2; exit 1; }

repo_json="$(gh api "repos/${repo}")"
owner="$(jq -r '.owner.login' <<<"$repo_json")"
release_count="$(gh api --paginate "repos/${repo}/releases?per_page=100" --jq '.[].id' | wc -l | tr -d ' ')"
merged_pr_count="$(gh api "search/issues?q=repo:${repo}+is:pr+is:merged" --jq '.total_count')"
open_issue_count="$(gh api "search/issues?q=repo:${repo}+is:issue+is:open" --jq '.total_count')"
contributor_count="$(gh api "repos/${repo}/contributors?per_page=100" --paginate --jq '.[].login' | sort -u | wc -l | tr -d ' ')"
release_downloads="$(gh api --paginate "repos/${repo}/releases?per_page=100" --jq '.[] | .assets[] | .download_count' | awk '{sum += $1} END {print sum + 0}')"
generated_at="$(date -u +%Y-%m-%dT%H:%M:%SZ)"

json="$(jq -n \
  --arg generated_at "$generated_at" \
  --arg repository "$repo" \
  --arg owner "$owner" \
  --arg default_branch "$(jq -r '.default_branch' <<<"$repo_json")" \
  --arg visibility "$(jq -r '.visibility' <<<"$repo_json")" \
  --argjson releases "$release_count" \
  --argjson merged_prs "$merged_pr_count" \
  --argjson open_issues "$open_issue_count" \
  --argjson contributors "$contributor_count" \
  --argjson release_downloads "$release_downloads" \
  '{generated_at:$generated_at,repository:$repository,owner:$owner,visibility:$visibility,default_branch:$default_branch,observed:{releases:$releases,merged_pull_requests:$merged_prs,open_issues:$open_issues,contributors_endpoint_unique_logins:$contributors,release_asset_downloads:$release_downloads},interpretation:"Source-system snapshot only; zero is an observed count, not evidence of absence outside GitHub."}')"

if [[ -n "$output" ]]; then
  printf '%s\n' "$json" > "$output"
else
  printf '%s\n' "$json"
fi
