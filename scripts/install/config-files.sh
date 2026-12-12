#!/usr/bin/env bash

function add_symlink {
  if [ -L "$HOME/$1" ]; then
    echo "$1 is already linked..."
  else
    if [ -e "$HOME/$1" ]; then
      rsync --no-dirs --no-links "$HOME/$1" "$HOME/$1.bak" 2> /dev/null
    fi
    ln -wvsf "$PWD/$2" "$HOME/$1"
  fi
}

mkdir -p ~/.config/gh ~/.config/git ~/.config/mise

add_symlink .config/gh/config.yml gh/config.yml
add_symlink .config/fastfetch fastfetch
add_symlink .config/rg       rg
add_symlink .config/irb      irb
add_symlink .config/mise/config.toml mise/global.toml
add_symlink .gitconfig       git/gitconfig
add_symlink .config/git/personal git/personal.gitconfig
add_symlink .gitignore       git/gitignore
add_symlink .pryrc           pryrc
add_symlink .vim             vim
add_symlink .zshenv          zshenv
add_symlink .zshrc           zshrc
