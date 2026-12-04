#!/usr/bin/env bash
# Run a fresh CLI review using the bundled pre or post prompt.
# WI_REVIEWER: codex (default) or claude
# WI_REVIEW_DIR: Git-ignored directory relative to the repository root (.review)
# WI_REVIEW_LANG: report language (defaults to the work item's language)
set -euo pipefail

fail() { printf '%s\n' "$*" >&2; exit 1; }

if [[ $# -ne 2 || ( "$1" != pre && "$1" != post ) ]]; then
  fail "usage: $(basename "$0") <pre|post> <work-item-id>"
fi
mode="$1"
id="$2"
[[ "$id" =~ ^[A-Za-z0-9._-]+$ && "$id" != "." && "$id" != ".." ]] ||
  fail "invalid work item id: $id"

reviewer="${WI_REVIEWER:-codex}"
case "$reviewer" in
  codex|claude) ;;
  *) fail "unsupported WI_REVIEWER: $reviewer (use codex or claude)" ;;
esac

review_base="${WI_REVIEW_DIR:-.review}"
[[ "$review_base" =~ ^[A-Za-z0-9._-]+(/[A-Za-z0-9._-]+)*$ &&
   "/$review_base/" != *"/./"* && "/$review_base/" != *"/../"* ]] ||
  fail "WI_REVIEW_DIR must be a relative path without . or .. components"

skill_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
repo_root="$(git rev-parse --show-toplevel)"
cd -P "$repo_root"
repo_root="$PWD"
dir_rel="$review_base/$id"
dir="$repo_root/$dir_rel"

[[ -d "$dir" && "$(cd -P "$dir" && pwd -P)" == "$dir" ]] ||
  fail "review directory is missing or uses a symbolic link: $dir_rel"

git check-ignore -q --no-index -- "$dir_rel/" ||
  fail "review directory is not ignored by Git: $dir_rel/"

# Check all known artifacts, including outputs, so per-file ignore rules cannot
# accidentally leave part of the review bundle visible to Git.
for file in workitem.md refs.md missing.md summary.md impl.md diff.patch; do
  [[ ! -L "$dir/$file" ]] || fail "symbolic links are unsupported: $dir_rel/$file"
  git check-ignore -q -- "$dir_rel/$file" ||
    fail "not ignored by Git (or already tracked): $dir_rel/$file"
done

required=(workitem.md)
if [[ "$mode" == post ]]; then
  required+=(impl.md diff.patch)
fi
for file in "${required[@]}"; do
  [[ -f "$dir/$file" && -s "$dir/$file" ]] || fail "missing or empty: $dir_rel/$file"
done

command -v "$reviewer" >/dev/null || fail "reviewer CLI not found: $reviewer"
template="$skill_dir/references/goldfish-$mode.md"
prompt="$(<"$template")"
lang="${WI_REVIEW_LANG:-the same language as the work item}"
prompt="${prompt//\{\{DIR\}\}/$dir_rel}"
prompt="${prompt//\{\{LANG\}\}/$lang}"

run_dir="$(mktemp -d "$dir/run-$mode-$reviewer.XXXXXXXX")"
out="$run_dir/report.md"
log="$run_dir/reviewer.log"
for file in "$out" "$log"; do
  git check-ignore -q -- "${file#"$repo_root"/}" ||
    fail "not ignored by Git: ${file#"$repo_root"/}"
done

status=0
case "$reviewer" in
  codex)
    codex -a never exec --ignore-user-config --ignore-rules -s read-only \
      -c 'web_search="disabled"' --ephemeral --output-last-message "$out" "$prompt" \
      </dev/null >"$log" 2>&1 || status=$?
    ;;
  claude)
    claude -p --restricted --strict-mcp-config --tools Read,Glob,Grep \
      --no-session-persistence --permission-mode plan -- "$prompt" \
      </dev/null >"$out" 2>"$log" || status=$?
    ;;
esac

[[ "$status" -eq 0 ]] || fail "$reviewer exited $status; see $log"
[[ -s "$out" ]] || fail "reviewer produced no report; see $log"
printf '%s\n' "$out"
