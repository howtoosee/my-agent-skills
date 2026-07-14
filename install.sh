#!/bin/sh
set -eu

package_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
skills_dir="$package_dir/skills"

if [ ! -d "$skills_dir" ]; then
    printf 'error: skills directory not found: %s\n' "$skills_dir" >&2
    exit 1
fi

skill_count=0
for skill_dir in "$skills_dir"/*; do
    [ -d "$skill_dir" ] || continue
    if [ ! -f "$skill_dir/SKILL.md" ]; then
        printf 'error: skill is missing SKILL.md: %s\n' "$skill_dir" >&2
        exit 1
    fi
    skill_count=$((skill_count + 1))
done

if [ "$skill_count" -eq 0 ]; then
    printf 'error: no skills found in %s\n' "$skills_dir" >&2
    exit 1
fi

preflight_target() {
    target_root=$1

    if [ -e "$target_root" ] && [ ! -d "$target_root" ]; then
        printf 'error: target is not a directory: %s\n' "$target_root" >&2
        exit 1
    fi

    for skill_dir in "$skills_dir"/*; do
        [ -d "$skill_dir" ] || continue
        skill_name=${skill_dir##*/}
        link_path="$target_root/$skill_name"

        if [ -e "$link_path" ] && [ ! -L "$link_path" ]; then
            printf 'error: refusing to replace non-symlink: %s\n' "$link_path" >&2
            exit 1
        fi
    done
}

install_target() {
    target_root=$1
    mkdir -p -- "$target_root"

    for skill_dir in "$skills_dir"/*; do
        [ -d "$skill_dir" ] || continue
        skill_name=${skill_dir##*/}
        link_path="$target_root/$skill_name"

        if [ -L "$link_path" ]; then
            if [ "$(readlink "$link_path")" = "$skill_dir" ]; then
                continue
            fi
            rm -- "$link_path"
        fi

        ln -s -- "$skill_dir" "$link_path"
    done
}

preflight_target "$HOME/.agents/skills"
preflight_target "$HOME/.claude/skills"
preflight_target "$HOME/.codex/skills"

install_target "$HOME/.agents/skills"
install_target "$HOME/.claude/skills"
install_target "$HOME/.codex/skills"

printf 'Linked %s skills into .agents, Claude Code, and Codex.\n' "$skill_count"
