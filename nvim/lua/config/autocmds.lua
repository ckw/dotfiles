local group = vim.api.nvim_create_augroup("config", { clear = true })

local function on(events, opts)
  opts.group = group
  vim.api.nvim_create_autocmd(events, opts)
end

vim.filetype.add({ extension = { bot = "bot", metal = "cpp" } })

on("TextYankPost", {
  desc = "Flash yanked text",
  callback = function()
    vim.hl.on_yank({ higroup = "IncSearch", timeout = 250, on_visual = false })
  end,
})

on("BufReadPost", {
  desc = "Reopen files at the last cursor position",
  command = [[if line("'\"") > 1 && line("'\"") <= line("$") | exe "normal! g'\"" | endif]],
})

-- Trailing whitespace means something in these: a hard line break in Markdown,
-- an empty context line in a patch.
local keep_whitespace = { markdown = true, diff = true, gitsendemail = true }

on("BufWritePre", {
  desc = "Strip trailing whitespace on save",
  callback = function()
    if vim.bo.binary or keep_whitespace[vim.bo.filetype] then
      return
    end
    local view = vim.fn.winsaveview()
    vim.cmd([[silent! keepjumps keeppatterns %s/\s\+$//e]])
    vim.fn.winrestview(view)
  end,
})

-- <CR> is mapped to @: in normal buffers; restore it where it does something.
on("CmdwinEnter", { command = "nnoremap <buffer> <CR> <CR>" })
on("FileType", { pattern = "qf", command = "nnoremap <buffer> <CR> <CR>" })

-- :Unicodify rewrites Haskell operators on the current line
vim.api.nvim_create_user_command("Unicodify", function()
  local line = vim.api.nvim_get_current_line()
  for _, pair in ipairs({
    { "<%-", "←" },
    { "::", "∷" },
    { " %-> ", " → " },
    { " %. ", " ∘ " },
    { "forall", "∀" },
    { " => ", " ⇒ " },
  }) do
    line = line:gsub(pair[1], pair[2])
  end
  vim.api.nvim_set_current_line(line)
end, { desc = "Haskell operators to unicode" })
