#!/usr/bin/env bash

LOCAL_CONFIG="$HOME/.config/git/local"

if [ -f "$LOCAL_CONFIG" ]; then
  echo "$LOCAL_CONFIG already exists..."
  exit 0
fi

if [ ! -t 0 ]; then
  echo "No $LOCAL_CONFIG. On a work machine, copy git/local.example there and set your work email."
  exit 0
fi

read -r -p 'Is this a work machine? [y/N] ' answer
if [[ ! "$answer" =~ ^[Yy] ]]; then
  echo 'Personal machine, using the personal git identity...'
  exit 0
fi

read -r -p 'Work email: ' email
if [ -z "$email" ]; then
  echo "No email entered. Copy git/local.example to $LOCAL_CONFIG and set it later."
  exit 0
fi

mkdir -p "$(dirname "$LOCAL_CONFIG")"
template=$(< git/local.example)
printf '%s%s%s\n' "${template%%WORK_EMAIL*}" "$email" "${template#*WORK_EMAIL}" > "$LOCAL_CONFIG"
echo "Created $LOCAL_CONFIG; personal repos (github.com/joe-sharp) still use the personal identity."
