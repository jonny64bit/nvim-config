local u = require("config.pack-util")

-- mark netrw as loaded so it's not loaded at all.
-- More details: https://github.com/mikavilpas/yazi.nvim/issues/802
vim.g.loaded_netrwPlugin = 1

u.add({
    u.gh("nvim-lua/plenary.nvim"),
    { src = u.gh("mikavilpas/yazi.nvim"), version = vim.version.range("*") }, -- latest stable version
})

---@type YaziConfig | {}
require("yazi").setup({
    floating_window_scaling_factor = 1,
    -- if you want to open yazi instead of netrw, see below for more info
    open_for_directories = false,
    keymaps = {
        show_help = "<f1>",
    },
})

vim.keymap.set({ "n", "v" }, "<leader>-", "<cmd>Yazi<cr>", { desc = "Yazi!" })
vim.keymap.set("n", "<leader>cw", "<cmd>Yazi cwd<cr>", { desc = "Open the file manager in nvim's working directory" })
vim.keymap.set("n", "<c-up>", "<cmd>Yazi toggle<cr>", { desc = "Resume the last yazi session" })
