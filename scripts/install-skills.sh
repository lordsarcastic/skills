#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
codex_dest="${CODEX_HOME:-$HOME/.codex}/skills"
claude_dest="$HOME/.claude/skills"

printf 'AI assistant instruction installer\n'
printf 'Best supported target: Codex skills\n'
printf 'Repository: %s\n\n' "$repo_root"

printf 'Choose an install destination:\n'
printf '  1) Codex skills [%s] (recommended)\n' "$codex_dest"
printf '  2) Claude/custom instructions [%s] (manual integration may still be needed)\n' "$claude_dest"
printf '  3) Custom path\n'
printf '\nSelection [1]: '
read -r selection

case "${selection:-1}" in
  1)
    destination="$codex_dest"
    ;;
  2)
    destination="$claude_dest"
    ;;
  3)
    printf 'Install destination: '
    read -r destination
    if [ -z "$destination" ]; then
      printf 'A custom destination is required.\n' >&2
      exit 1
    fi
    ;;
  *)
    printf 'Invalid selection: %s\n' "$selection" >&2
    exit 1
    ;;
esac

destination="${destination/#\~/$HOME}"

skills=()
while IFS= read -r skill; do
  skills+=("$skill")
done < <(
  find "$repo_root" -maxdepth 2 -mindepth 2 -name SKILL.md -print \
    | sed "s#${repo_root}/##; s#/SKILL.md##" \
    | sort
)

if [ "${#skills[@]}" -eq 0 ]; then
  printf 'No skills found in %s\n' "$repo_root" >&2
  exit 1
fi

printf '\nThe following skills will be installed:\n'
for skill in "${skills[@]}"; do
  printf '  - %s\n' "$skill"
done

printf '\nCreate/update skills in %s? [Y/n]: ' "$destination"
read -r confirm
case "${confirm:-Y}" in
  y|Y|yes|YES|Yes) ;;
  *)
    printf 'Install cancelled.\n'
    exit 0
    ;;
esac

mkdir -p "$destination"

for skill in "${skills[@]}"; do
  rm -rf "$destination/$skill"
  cp -R "$repo_root/$skill" "$destination/$skill"
done

printf '\nInstalled %d skills to %s\n' "${#skills[@]}" "$destination"
printf 'Note: these instruction packs are best used with Codex skill support. Other assistants may require manual references or imports.\n'
