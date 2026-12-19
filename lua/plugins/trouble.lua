local u = require("config.pack-util")

u.add({ u.gh("folke/trouble.nvim") })

require("trouble").setup({}) -- for default options, refer to the configuration section for custom setup.

-- keymaps live in lua/whichkey-keys.lua
