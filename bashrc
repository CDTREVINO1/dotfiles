# Set Variables
export HOMEBREW_CASK_OPTS="--no-quarantine"
export NULLCMD=bat
export N_PREFIX="$HOME/.n"
export PREFIX="$N_PREFIX"
export PATH="/opt/homebrew/opt/grep/libexec/gnubin:$PATH" # for grep installed with Homebrew


# Change bash Options
command -v fastfetch >/dev/null 2>&1 && fastfetch
set -o vi


# Create Aliases
alias ls='eza -lahF --git'
alias eza='eza -lahF --git'
alias bbd='brew bundle dump --force --describe'
alias man=batman
alias trail='<<<${(F)path}'
alias rm=trash
alias v=vim
alias c=clear
alias t=tmux
alias bubu='brew update && brew upgrade'
alias activate='source ~/.venv/bin/activate'
alias fishies='asciiquarium'

alias k='kubectl'
source <(kubectl completion bash)
complete -o default -F __start_kubectl k
alias kgp='kubectl get pods'
alias kc='kubectx'
alias kn='kubens'


# Sourcing
source "$HOME/.privaterc"


# Write Handy Functions
function mkcd() {
  mkdir -p '$@' && cd '$_';
}


# ... and Other Surprises
#export PATH="/opt/homebrew/bin:$PATH"


# Customize Prompt(s)
# Pure prompt for bash
source "$HOME/.pure-prompt-bash/pure.bash"

# Add locations to $path Array
# Created by `pipx` on 2026-03-29 20:55:34
export PATH="$PATH:$HOME/.local/bin"

# Added by LM Studio CLI (lms)
export PATH="$PATH:$HOME/.lmstudio/bin"
# End of LM Studio CLI section

export PATH="/opt/homebrew/bin:$PATH"

path=(
  "$N_PREFIX/bin"
  $path
  "/Applications/Visual Studio Code.app/Contents/Resources/app/bin"
)

### MANAGED BY RANCHER DESKTOP START (DO NOT EDIT)
export PATH="$HOME/.rd/bin:$PATH"
### MANAGED BY RANCHER DESKTOP END (DO NOT EDIT)
