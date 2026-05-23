#!/bin/bash
# Keep the Fasol agent skill repo fresh at /tmp/fasol-skills.
# Async so a slow GitHub fetch never blocks session start.
# Failures are swallowed - the skill is convenience, not a hard dependency.

set -u

echo '{"async": true, "asyncTimeout": 120000}'

REPO_DIR="/tmp/fasol-skills"
REPO_URL="https://github.com/fasol-robot/fasol-skills"

{
  if [ -d "$REPO_DIR/.git" ]; then
    git -C "$REPO_DIR" pull --ff-only --quiet || true
  else
    git clone --quiet --depth 1 "$REPO_URL" "$REPO_DIR" || true
  fi
} >/dev/null 2>&1
