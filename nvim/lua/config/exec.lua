-- Run text from the current buffer and insert the output below it.
local M = {}

local function normal(keys)
  vim.cmd("normal! " .. vim.keycode(keys))
end

local function open_line_below()
  normal("o<Esc>")
end

-- As typed after `:r!`, so % still expands to the current file name.
local function read_command(command)
  vim.cmd("r! " .. command)
end

function M.line()
  normal("mc")
  local command = vim.api.nvim_get_current_line():gsub("#", "\\#")
  open_line_below()
  read_command(command)
  normal("mr")
  open_line_below()
end

function M.line_bc()
  local expression = vim.api.nvim_get_current_line()
  open_line_below()
  read_command("echo 'scale=12;" .. expression .. "' | bc -l")
  open_line_below()
end

function M.paragraph()
  normal("{j")
  local first = vim.fn.line(".")
  normal("}")
  local lines = vim.fn.getline(first, vim.fn.line("."))
  open_line_below()
  read_command(table.concat(lines, " "))
  open_line_below()
end

function M.paragraph_python()
  normal("{j")
  local first = vim.fn.line(".")
  normal("}k")
  local script = vim.fn.tempname() .. ".py"
  vim.fn.writefile(vim.fn.getline(first, vim.fn.line(".")), script)
  read_command("python3 " .. vim.fn.shellescape(script))
  vim.fn.delete(script)
  open_line_below()
end

return M
