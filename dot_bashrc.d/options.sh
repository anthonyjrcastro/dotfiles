# ~/.bashrc.d/options.sh
# shellcheck shell=bash

PROMPT_COMMAND+=('history -a')

export GIT_PS1_SHOWDIRTYSTATE=1
export GIT_PS1_SHOWUNTRACKEDFILES=1

PS1='\[\e[1;32m\]\u\[\e[0m\]@\h \[\e[1;34m\]\W\[\e[0m\]$(__git_ps1 " (%s)")\$ '

HISTCONTROL=erasedups:ignoreboth
HISTSIZE=10000
HISTTIMEFORMAT='%F %T  '

shopt -s autocd
shopt -s checkwinsize
shopt -s globstar
shopt -s histappend
