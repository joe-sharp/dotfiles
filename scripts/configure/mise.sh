#!/usr/bin/env bash
# mise is installed manually. ~/.local/bin is where its installer puts it, and
# it may not be on PATH yet when this runs.

MISE="$(command -v mise || echo "$HOME/.local/bin/mise")"
if [ -x "$MISE" ]; then
  echo 'Installing tools from ~/.config/mise/config.toml with mise...'
  "$MISE" install
else
  echo 'Missing mise, see https://mise.jdx.dev/installing-mise.html to install it'
fi
