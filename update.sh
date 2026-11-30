#!/bin/sh
set -eu

# Update every externally-managed skill to its latest upstream version.
#
# Third-party skills are NOT vendored under skills/. They are installed with
# the `skills` CLI, which records each source repo in ~/.agents/.skill-lock.json.
# See EXTERNAL-SKILLS.md for the curated per-source install commands.

echo "Updating global skills (npx skills update -g)..."
npx -y skills update -g

echo "Done. Verify with: npx -y skills list -g"
