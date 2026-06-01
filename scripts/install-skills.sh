#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
default_dest="${CODEX_HOME:-$HOME/.codex}/skills"

printf 'Codex skills installer\n'
printf 'Repository: %s\n\n' "$repo_root"
printf 'Install destination [%s]: ' "$default_dest"
read -r destination

destination="${destination:-$default_dest}"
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
