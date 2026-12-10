##### PATH, additions at bottom #####
            # Bundler Binstubs  # ~/bin   # MacPorts     # MacPorts      # Postgres                        # Cargo (Rust)    #####
export PATH=.git/safe/../../bin:$HOME/bin:/opt/local/bin:/opt/local/sbin:/usr/local/opt/postgresql@9.6/bin/:$HOME/.cargo/bin:$PATH

##### ENV #####
if [[ "$TERM_PROGRAM" == "vscode" ]]; then
  export EDITOR="code --wait"
  export VISUAL="code --wait"

  # In VS Code's terminal, open files and folders in VS Code, but leave URLs
  # and macOS `open` flags (e.g. `open -a Safari`) to the real `open`.
  function open () {
    if [[ $# -eq 0 || "$1" == -* ]]; then
      command open "$@"
      return
    fi
    local arg
    for arg in "$@"; do
      if [[ "$arg" =~ '^[A-Za-z][A-Za-z0-9+.-]*:' && ! -e "$arg" ]]; then
        command open "$arg"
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
export LDFLAGS="-L/opt/homebrew/opt/openssl@3/lib"

export RUBY_DEBUG_IRB_CONSOLE=true

##### mise (installs to ~/.local/bin) #####
export PATH=$HOME/.local/bin:$PATH

##### work #####
[ -f ~/.config/workenv ] && source ~/.config/workenv
