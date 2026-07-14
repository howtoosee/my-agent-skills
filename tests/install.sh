#!/bin/sh
set -eu

package_dir=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
skills_dir="$package_dir/skills"
sandbox=$(mktemp -d)
trap 'rm -rf -- "$sandbox"' EXIT HUP INT TERM

install_home="$sandbox/install-home"
mkdir -p -- "$install_home/.codex/skills/.system"
printf 'preserve\n' > "$install_home/.codex/skills/.system/sentinel"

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

[ "$(cat "$install_home/.codex/skills/.system/sentinel")" = 'preserve' ]

conflict_home="$sandbox/conflict-home"
conflict_path="$conflict_home/.claude/skills/fable5"
mkdir -p -- "$conflict_path"
printf 'keep\n' > "$conflict_path/sentinel"

if HOME="$conflict_home" "$package_dir/install.sh" >"$sandbox/conflict.log" 2>&1; then
    printf 'error: installer accepted a non-symlink conflict\n' >&2
    exit 1
fi

[ "$(cat "$conflict_path/sentinel")" = 'keep' ]
[ ! -e "$conflict_home/.agents/skills/fable5" ]
[ ! -e "$conflict_home/.codex/skills/fable5" ]

printf 'Installer checks passed for %s skills and 3 agent roots.\n' "$skill_count"
