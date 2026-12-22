return {
  {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      local map = vim.keymap.set
      map("n", "ss", ":Telescope find_files<CR>")
      map("n", "<leader>f", ":Telescope current_buffer_fuzzy_find<CR>")
      map("n", "<leader>a", ":Telescope grep_string<CR>")
    end,
  },
  "junegunn/fzf",
  "junegunn/fzf.vim",
  "jremmen/vim-ripgrep",
}
