# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \w]\$ '

export TERM=xterm-256color
export EDITOR=vim

source /usr/share/git/completion/git-completion.bash

stty -ixon
export PATH="$HOME/.local/bin:$PATH"
