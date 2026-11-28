# ~/.bashrc.d/options.sh
# shellcheck shell=bash

PROMPT_COMMAND+=('history -a')

PS1='\[\e[1;32m\]\u\[\e[0m\]@\h \[\e[1;34m\]\W\[\e[0m\]\$ '

HISTCONTROL=erasedups:ignoreboth
HISTSIZE=10000
HISTTIMEFORMAT='%F %T  '

shopt -s autocd
shopt -s checkwinsize
shopt -s globstar
shopt -s histappend
