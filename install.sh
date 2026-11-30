#!/bin/sh
set -eu

usage() {
    cat <<'EOF'
Usage: ./install.sh [--sync-external] [-h | --help]

Symlink every active skill under skills/ into:
  - ~/.agents/skills  (shared store: Antigravity, Gemini CLI, Copilot, OpenCode)
  - ~/.claude/skills  (Claude Code)
  - ~/.codex/skills   (Codex)

Skills under archive/ are ignored and never installed.

Options:
  --sync-external   Also symlink real external skill folders from ~/.agents/skills
                    into ~/.claude/skills and ~/.codex/skills if missing.
  -h, --help        Show this help.
EOF
}

sync_external=0
while [ "$#" -gt 0 ]; do
    case "$1" in
        --sync-external)
            sync_external=1
            shift
            ;;
        -h|--help)
            usage
            exit 0
            ;;
        *)
            printf 'error: unknown argument: %s\n' "$1" >&2
            usage >&2
            exit 1
            ;;
    esac
done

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

sync_external_target() {
    source_root="$HOME/.agents/skills"
    target_root=$1
    mkdir -p -- "$target_root"

    [ -d "$source_root" ] || return 0

    for ext_dir in "$source_root"/*; do
        [ -d "$ext_dir" ] || continue
        [ ! -L "$ext_dir" ] || continue
        [ -f "$ext_dir/SKILL.md" ] || continue

        skill_name=${ext_dir##*/}
        link_path="$target_root/$skill_name"

        if [ -e "$link_path" ] || [ -L "$link_path" ]; then
            continue
        fi

        ln -s -- "../../.agents/skills/$skill_name" "$link_path"
    done
}

preflight_target "$HOME/.agents/skills"
preflight_target "$HOME/.claude/skills"
preflight_target "$HOME/.codex/skills"

install_target "$HOME/.agents/skills"
install_target "$HOME/.claude/skills"
install_target "$HOME/.codex/skills"

if [ "$sync_external" -eq 1 ]; then
    sync_external_target "$HOME/.claude/skills"
    sync_external_target "$HOME/.codex/skills"
fi

printf 'Linked %s skills into .agents, Claude Code, and Codex.\n' "$skill_count"
