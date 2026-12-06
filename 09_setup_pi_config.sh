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
PI_CODING_AGENT_DIR="${PI_CODING_AGENT_DIR:-$HOME/.pi/agent}"
target_dir="$PI_CODING_AGENT_DIR"
prompt_dir="$target_dir/prompts"
mkdir -p "$target_dir" "$prompt_dir"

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

link_pi_config() {
    local source_path name nested_target_dir nested_source_path nested_name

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
}

link_skill_directories() {
    local general_skills_dir="$ROOT_DIR/skills/general"
    local pi_skills_dir="$HOME/.config/pi/skills"

    if [[ -d $general_skills_dir ]]; then
        mkdir -p "$pi_skills_dir"
        link_entry "$general_skills_dir" "$pi_skills_dir/general"
    fi
}

# Keep prompt-template exclusions here so the policy can be changed independently.
is_excluded_prompt_skill_group() {
    local group_name="$1"
    [[ $group_name == __* || $group_name == general ]]
}

link_prompt_templates() {
    local skill_dir skill_group skill_file skill_name

    for skill_dir in "$ROOT_DIR/skills"/*; do
        [[ -d $skill_dir ]] || continue
        skill_group="${skill_dir##*/}"
        is_excluded_prompt_skill_group "$skill_group" && continue

        while IFS= read -r -d '' skill_file; do
            skill_name="$(basename "$(dirname "$skill_file")")"
            link_entry "$skill_file" "$prompt_dir/$skill_name.md"
        done < <(find "$skill_dir" -type d -name '__*' -prune -o -type f -name SKILL.md -print0)
    done
}

link_pi_config
link_skill_directories
link_prompt_templates
