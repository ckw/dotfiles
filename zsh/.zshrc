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

autoload -Uz compinit && compinit -u

source $DOTFILES/zsh/prompt.zsh
source $DOTFILES/zsh/aliases.zsh
source $DOTFILES/zsh/functions.zsh

# fzf: ^R searches history, ^T inserts a path, **<Tab> completes. Its Alt-C is
# off: in vi mode it is the same as Esc then c, and Aerospace uses the key.
FZF_ALT_C_COMMAND=
FZF_CTRL_T_OPTS="--preview 'if [ -d {} ]; then ls -A {}; else bat --color=always --style=numbers --line-range=:200 {} 2> /dev/null || cat {}; fi'"
if [[ -f ~/.fzf.zsh ]]; then
  source ~/.fzf.zsh # fzf older than 0.48
elif (( $+commands[fzf] )) && [[ -z $ZSH_EXECUTION_STRING ]]; then # not for zsh -c
  source <(fzf --zsh)
fi

# z <part of a name> jumps to a folder visited before; zi picks from a list
(( $+commands[zoxide] )) && eval "$(zoxide init zsh)"

[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local

# A reminder of something I'm learning, dimmed, in new terminals
if [[ -t 1 && -z $ZSH_EXECUTION_STRING ]]; then
  print -nP '%F{8}'; $DOTFILES/bin/learn random; print -nP '%f'
fi
true # start with a green prompt when the last test above is false
