# pyenv setup
eval "$(pyenv init -)"

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Path to your Oh My Zsh installation
export ZSH="$HOME/.oh-my-zsh"

# Set Theme (Powerlevel10k for a modern, customizable look)
ZSH_THEME="powerlevel10k/powerlevel10k"

# Plugins Configuration
plugins=(
  git
  zsh-autosuggestions
  zsh-syntax-highlighting
  zsh-completions
  history-substring-search
  autojump
  colored-man-pages
  fzf
  docker
  alias-tips
  kube-ps1
  virtualenv
)

# Source Oh My Zsh
source $ZSH/oh-my-zsh.sh

# Enable Powerlevel10k theme (if installed)
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Mac-specific PATH updates
export VIRTUAL_ENV_DISABLE_PROMPT=0    # Ensure virtualenv prompt is shown



# Autocompletion
autoload -U compinit && compinit

# Case-Insensitive Tab Completion
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# Enable Automatic `cd`
#setopt AUTO_CD

# Push Directories Onto Stack Automatically
#setopt AUTO_PUSHD

# Improved Command History
setopt INC_APPEND_HISTORY
setopt SHARE_HISTORY

# Aliases
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias g='git'
alias v='nvim'
alias update='brew update && brew upgrade' # macOS-specific package manager

# Add support for FZF (fuzzy finder)
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
export FZF_BASE=$(brew --prefix fzf)

# Autojump Integration (if installed via brew)
[ -f /opt/homebrew/etc/profile.d/autojump.sh ] && . /opt/homebrew/etc/profile.d/autojump.sh

# Kubernetes Prompt (kube-ps1)
source "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/kube-ps1/kube-ps1.sh"
PROMPT='$(kube_ps1)'$PROMPT

# Plugin-Specific Configurations
# Autosuggestions
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'

# Syntax Highlighting (must be last plugin sourced)
source ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# History Substring Search
source ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-history-substring-search/zsh-history-substring-search.zsh

# Alias Tips
source ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/alias-tips/alias-tips.plugin.zsh

# Docker Command Completions (if Docker is installed)
if [ -f /Applications/Docker.app ]; then
  export DOCKER_COMPLETION_PATH="/Applications/Docker.app/Contents/Resources/etc/docker.zsh-completion"
  if [ -f $DOCKER_COMPLETION_PATH ]; then
    source $DOCKER_COMPLETION_PATH
  fi
fi

# Add Homebrew completions
if [ -d /opt/homebrew/share/zsh/site-functions ]; then
  fpath=(/opt/homebrew/share/zsh/site-functions $fpath)
fi

export PATH="$PATH:/Applications/Visual Studio Code.app/Contents/Resources/app/bin"

. "$HOME/.local/bin/env"

# The next line updates PATH for the Google Cloud SDK.
if [ -f "$HOME/Downloads/google-cloud-sdk/path.zsh.inc" ]; then . "$HOME/Downloads/google-cloud-sdk/path.zsh.inc"; fi

# The next line enables shell command completion for gcloud.
if [ -f "$HOME/Downloads/google-cloud-sdk/completion.zsh.inc" ]; then . "$HOME/Downloads/google-cloud-sdk/completion.zsh.inc"; fi
