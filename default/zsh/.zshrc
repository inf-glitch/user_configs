# Set up the prompt

autoload -Uz promptinit
promptinit
prompt adam1
prompt off  # for starship

setopt histignorealldups sharehistory

# Use emacs keybindings even if our EDITOR is set to vi
bindkey -e

# Keep 1000 lines of history within the shell and save it to ~/.zsh_history:
HISTSIZE=1000
SAVEHIST=1000
HISTFILE=~/.zsh_history

WORDCHARS=''

# Use modern completion system
autoload -Uz compinit
compinit

# Starship Prompt Engine
# install:
# curl -sS https://starship.rs/install.sh | sh
# eval "$(starship init zsh)"

# prmt Engine:
# cargo install prmt
setopt PROMPT_SUBST
# PROMPT='$(prmt --shell zsh --code $? "{path:#5ef1ff.bold:s}{git:#bd93f9.bold:: on }\n {ok:#50fa7b.bold}{fail:#ff5555.bold} ")'
PROMPT='$(prmt --shell zsh --code $? "{path:#5ef1ff.bold:s} {git:#ff50e9.bold::on  }\n{ok:#50fa7b.bold}{fail:#ff5555.bold} ")'

export EDITOR=nvim

zstyle ':completion:*' auto-description 'specify: %d'
zstyle ':completion:*' completer _expand _complete _correct _approximate
zstyle ':completion:*' format 'Completing %d'
zstyle ':completion:*' group-name ''
zstyle ':completion:*' menu select=2
eval "$(dircolors -b)"
zstyle ':completion:*:default' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' list-colors ''
zstyle ':completion:*' list-prompt %SAt %p: Hit TAB for more, or the character to insert%s
zstyle ':completion:*' matcher-list '' 'm:{a-z}={A-Z}' 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=* l:|=*'
zstyle ':completion:*' menu select=long
zstyle ':completion:*' select-prompt %SScrolling active: current selection at %p%s
zstyle ':completion:*' use-compctl false
zstyle ':completion:*' verbose true

zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#)*=0=01;31'
zstyle ':completion:*:kill:*' command 'ps -u $USER -o pid,%cpu,tty,cputime,cmd'

# Load the search functions
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search

# Bind to standard Up and Down arrow keys
bindkey '^P' up-line-or-beginning-search
bindkey '^N' down-line-or-beginning-search

# bind Shift + Tab to previous option
bindkey '^[[Z' reverse-menu-complete

# apt
alias install='sudo apt install'
alias update='sudo apt update'
alias upgrade='sudo apt upgrade'
alias remove='sudo apt remove'
alias purge='sudo apt purge'

# cd
# setopt auto_cd
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'

# ls
alias ls='ls --color=auto'
alias la='ls -la'
alias ll='ls -l'

export PATH=$PATH:/home/${USER}/.opencode/bin

alias 'wg_up'='sudo wg-quick up wg0'
alias 'wg_down'='sudo wg-quick down wg0'

alias grep='grep --color=auto'

alias glog='git log --graph'

. ~/.cargo/env

# nvcc
export PATH=/usr/local/cuda/bin${PATH:+:${PATH}}
export LD_LIBRARY_PATH=/usr/local/cuda/lib64${LD_LIBRARY_PATH:+:${LD_LIBRARY_PATH}}

# Added by codebase-memory-mcp install
export PATH="/home/rdi/.local/bin:$PATH"

alias oc="opencode"

export NINJA_STATUS="$(printf "\e[32m[%%f/%%t]\e[0m ")"

# bun completions
[ -s "/home/rdi/.bun/_bun" ] && source "/home/rdi/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
