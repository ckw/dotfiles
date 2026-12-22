# Learning

Delete things once they stick. `learn edit` opens this file.

## Shell

- `z dot`          jump to a visited folder (zoxide)
- `zi`             pick a visited folder from a list
- `^R`             fuzzy-search history (fzf)
- `^T`             insert a file path, with preview
- `nvim **<Tab>`   complete a path with fzf
- `bat file`       cat with syntax highlighting
- `h`              btop: `f` filter, `t` terminate, `q` quit
- `n` / `N`        next / previous file in a long git diff (delta)

## Neovim: surround

- `cs"'`           change " to '
- `ds(`            delete surrounding parentheses
- `ysiw]`          wrap word in brackets
- `S"`             wrap visual selection in quotes

## Neovim: files and undo

- `-`              open parent folder (oil); again to go up
- `:w`             in oil, apply renames, moves and deletes
- `<Space>dg`      undo history (undotree)

## Neovim: git hunks

- `<Space>gj` `gk` next / previous hunk
- `<Space>gp`      preview hunk
- `<Space>ga`      stage hunk
- `<Space>gr`      undo hunk
- `<Space>gb`      blame file
- `<Space>gd`      diff against index
