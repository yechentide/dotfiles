#!/usr/bin/env bash
# shellcheck disable=SC1091
set -eu

########## ########## ########## ########## ########## ##########
# load constants
set +u
if [[ -z $ROOT_DIR ]]; then
    dotfiles_dir="$(cd "$(dirname "$0")"; pwd)"
    declare -r dotfiles_dir
    source "$dotfiles_dir/00_constants.sh"
fi
set -u
########## ########## ########## ########## ########## ##########

force=false
if [[ $# -gt 1 ]]; then
    printf 'Usage: %s [-f]\n' "$0" >&2
    exit 2
fi
if [[ $# -eq 1 ]]; then
    if [[ $1 != "-f" ]]; then
        printf 'Usage: %s [-f]\n' "$0" >&2
        exit 2
    fi
    force=true
fi

source_dir="$ROOT_DIR/config/pi"
target_dir="$HOME/.pi/agent"
mkdir -p "$target_dir"

link_entry() {
    local source_path="$1"
    local target_path="$2"

    if [[ -e $target_path || -L $target_path ]]; then
        if [[ $force == true ]]; then
            rm -rf -- "$target_path"
            printf 'Removed existing: %s\n' "$target_path"
        else
            printf 'Skipped existing: %s (use -f to replace)\n' "$target_path"
            return
        fi
    fi

    ln -s "$source_path" "$target_path"
    printf 'Linked: %s -> %s\n' "$target_path" "$source_path"
}

for source_path in "$source_dir"/*; do
    [[ -e $source_path ]] || continue
    name="${source_path##*/}"

    if [[ -d $source_path ]]; then
        nested_target_dir="$target_dir/$name"
        mkdir -p "$nested_target_dir"
        for nested_source_path in "$source_path"/*; do
            [[ -e $nested_source_path ]] || continue
            nested_name="${nested_source_path##*/}"
            link_entry "$nested_source_path" "$nested_target_dir/$nested_name"
        done
    else
        link_entry "$source_path" "$target_dir/$name"
    fi
done
