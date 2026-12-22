# ~/some/dir
# λ[I]                                                  branch commit ✗
autoload -U colors && colors
setopt prompt_subst

lambda="%(?,%{$fg[green]%}λ%{$reset_color%},%{$fg[red]%}λ%{$reset_color%})"
vim_ins_mode="%{$fg[cyan]%}[I]%{$reset_color%}"
vim_cmd_mode="%{$fg[yellow]%}[N]%{$reset_color%}"
vim_mode=$vim_ins_mode

PROMPT='
%~
${lambda}%{$reset_color%}${vim_mode} '

# https://github.com/topfunky/zsh-simple, cloned by install.sh
if [[ -x ~/zsh-simple/bin/git-cwd-info ]]; then
  RPROMPT='%{$fg[white]%} $(~/zsh-simple/bin/git-cwd-info)%{$reset_color%}'
fi

function zle-line-finish {
  vim_mode=$vim_ins_mode
}

function zle-keymap-select {
  vim_mode="${${KEYMAP/vicmd/${vim_cmd_mode}}/(main|viins)/${vim_ins_mode}}"
  zle reset-prompt
}

zle -N zle-line-finish
zle -N zle-keymap-select
