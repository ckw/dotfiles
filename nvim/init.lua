vim.loader.enable()

require("config.options") -- first: sets the leader key, which plugin specs use
require("config.keymaps")
require("config.autocmds")
require("config.theme").apply("ckw")
require("config.lazy")
