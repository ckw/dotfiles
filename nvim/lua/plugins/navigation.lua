return {
  {
    "stevearc/oil.nvim", -- edit a directory like a buffer; :w applies changes
    config = function()
      require("oil").setup({
        delete_to_trash = true,
        view_options = { show_hidden = true },
        keymaps = { ["<C-h>"] = false, ["<C-l>"] = false }, -- keep 0 and $
      })
      vim.keymap.set("n", "-", ":Oil<CR>", { silent = true, desc = "Open parent directory" })
    end,
  },
  {
    "easymotion/vim-easymotion",
    init = function()
      vim.g.EasyMotion_do_mapping = 0
      vim.g.EasyMotion_keys = "asdfjkl;eirughwptyo"
      vim.g.EasyMotion_smartcase = 1
      vim.g.EasyMotion_startofline = 0
      vim.keymap.set("n", "f", "<Plug>(easymotion-bd-f)", { remap = true })
    end,
  },
  {
    "gennaro-tedesco/nvim-peekup", -- register viewer
    init = function()
      vim.g.peekup_open = "<leader>r"
    end,
  },
  {
    "ckw/mru-buffer-picker",
    opts = { keys = "asdfjkl;eirughwptyo" },
    keys = {
      { "<leader><leader>", function() require("mru_buffer_picker").open() end, desc = "Recent buffers" },
    },
  },
}
