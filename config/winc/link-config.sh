#!/usr/bin/env bash
set -eu

source_dir="$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
source_path="$source_dir/config.json"
target_dir="$HOME/Library/Application Support/winc"
target_path="$target_dir/config.json"

if [[ ! -f "$source_path" ]]; then
    printf 'Missing source: %s\n' "$source_path" >&2
    exit 1
fi

if [[ -L "$target_path" ]]; then
    if [[ "$target_path" -ef "$source_path" ]]; then
        printf 'Already linked: %s\n' "$target_path"
        exit 0
    fi
    printf 'Not replacing an existing link: %s\n' "$target_path" >&2
    exit 1
fi

mkdir -p -- "$target_dir"
if [[ -e "$target_path" ]]; then
    if [[ ! -f "$target_path" ]] || ! cmp -s "$source_path" "$target_path"; then
        printf 'Not replacing differing config: %s\n' "$target_path" >&2
        exit 1
    fi
    temp_dir="$(mktemp -d "$target_dir/.link-config.XXXXXX")"
    trap 'rm -f -- "$temp_dir/config.json"; rmdir -- "$temp_dir"' EXIT
    ln -s -- "$source_path" "$temp_dir/config.json"
    mv -fh -- "$temp_dir/config.json" "$target_path"
else
    ln -s -- "$source_path" "$target_path"
fi
printf 'Linked: %s -> %s\n' "$target_path" "$source_path"
