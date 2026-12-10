#!/usr/bin/env bash

if defaults read com.googlecode.iterm2 PrefsCustomFolder &> /dev/null; then
  echo 'iTerm2 appears to already be configured...'
else
  echo 'Configuring iTerm2...'
  defaults write com.googlecode.iterm2 PrefsCustomFolder -string "$PWD/iterm"
  defaults write com.googlecode.iterm2 LoadPrefsFromCustomFolder -bool true
fi

FONT='Sauce Code Pro Nerd Font Complete.ttf'
if [ -f "$HOME/Library/Fonts/$FONT" ]; then
  echo "$FONT is already installed..."
else
  echo "Copying $FONT..."
  cp "$FONT" ~/Library/Fonts/
fi

# The Default profile's badge uses HarryP, which can't be distributed with this
# repo, so it has to be installed manually.
if compgen -G "$HOME/Library/Fonts/HarryP*" > /dev/null || compgen -G "/Library/Fonts/HarryP*" > /dev/null; then
  echo 'HarryP font is already installed...'
else
  echo 'Missing HarryP font, install it manually for the Default profile badge'
fi

# Profiles reference /Users/Shared/iterm-backgrounds so the path is the same on
# every Mac. The images aren't in this repo, so copy them from ~/Pictures.
BACKGROUNDS_DIR=/Users/Shared/iterm-backgrounds
mkdir -p "$BACKGROUNDS_DIR"
for image in MischiefManaged-dark.jpg kali.png circuit-boards-face.jpg; do
  if [ -f "$BACKGROUNDS_DIR/$image" ]; then
    echo "$image is already in $BACKGROUNDS_DIR..."
  elif [ -f "$HOME/Pictures/$image" ]; then
    cp "$HOME/Pictures/$image" "$BACKGROUNDS_DIR/"
  else
    echo "Missing ~/Pictures/$image, iTerm2 will show no background for it"
  fi
done
