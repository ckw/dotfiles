return {
  -- ysiw] adds, cs"' changes, ds( deletes; S wraps a visual selection
  { "kylechui/nvim-surround", opts = {} },
  {
    "mbbill/undotree",
    init = function()
      vim.g.undotree_WindowLayout = 2 -- tree on the left, diff along the bottom
      vim.g.undotree_SplitWidth = 45
      vim.g.undotree_DiffpanelHeight = 15
      vim.g.undotree_SetFocusWhenToggle = 1
      vim.keymap.set("n", "<leader>dg", ":UndotreeToggle<CR>")
    end,
  },
}
