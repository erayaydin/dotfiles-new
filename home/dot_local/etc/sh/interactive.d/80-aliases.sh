# shellcheck shell=sh

alias cp='cp -i'
alias mv='mv -i'
alias grep='grep --color=auto'

# a trailing space expands the next word as an alias too
alias sudo='sudo '
alias watch='watch '

alias ls='eza --group-directories-first'
alias ll='eza -l --group-directories-first'
alias la='eza -la --group-directories-first'
alias lt='eza -l --sort=modified'
