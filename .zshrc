typeset -U path fpath
PATH_TO_DOTFILES=${${(%):-%x}:A:h}

# The dotfiles no longer pull themselves on every shell start; update explicitly.
dotup() { git -C "$PATH_TO_DOTFILES" pull --rebase --autostash && exec zsh; }

source ~/.aliases
source ~/.fun

source "$PATH_TO_DOTFILES/.zsh_path"

ZSH=$HOME/.oh-my-zsh

export LS_COLORS="di=1;:ln=35;:so=32;:pi=33;:ex=31;:bd=34;46:cd=34;43:su=0;41:sg=0;46:tw=0;42:ow=0;43:"

SOLARIZED_THEME=dark
ZSH_THEME="blinks"
DISABLE_CORRECTION="true"
COMPLETION_WAITING_DOTS="true"
plugins=(gitfast)

# Completion dirs must be on fpath before oh-my-zsh runs compinit.
fpath=(
  "$HOME/.local/share/zsh/site-functions"
  ${HOMEBREW_PREFIX:+$HOMEBREW_PREFIX/share/zsh/site-functions}
  $fpath
)
[[ -d $HOME/.cache/zsh ]] || mkdir -p "$HOME/.cache/zsh"
ZSH_COMPDUMP="$HOME/.cache/zsh/zcompdump-$ZSH_VERSION"
zstyle ':omz:update' mode reminder

source $ZSH/oh-my-zsh.sh
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}

export EDITOR=vim
HISTSIZE=100000
SAVEHIST=100000
setopt hist_ignore_all_dups

# nvm loads on first use; node/npm/npx come from .zsh_path without it.
nvm() { unfunction nvm; source "${HOMEBREW_PREFIX:-/opt/homebrew}/opt/nvm/nvm.sh"; nvm "$@"; }

export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
export FZF_CTRL_T_COMMAND=$FZF_DEFAULT_COMMAND
export FZF_ALT_C_COMMAND='fd --type d --hidden --exclude .git'
(( $+commands[fzf] )) && source <(fzf --zsh) 2>/dev/null

source ~/.projects.env

if [ -f "${HOMEBREW_PREFIX:-/opt/homebrew}/share/google-cloud-sdk/path.zsh.inc" ]; then . "${HOMEBREW_PREFIX:-/opt/homebrew}/share/google-cloud-sdk/path.zsh.inc"; fi
if [ -f "${HOMEBREW_PREFIX:-/opt/homebrew}/share/google-cloud-sdk/completion.zsh.inc" ]; then . "${HOMEBREW_PREFIX:-/opt/homebrew}/share/google-cloud-sdk/completion.zsh.inc"; fi

[ -f ~/.zshrc.local ] && source ~/.zshrc.local
