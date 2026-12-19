local u = require("config.pack-util")

u.add({
    u.gh("nvim-tree/nvim-web-devicons"),
    u.gh("nvim-lualine/lualine.nvim"),
})

require("lualine").setup({
    options = {
        globalstatus = true,
    }
})
