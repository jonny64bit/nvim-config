local u = require("config.pack-util")

u.add({
    u.gh("MunifTanjim/nui.nvim"),
    u.gh("m4xshen/hardtime.nvim"),
})

require("hardtime").setup({
    restriction_mode = "hint"
})
