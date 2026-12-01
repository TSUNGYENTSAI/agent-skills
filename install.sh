#!/usr/bin/env bash
# Link every skill in this repository into the Codex and Claude Code user skill
# directories, so both agents read this checkout directly. Re-run after adding,
# renaming or removing a skill; `git pull` alone updates existing skills.
set -euo pipefail

repo_skills="$(cd "$(dirname "${BASH_SOURCE[0]}")/skills" && pwd)"
# Space-separated override, e.g. AGENT_SKILLS_DIRS="$HOME/.agents/skills".
read -r -a targets <<< "${AGENT_SKILLS_DIRS:-$HOME/.agents/skills $HOME/.claude/skills}"
status=0

for target in "${targets[@]}"; do
  mkdir -p "$target"

  # Remove links to skills that no longer exist in this repository.
  for link in "$target"/*; do
    [[ -L "$link" ]] || continue
    dest="$(readlink "$link")"
    if [[ "$dest" == "$repo_skills"/* && ! -e "$dest" ]]; then
      rm "$link"
      echo "removed stale  $link"
    fi
  done

  for skill in "$repo_skills"/*/; do
    skill="${skill%/}"
    name="$(basename "$skill")"
    link="$target/$name"
    if [[ -L "$link" ]]; then
      [[ "$(readlink "$link")" == "$skill" ]] && { echo "ok             $link"; continue; }
      ln -sfn "$skill" "$link"
      echo "relinked       $link"
    elif [[ -e "$link" ]]; then
      echo "CONFLICT       $link exists and is not a link; move it aside and re-run" >&2
      status=1
    else
      ln -s "$skill" "$link"
      echo "linked         $link"
    fi
  done
done

exit "$status"
