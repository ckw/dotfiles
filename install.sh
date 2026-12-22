#! /usr/bin/env bash
# Link the config files into place. Safe to run again at any time: correct
# links are left alone, and existing files are moved to <name>.bak-<date>.
#
#   ./install.sh       make the changes
#   ./install.sh -n    only print them
set -euo pipefail

repo=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)
config=$HOME/.config
dry_run=false

case ${1-} in
  '') ;;
  -n) dry_run=true ;;
  *) echo "usage: $0 [-n]" >&2; exit 2 ;;
esac

run() {
  echo "$*"
  $dry_run || "$@"
}

# link <path in repo> <destination>
link() {
  local source=$repo/$1 dest=$2 current
  if [[ -L $dest ]]; then
    current=$(readlink "$dest")
    [[ ${current%/} == "$source" ]] && return
    run rm "$dest" # a link has no content of its own to back up
  elif [[ -e $dest ]]; then
    run mv "$dest" "$dest.bak-$(date +%Y%m%d%H%M%S)"
  fi
  [[ -d $(dirname "$dest") ]] || run mkdir -p "$(dirname "$dest")"
  run ln -s "$source" "$dest"
}

link zsh/.zshrc "$HOME/.zshrc"
link git/.gitconfig "$HOME/.gitconfig"
link git/ignore "$config/git/ignore"
link nvim "$config/nvim"
link ghostty/config.ghostty "$config/ghostty/config.ghostty"

# bin/ is on PATH in zsh; these two are also used by programs outside a shell
link bin/gstats "$HOME/.local/bin/gstats"
link bin/times-tables "$HOME/.local/bin/times-tables"

# Left over from when this repo had a .vimrc
if [[ -L $HOME/.vimrc && ! -e $HOME/.vimrc && $(readlink "$HOME/.vimrc") == */dotfiles/* ]]; then
  run rm "$HOME/.vimrc"
fi

# Git status in the prompt
[[ -d $HOME/zsh-simple ]] || run git clone https://github.com/topfunky/zsh-simple.git "$HOME/zsh-simple"

command -v nvim > /dev/null || echo "note: install the packages with: brew bundle --file=$repo/Brewfile"
echo "done"
