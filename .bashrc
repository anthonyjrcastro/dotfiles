[[ $- == *i* ]] || return

shopt -s autocd
shopt -s cdspell
shopt -s checkjobs
shopt -s checkwinsize
shopt -s dirspell
shopt -s extglob
shopt -s globstar
shopt -s histappend

HISTCONTROL=ignoreboth
HISTFILESIZE=100000
HISTSIZE=10000
HISTTIMEFORMAT='%F %T '

PS1='\[\e[32m\]\u\[\e[0m\]@\h \[\e[34m\]\W\[\e[0m\]\$ '

if command -v eza >/dev/null 2>&1; then
  alias ls=eza
  alias l.='eza -d .*'
  alias la='eza -a'
  alias ll='eza -l'
  alias lt='eza -T'
fi

if command -v fzf >/dev/null 2>&1; then
  export FZF_DEFAULT_OPTS=--color=light
  eval "$(fzf --bash)"
fi

if command -v git >/dev/null 2>&1; then
  alias gb='git branch'
  alias gd='git diff'
  alias gp='git push'
  alias gr='git remote'
  alias gs='git status'
fi

if command -v nvim >/dev/null 2>&1; then
  export EDITOR=nvim
  export MANPAGER='nvim +Man!'
fi

command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init bash)"
