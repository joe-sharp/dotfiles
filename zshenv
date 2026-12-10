##### PATH, additions at bottom #####
            # Bundler Binstubs  # ~/bin   # MacPorts     # MacPorts      # Postgres                        # Cargo (Rust)    #####
export PATH=.git/safe/../../bin:$HOME/bin:/opt/local/bin:/opt/local/sbin:/usr/local/opt/postgresql@9.6/bin/:$HOME/.cargo/bin:$PATH

##### ENV #####
if [[ "$TERM_PROGRAM" == "vscode" ]]; then
  export EDITOR="code --wait"
  export VISUAL="code --wait"

  # In VS Code's terminal, open files and folders in VS Code, but leave URLs,
  # apps, non-text files and macOS `open` flags (e.g. `open -a Safari`) to the
  # real `open`.
  function open () {
    local arg
    for arg in "$@"; do
      if [[ "$arg" == -* ]]; then
        command open "$@"
        return
      fi
    done
    (( $# )) || { command open; return; }

    local -a mac_types=(
      app pdf
      png jpg jpeg gif heic tiff bmp webp
      mp4 mov m4v avi mkv mp3 m4a wav aac flac
      zip tar gz tgz bz2 xz 7z rar dmg pkg iso
      doc docx xls xlsx ppt pptx key numbers pages
    )
    for arg in "$@"; do
      if [[ "$arg" =~ '^[A-Za-z][A-Za-z0-9+.-]*:' && ! -e "$arg" ]]; then
        command open "$arg"  # URL
      elif (( ${mac_types[(Ie)${${arg%/}:e:l}]} )); then
        command open "$arg"  # app or non-text file
      else
        code "$arg"
      fi
    done
  }
else
  export EDITOR=/usr/bin/vim
  export VISUAL=/usr/bin/vim
fi

export PAGER='/usr/bin/less -FX'

export RUBY_DEBUG_IRB_CONSOLE=true

##### mise (installs to ~/.local/bin) #####
export PATH=$HOME/.local/bin:$PATH

##### work #####
[ -f ~/.config/workenv ] && source ~/.config/workenv
