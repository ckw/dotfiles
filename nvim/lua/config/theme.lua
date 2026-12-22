local M = {}

-- In colors/. All but ckw are copied from github.com/flazz/vim-colorschemes,
-- which has file names that clash on macOS and so cannot be updated by lazy.
local schemes = { "ckw", "inkpot", "deus", "cobalt", "Dev_Delight", "borland", "asu1dark", "breeze" }
local current = 1

function M.apply(name)
  vim.cmd.colorscheme(name)
  vim.cmd("highlight CursorLine cterm=NONE ctermbg=17")
end

function M.rotate()
  current = current % #schemes + 1
  M.apply(schemes[current])
  vim.notify(schemes[current])
end

return M
