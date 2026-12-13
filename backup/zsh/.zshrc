# Use the portable Distrobox-specific setup before host-only plugins and tools.
if [[ -n ${CONTAINER_ID:-} ]]; then
  [[ -r "$HOME/.zshrc.distrobox" ]] && source "$HOME/.zshrc.distrobox"
  return
fi

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="powerlevel10k/powerlevel10k"

plugins=(
    git
    archlinux
    zsh-autosuggestions
    zsh-syntax-highlighting
)

source $ZSH/oh-my-zsh.sh

# Check archlinux plugin commands here
# https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/archlinux

# Display Pokemon-colorscripts
# Project page: https://gitlab.com/phoneybadger/pokemon-colorscripts#on-other-distros-and-macos
#pokemon-colorscripts --no-title -s -r #without fastfetch
#pokemon-colorscripts --no-title -s -r | fastfetch -c $HOME/.config/fastfetch/config-pokemon.jsonc --logo-type file-raw --logo-height 10 --logo-width 5 --logo -

# fastfetch. Will be disabled if above colorscript was chosen to install
#fastfetch -c $HOME/.config/fastfetch/config-compact.jsonc

# Set-up icons for files/directories in terminal using lsd
alias ls='lsd'
alias l='ls -l'
alias la='ls -a'
alias lla='ls -la'
alias lt='ls --tree'


# Set-up FZF key bindings (CTRL R for fuzzy history finder)
source <(fzf --zsh)

# ========================================================
# Custom Configurations ==================================
# ========================================================

HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt appendhistory

# Zoxide configurazion
eval "$(zoxide init zsh)"
alias cd='z'

# yazicd
#yazicd () {
#    tmp="$(mktemp)"
#    yazi --last-dir-path="$tmp" "$@"
#    if [ -f "$tmp" ]; then
#        dir="$(cat "$tmp")"
#        rm -f "$tmp"
#        [ -d "$dir" ] && [ "$dir" != "$(pwd)" ] && cd "$dir"
#    fi
#}
#
yazicd() {
    local tmp dir
    tmp="$(mktemp)" || { echo "Errore: impossibile creare file temporaneo"; return 1; }

    # Usa la nuova opzione --cwd-file
    yazi --cwd-file="$tmp" "$@"

    if [ -s "$tmp" ]; then
        dir="$(cat "$tmp")"
        rm -f "$tmp"
        if [ -d "$dir" ] && [ "$dir" != "$(pwd)" ]; then
            cd "$dir" || return
        fi
    fi
}

cdl () {
  local dir=$1
  cd $1 && ls
}

# Aliases
alias nv="nvim"
alias cli-clock="peaclock"
alias cat="bat"
alias yazi="yazicd"
alias step="step-cli"

# Env variables
export EDITOR=nvim
export VISUAL=nvim

# Go paths
export PATH=$PATH:$(go env GOPATH)/bin

# Docker
alias dk="docker"
alias k="kubectl"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
export TERMINAL=kitty
export PATH="$HOME/.local/bin:$PATH"

# Added by Antigravity CLI installer
export PATH="$HOME/.local/bin:$PATH"
