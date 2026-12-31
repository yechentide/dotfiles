#!/usr/bin/env bash
set -eu

if [[ $# -ne 0 ]]; then
    printf 'Usage: %s (run from the target project directory)\n' "$0" >&2
    exit 2
fi

source_dir="$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
target_dir="$PWD"

for skill_dir in "$source_dir"/*/; do
    [[ -f "$skill_dir/SKILL.md" ]] || continue
    skill_dir="${skill_dir%/}"
    target_path="$target_dir/${skill_dir##*/}"

    if [[ -e $target_path || -L $target_path ]]; then
        printf 'Skipped existing: %s\n' "$target_path"
        continue
    fi

    ln -s -- "$skill_dir" "$target_path"
    printf 'Linked: %s -> %s\n' "$target_path" "$skill_dir"
done
