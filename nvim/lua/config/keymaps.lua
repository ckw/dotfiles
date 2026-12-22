-- Mappings that belong to a plugin live next to it in lua/plugins/.
local exec = require("config.exec")

local map = vim.keymap.set
local silent = { silent = true }

map("i", "jk", "<Esc>")

-- Swap ' and `: jump to the exact mark position with the easier key
map({ "n", "o" }, "'", "`")
map({ "n", "o" }, "`", "'")

-- , picks a register; ; / ? open the command-line window in insert mode
map({ "n", "v", "o" }, ",", '"')
map({ "n", "v", "o" }, ";", "q:i")
map("n", "/", [[q/i\v]])
map("n", "?", "q?i")
map("v", "/", [[/\v]])
map("n", "<leader>;", ",")
map("n", "<CR>", "@:") -- repeat the last command (see also autocmds.lua)

-- Motion
map({ "n", "v" }, "j", "gj")
map({ "n", "v" }, "k", "gk")
map("n", "gj", "j")
map("n", "gk", "k")
map({ "n", "v", "o" }, "<C-j>", "15j")
map({ "n", "v", "o" }, "<C-k>", "15k")
map({ "n", "v", "o" }, "<C-h>", "0")
map({ "n", "v", "o" }, "<C-l>", "$")
map("n", "<Tab>", "v%")
map("v", "<Tab>", "%")
map("n", "I", "gI")
map("n", "gI", "I")
map("n", "n", "nzz")
map("n", "N", "Nzz")

-- Windows
map("n", "<leader>h", "<C-w>h")
map("n", "<leader>j", "<C-w>j")
map("n", "<leader>k", "<C-w>k")
map("n", "<leader>l", "<C-w>l")
map("n", "<leader>v", "<C-w>v")
map("n", "<leader>s", "<C-w>s")
map("n", "<Up>", [[:exe "resize " . (winheight(0) * 3/2)<CR>]], silent)
map("n", "<Down>", [[:exe "resize " . (winheight(0) * 2/3)<CR>]], silent)
map("n", "<Right>", [[:exe "vertical resize " . (winwidth(0) * 3/2)<CR>]], silent)
map("n", "<Left>", [[:exe "vertical resize " . (winwidth(0) * 2/3)<CR>]], silent)

-- Files and buffers
map("n", "<leader>w", ":w<CR>")
map("n", "<leader>q", ":q<CR>")
map("n", "<leader>dd", "<C-^>")
map("n", "<leader>de", ":e<CR>")
map("n", "<leader>dE", ":bufdo! e!<CR>")
map("n", "<leader>dq", ":copen<CR>")
map("n", "<C-b>", "<Esc>:buffers<CR>")

-- Editing
map({ "n", "x" }, "<C-u>", "<C-a>") -- increment
map("n", "<leader>o", "o<Esc>0d$k", silent) -- blank line below
map("n", "<leader>O", "O<Esc>0d$j", silent) -- blank line above
map("n", "<leader>n", "q:inorm<Space>")
map("n", "<leader>i", "q:inorm! gg=G<CR>") -- reindent file
map("n", "<leader>da", "q:inorm! ==j0<CR>") -- reindent line, move down
map("n", "<leader>z", [[:%s/\<<C-r>=expand("<cword>")<CR>\>/]]) -- replace word
map("n", "<leader>p", "zfip") -- fold paragraph
map("n", "<leader>u", "za") -- toggle fold

-- Toggles
map("n", "<leader>di", ":set invlist<CR>")
map("n", "<leader>dp", ":set paste! paste?<CR>")
map("n", "<leader>dr", ":set relativenumber! relativenumber?<CR>")
map("n", "<leader>dso", ":syn on<CR>")
map("n", "<leader>t", function() require("config.theme").rotate() end, { desc = "Next color scheme" })

-- Config
map("n", "<leader>ev", ":e $MYVIMRC<CR>")
map("n", "<leader>dsv", function()
  -- lazy.nvim can't be re-sourced, so reload everything except the plugins
  for _, name in ipairs({ "exec", "options", "keymaps", "autocmds" }) do
    package.loaded["config." .. name] = nil
  end
  for _, name in ipairs({ "options", "keymaps", "autocmds" }) do
    require("config." .. name)
  end
  vim.notify("config reloaded")
end, { desc = "Reload config" })

-- Run text from the buffer and insert its output below
map("n", "sx", exec.line, { desc = "Run line in shell" })
map("n", "sp", exec.paragraph, { desc = "Run paragraph in shell" })
map("n", "sc", exec.line_bc, { desc = "Evaluate line with bc" })
map("n", "sk", exec.paragraph_python, { desc = "Run paragraph with Python" })

map("n", "sd", function()
  vim.cmd.enew()
  vim.bo.buftype = "nofile"
  vim.bo.bufhidden = "hide"
end, { desc = "Scratch buffer" })
