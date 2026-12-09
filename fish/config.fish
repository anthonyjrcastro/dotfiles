status is-interactive; or exit

set -g fish_greeting

if command -sq eza
  abbr -a ls eza
  abbr -a l. 'eza -d .*'
  abbr -a la 'eza -a'
  abbr -a ll 'eza -l'
  abbr -a lt 'eza -T'
end

if command -sq fzf
  set -gx FZF_DEFAULT_OPTS --color=light
  fzf --fish | source
end

if command -sq git
  abbr -a gb 'git branch'
  abbr -a gd 'git diff'
  abbr -a gp 'git push'
  abbr -a gr 'git remote'
  abbr -a gs 'git status'
end

if command -sq nvim
  set -gx EDITOR nvim
  set -gx MANPAGER 'nvim +Man!'
end

command -sq zoxide; and zoxide init fish | source
