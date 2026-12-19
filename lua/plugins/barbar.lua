local u = require("config.pack-util")

vim.g.barbar_auto_setup = false

u.add({
    u.gh("lewis6991/gitsigns.nvim"),     -- OPTIONAL: for git status
    u.gh("nvim-tree/nvim-web-devicons"), -- OPTIONAL: for file icons
    u.gh("romgrk/barbar.nvim"),
})

require("barbar").setup({
    -- Sets the maximum padding width with which to surround each tab
    maximum_padding = 5,

    -- Sets the minimum padding width with which to surround each tab
    minimum_padding = 5,
})
