local u = require("config.pack-util")

u.add({
    -- optional: provides snippets for the snippet source
    u.gh("rafamadriz/friendly-snippets"),
    -- pinned to the v1 line; v2 is under active development with many breaking
    -- changes. v1 downloads a prebuilt fuzzy matcher during setup, so it needs
    -- neither a build step nor the `saghen/blink.lib` dependency that v2 requires.
    { src = u.gh("saghen/blink.cmp"), version = vim.version.range("1") },
})

---@module 'blink.cmp'
---@type blink.cmp.Config
require("blink.cmp").setup({
    -- 'default' (recommended) for mappings similar to built-in completions (C-y to accept)
    -- 'super-tab' for mappings similar to vscode (tab to accept)
    -- 'enter' for enter to accept
    -- 'none' for no mappings
    --
    -- All presets have the following mappings:
    -- C-space: Open menu or open docs if already open
    -- C-n/C-p or Up/Down: Select next/previous item
    -- C-e: Hide menu
    -- C-k: Toggle signature help (if signature.enabled = true)
    --
    -- See :h blink-cmp-config-keymap for defining your own keymap
    keymap = { preset = 'default' },

    appearance = {
        -- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
        -- Adjusts spacing to ensure icons are aligned
        nerd_font_variant = 'normal'
    },

    -- (Default) Only show the documentation popup when manually triggered
    completion = { documentation = { auto_show = true } },

    sources = {
        default = { 'lsp', 'path', 'snippets', 'buffer' },
    },

    signature = { enabled = true },

    -- Rust fuzzy matcher for typo resistance and significantly better performance,
    -- falling back to the lua implementation when the prebuilt binary isn't
    -- available (rather than erroring out and taking completion down with it).
    -- Use `implementation = "lua"` to always use lua, or "rust" to hard-require it.
    --
    -- See the fuzzy documentation for more information
    fuzzy = { implementation = "prefer_rust" }
})
