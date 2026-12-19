local u = require("config.pack-util")

u.add({
    u.gh("nvim-neotest/nvim-nio"),
    u.gh("nvim-lua/plenary.nvim"),
    u.gh("antoinemadec/FixCursorHold.nvim"),
    u.gh("nvim-neotest/neotest"),
    u.gh("nsidorenco/neotest-vstest"),
})

require("neotest").setup({
    adapters = {
        require("neotest-vstest")
    }
})
