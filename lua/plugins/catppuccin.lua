local u = require("config.pack-util")

u.add({ { src = u.gh("catppuccin/nvim"), name = "catppuccin" } })

require("catppuccin").setup({
    integrations = {
        blink_cmp = true,
        treesitter = true,
        flash = true,
        telescope = {
            enabled = true
        },
        which_key = true
    }
})

vim.cmd.colorscheme "catppuccin-mocha"
