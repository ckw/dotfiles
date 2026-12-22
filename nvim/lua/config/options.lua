vim.g.mapleader = " "

local o = vim.opt

-- Look
o.termguicolors = true
o.background = "dark"
o.cursorline = true
o.signcolumn = "yes" -- always there, so text does not shift when signs appear
o.cmdheight = 4
o.scrolloff = 5
o.showmatch = true
o.visualbell = true
o.list = true
o.listchars = { tab = "> ", trail = "-", eol = "$" }
o.fillchars = { stl = " ", stlnc = " " }
o.rulerformat = "%30(%=:b%n%y%m%r%w %l,%c%V %P%)"
o.synmaxcol = 2048 -- syntax coloring very long lines is slow
o.lazyredraw = true

-- Search
o.ignorecase = true
o.smartcase = true
o.gdefault = true

-- Editing
o.expandtab = true
o.shiftwidth = 2
o.softtabstop = 2
o.textwidth = 79
o.formatoptions = "qrn1"
o.completeopt = { "menu", "menuone", "noselect" }
o.timeoutlen = 500

-- Files
o.undofile = true
o.undolevels = 2000
o.history = 1000
o.swapfile = false
o.modelines = 0

-- Clipboard
o.clipboard = "unnamedplus"

-- Over SSH, send yanks to the local terminal's clipboard with OSC 52 (not the
-- remote Mac's pbcopy). Paste from nvim's own register: reading the clipboard
-- over OSC 52 makes Ghostty prompt on every `p` (clipboard=unnamedplus).
if os.getenv("SSH_TTY") then
  local osc52 = require("vim.ui.clipboard.osc52")
  local function paste()
    return { vim.fn.split(vim.fn.getreg(""), "\n"), vim.fn.getregtype("") }
  end
  vim.g.clipboard = {
    name = "OSC 52",
    copy = { ["+"] = osc52.copy("+"), ["*"] = osc52.copy("*") },
    paste = { ["+"] = paste, ["*"] = paste },
  }
end
