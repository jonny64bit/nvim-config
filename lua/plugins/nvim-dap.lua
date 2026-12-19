local u = require("config.pack-util")

u.add({
    u.gh("nvim-neotest/nvim-nio"),
    u.gh("mfussenegger/nvim-dap"),
    u.gh("rcarriga/nvim-dap-ui"),
})

require("config.nvim-dap")
