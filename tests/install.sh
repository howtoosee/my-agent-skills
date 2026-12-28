#!/bin/sh
set -eu

package_dir=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
skills_dir="$package_dir/skills"
archive_dir="$package_dir/archive"
sandbox=$(mktemp -d)
trap 'rm -rf -- "$sandbox"' EXIT HUP INT TERM

install_home="$sandbox/install-home"
mkdir -p -- "$install_home/.codex/skills/.system"
printf 'preserve\n' > "$install_home/.codex/skills/.system/sentinel"

# Run twice to verify idempotency
HOME="$install_home" "$package_dir/install.sh" >/dev/null
HOME="$install_home" "$package_dir/install.sh" >/dev/null

skill_count=0
for skill_dir in "$skills_dir"/*; do
    [ -d "$skill_dir" ] || continue
    skill_name=${skill_dir##*/}
    skill_count=$((skill_count + 1))

    for target_root in \
        "$install_home/.agents/skills" \
        "$install_home/.claude/skills" \
        "$install_home/.codex/skills"
    do
        link_path="$target_root/$skill_name"
        [ -L "$link_path" ]
        [ "$(readlink "$link_path")" = "$skill_dir" ]
        [ -f "$link_path/SKILL.md" ]
    done
done

# Verify archived skills are never installed
if [ -d "$archive_dir" ]; then
    for archived in "$archive_dir"/*; do
        [ -d "$archived" ] || continue
        archived_name=${archived##*/}
        for target_root in \
            "$install_home/.agents/skills" \
            "$install_home/.claude/skills" \
            "$install_home/.codex/skills"
        do
            [ ! -e "$target_root/$archived_name" ]
            [ ! -L "$target_root/$archived_name" ]
        done
    done
fi

[ "$(cat "$install_home/.codex/skills/.system/sentinel")" = 'preserve' ]

# Verify --sync-external links real external dirs from .agents into .claude and .codex
mkdir -p -- "$install_home/.agents/skills/ext-sample"
printf -- '---\nname: ext-sample\ndescription: test\n---\n' > "$install_home/.agents/skills/ext-sample/SKILL.md"
HOME="$install_home" "$package_dir/install.sh" --sync-external >/dev/null
[ -L "$install_home/.claude/skills/ext-sample" ]
[ -L "$install_home/.codex/skills/ext-sample" ]
[ -f "$install_home/.claude/skills/ext-sample/SKILL.md" ]
[ -f "$install_home/.codex/skills/ext-sample/SKILL.md" ]

# Verify atomic preflight refuses to overwrite real non-symlink directories
conflict_skill=""
for skill_dir in "$skills_dir"/*; do
    [ -d "$skill_dir" ] || continue
    conflict_skill=${skill_dir##*/}
    break
done
[ -n "$conflict_skill" ]

conflict_home="$sandbox/conflict-home"
conflict_path="$conflict_home/.claude/skills/$conflict_skill"
mkdir -p -- "$conflict_path"
printf 'keep\n' > "$conflict_path/sentinel"

if HOME="$conflict_home" "$package_dir/install.sh" >"$sandbox/conflict.log" 2>&1; then
    printf 'error: installer accepted a non-symlink conflict\n' >&2
    exit 1
fi

[ "$(cat "$conflict_path/sentinel")" = 'keep' ]
[ ! -e "$conflict_home/.agents/skills/$conflict_skill" ]
[ ! -e "$conflict_home/.codex/skills/$conflict_skill" ]

printf 'Installer checks passed for %s skills and 3 agent roots.\n' "$skill_count"
