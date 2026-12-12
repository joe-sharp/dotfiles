#!/usr/bin/env bash

ITERM_PREFS="$PWD/iterm"
if [[ "$(defaults read com.googlecode.iterm2 PrefsCustomFolder 2> /dev/null)" == "$ITERM_PREFS" &&
      "$(defaults read com.googlecode.iterm2 LoadPrefsFromCustomFolder 2> /dev/null)" == 1 ]]; then
  echo 'iTerm2 is already configured...'
else
  echo "Configuring iTerm2 to load settings from $ITERM_PREFS..."
  defaults write com.googlecode.iterm2 PrefsCustomFolder -string "$ITERM_PREFS"
  defaults write com.googlecode.iterm2 LoadPrefsFromCustomFolder -bool true
  echo 'Restart iTerm2 to load them.'
fi

# Looks a font up by name, the same way iTerm2 does
function font_installed {
  [ "$(osascript -l JavaScript -e "ObjC.import('AppKit'); \$.NSFont.fontWithNameSize('$1', 12).isNil()")" = false ]
}

# Registers a font file with macOS for this user, which persists across logins.
# A font copied into ~/Library/Fonts isn't always picked up on its own.
function register_font {
  osascript -l JavaScript -e "ObjC.import('CoreText'); \$.CTFontManagerRegisterFontsForURL(\$.NSURL.fileURLWithPath('$1'), \$.kCTFontManagerScopeUser, null)" > /dev/null
}

# The profiles' symbols (Non-ASCII font) use Sauce Code Pro Nerd Font
FONT='Sauce Code Pro Nerd Font Complete.ttf'
if font_installed 'SauceCodeProNerdFontComplete-Regular'; then
  echo "$FONT is already installed..."
else
  echo "Installing $FONT..."
  mkdir -p ~/Library/Fonts
  [ -f "$HOME/Library/Fonts/$FONT" ] || cp "$FONT" ~/Library/Fonts/
  register_font "$HOME/Library/Fonts/$FONT"
  font_installed 'SauceCodeProNerdFontComplete-Regular' || echo "Couldn't install $FONT, open it in Font Book to install it"
fi

# All profiles use SF Mono, which can't be distributed with this repo, so it has
# to be installed manually. iTerm2 uses Menlo until it is.
if font_installed 'SFMono-Regular'; then
  echo 'SF Mono font is already installed...'
else
  echo 'Missing the "SF Mono" font (iTerm2 will use Menlo), download it from https://developer.apple.com/fonts/'
fi

# The Default profile's badge uses Harry P (PostScript name HarryP, which is what
# iTerm2 stores), which can't be distributed with this repo, so it has to be
# installed manually.
if font_installed 'HarryP'; then
  echo 'Harry P font is already installed...'
else
  echo "Missing the \"Harry P\" font for the Default profile's badge, download it from https://www.dafont.com/harry-p.font"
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
