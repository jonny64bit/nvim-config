-- Plugin management via Neovim's built-in vim.pack (see :h vim.pack).
--   :packupdate        review & apply updates (:w to confirm, :q to cancel)
--   :packdel <name>    remove a plugin from disk after deleting its file
-- Versions are pinned in nvim-pack-lock.json (commit it).

-- Build hooks. Must be registered before the first vim.pack.add() so they
-- also fire for installs.
vim.api.nvim_create_autocmd("PackChanged", {
    callback = function(ev)
        local name, kind = ev.data.spec.name, ev.data.kind
        if name == "nvim-treesitter" and kind == "update" then
            if not ev.data.active then vim.cmd.packadd("nvim-treesitter") end
            vim.cmd("TSUpdate")
        end
    end,
})

-- Load order matters: vim.pack has no dependency resolution, so plugins whose
-- setup touches another plugin must come after it. Colourscheme goes first.
local startup = {
    "catppuccin",
    "treesitter",
    "telescope",
    "telescope-ui-select",
    "nvim-lspconfig",
    "mason-nvim",
    "roslyn-nvim",
    "blink-cmp",
    "which-key", -- needed at startup by whichkey-keys.lua
    "lualine-nvim",
    "barbar",
    "indent-blankline",
    "hardtime",
    "neoscroll-nvim",
    "smear-cursor",
    "trouble",
    "zig", -- ftplugin, so it must be on the runtimepath before the first buffer
}

-- Loaded just after the UI is up (what lazy.nvim called "VeryLazy").
local deferred = {
    "noice-nvim",
    "flash-nvim",
    "yazi-nvim",
    "nvim-dap",
    "nvim-dap-view",
    "ramboe-dotnet-utils",
    "neotest",
}

local function load(list)
    for _, p in ipairs(list) do
        require("plugins." .. p)
    end
end

load(startup)

vim.api.nvim_create_autocmd("UIEnter", {
    once = true,
    callback = vim.schedule_wrap(function()
        load(deferred)
        vim.api.nvim_exec_autocmds("User", { pattern = "PackDeferredDone" })
    end),
})
