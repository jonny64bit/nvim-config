local u = require("config.pack-util")

u.add({ u.gh("lukas-reineke/indent-blankline.nvim") })

---@module "ibl"
---@type ibl.config
require("ibl").setup({})
