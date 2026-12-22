return {
  {
    "lewis6991/gitsigns.nvim",
    config = function()
      local gs = require("gitsigns")
      gs.setup()

      local map = vim.keymap.set
      map("n", "<leader>gj", function() gs.nav_hunk("next") end, { desc = "Next hunk" })
      map("n", "<leader>gk", function() gs.nav_hunk("prev") end, { desc = "Previous hunk" })
      map("n", "<leader>gb", gs.blame, { desc = "Blame file" })
      map("n", "<leader>gd", gs.diffthis, { desc = "Diff against index" })
      map("n", "<leader>gp", gs.preview_hunk, { desc = "Preview hunk" })
      map("n", "<leader>ga", gs.stage_hunk, { desc = "Stage or unstage hunk" })
      map("n", "<leader>gr", gs.reset_hunk, { desc = "Undo hunk" })
    end,
  },
}
