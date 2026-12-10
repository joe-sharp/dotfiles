#!/usr/bin/env bash

if command -v code &> /dev/null; then
  echo "VS Code's code command is already installed..."
else
  echo "VS Code's code command is missing. Open VS Code, open the Command Palette (Cmd+Shift+P),"
  echo "type \"install code\" and choose \"Shell Command: Install 'code' command in PATH\"."
fi
