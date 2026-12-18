#!/bin/sh
# Install the agent skill that ships inside the riffle binary, so it always
# matches the installed version. Runs on every chezmoi apply; cheap and idempotent.
if command -v riffle >/dev/null 2>&1; then
  riffle skill --install "$HOME/.claude/skills" --force >/dev/null
fi
