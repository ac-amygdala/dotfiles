typeset -U path fpath

for _brew in /opt/homebrew/bin/brew /usr/local/bin/brew; do
  [[ -x $_brew ]] && { eval "$("$_brew" shellenv)"; break; }
done
unset _brew

source ~/.orbstack/shell/init.zsh 2>/dev/null || :

source "${${(%):-%x}:A:h}/.zsh_path"
