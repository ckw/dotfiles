# Shared by every machine. OS differences go in os/, and anything specific to
# one machine goes in ~/.zshrc.local, which is not in the repo.

DOTFILES=${${(%):-%x}:A:h:h} # the repo, found through the ~/.zshrc symlink

export TERM=xterm-256color
export EDITOR=nvim
export PAGER=less
export XDG_CONFIG_HOME=$HOME/.config
export FZF_DEFAULT_COMMAND='rg --files --no-ignore-vcs --hidden'
export PYOPENCL_CTX=1
export PYOPENCL_COMPILER_OUTPUT=1

case $OSTYPE in
  darwin*) source $DOTFILES/zsh/os/darwin.zsh ;;
  linux*) source $DOTFILES/zsh/os/linux.zsh ;;
esac

[[ -s ~/.rvm/scripts/rvm ]] && source ~/.rvm/scripts/rvm
if [[ -f ~/.asdf/asdf.sh ]]; then
  source ~/.asdf/asdf.sh
  fpath=($ASDF_DIR/completions $fpath)
fi

# -U drops duplicates; (N-/) skips directories that do not exist
typeset -U path fpath
path=(~/.local/bin(N-/) ~/.pixi/bin(N-/) ~/.cargo/bin(N-/) $path $DOTFILES/bin)
export PATH

# History
HISTFILE=~/.zsh_history
HISTSIZE=100000
SAVEHIST=100000
setopt inc_append_history share_history extended_history
setopt hist_expire_dups_first hist_ignore_dups hist_ignore_all_dups
setopt hist_ignore_space hist_find_no_dups hist_save_no_dups

# Shell behavior
setopt auto_cd auto_pushd rc_quotes
setopt menu_complete # show a completion on the first Tab

# Vi mode
set -o vi
bindkey -M viins 'jk' vi-cmd-mode
bindkey '^R' history-incremental-search-backward

autoload -Uz compinit && compinit -u

source $DOTFILES/zsh/prompt.zsh
source $DOTFILES/zsh/aliases.zsh
source $DOTFILES/zsh/functions.zsh

[[ -f ~/.fzf.zsh ]] && source ~/.fzf.zsh
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local
true # start with a green prompt when the last test above is false
