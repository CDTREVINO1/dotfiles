# Set Variables
export HOMEBREW_CASK_OPTS="--no-quarantine"
export NULLCMD=bat
export N_PREFIX="$HOME/.n"
export PREFIX="$N_PREFIX"

# Change ZSH Options


# Create Aliases
alias ls='eza -lahF --git'
alias eza='eza -lahF --git'
alias bbd='brew bundle dump --force --describe'
alias man=batman
alias trail='<<<${(F)path}'
alias rm=trash
alias v=vim
alias bubu='brew update && brew upgrade'
alias t=tmux


# Sourcing
source "$HOME/.privaterc"


# Customize Prompt(s)
#PROMPT='
#%1~ %L %# '
autoload -U promptinit; promptinit
prompt pure

# Add locations to $path Array 
export PATH="/opt/homebrew/bin:$PATH"
typeset -U path

path=(
  "$N_PREFIX/bin"
  $path
  "/Applications/Visual Studio Code.app/Contents/Resources/app/bin"
)

# Write Handy Functions
function mkcd() {
  mkdir -p '$@' && cd '$_';
}

# Use ZSH Plugins


# ... and Other Surprises
#export PATH="/opt/homebrew/bin:$PATH"


# Added by LM Studio CLI (lms)
export PATH="$PATH:$HOME/.lmstudio/bin"
# End of LM Studio CLI section


### MANAGED BY RANCHER DESKTOP START (DO NOT EDIT)
export PATH="$HOME/.rd/bin:$PATH"
### MANAGED BY RANCHER DESKTOP END (DO NOT EDIT)
