# dotfiles

Zsh, Neovim, Git and Ghostty config for macOS and Linux.

```sh
git clone git@github.com:ckw/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh -n        # show what would change
./install.sh           # link everything into place
brew bundle            # install the packages in Brewfile
```

`install.sh` can be run again at any time. Files it would replace are moved to
`<name>.bak-<date>` first.

| Path | What |
|---|---|
| `zsh/` | `.zshrc` loads the other files here |
| `zsh/os/` | the only macOS- or Linux-specific config |
| `nvim/lua/config/` | options, mappings, autocommands |
| `nvim/lua/plugins/` | one file per group of plugins, with their mappings |
| `git/` | config and global ignore |
| `bin/` | scripts, on `PATH` |
| `share/` | data used by the shell functions |

Settings for a single machine go in `~/.zshrc.local`, which is not tracked.
Installers that append to `~/.zshrc` are really editing `zsh/.zshrc`, so move
what they add there.
