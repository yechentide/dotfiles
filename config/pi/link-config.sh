#!/usr/bin/env bash
set -eu

source_dir="$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
target_dir="${PI_CODING_AGENT_DIR:-$HOME/.pi/agent}"

for source_path in "$source_dir"/*; do
    [[ -f "$source_path" ]] || continue
    name="${source_path##*/}"
    case "$name" in
        "${BASH_SOURCE[0]##*/}") continue ;;
        catppuccin-mocha-sapphire.json) target_path="$target_dir/themes/$name" ;;
        *) target_path="$target_dir/$name" ;;
    esac

    if [[ -e "$target_path" || -L "$target_path" ]]; then
        printf 'Skipped existing: %s\n' "$target_path"
        continue
    fi

    mkdir -p -- "${target_path%/*}"
    ln -s -- "$source_path" "$target_path"
    printf 'Linked: %s -> %s\n' "$target_path" "$source_path"
done
