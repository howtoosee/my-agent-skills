#!/bin/sh
set -eu

# Update every externally-managed skill to its latest upstream version.
#
# These skills are NOT vendored under skills/. They were installed with the
# `skills` CLI, which recorded each one's source repo in
# ~/.agents/.skill-lock.json and pulls the latest on update.
#
# Covers: mattpocock/skills, microsoft/ResearchStudio, vercel-labs/skills,
#         ayghri/i-have-adhd.
# See EXTERNAL-SKILLS.md for the per-source install commands.

echo "Updating global skills (npx skills update -g)..."
npx -y skills update -g

# If you also installed i-have-adhd as a Claude Code plugin (instead of via the
# skills CLI above), uncomment to keep that copy current too:
# claude plugin marketplace update i-have-adhd

echo "Done. Verify with: npx -y skills list -g"
