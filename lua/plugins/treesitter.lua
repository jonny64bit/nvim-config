local u = require("config.pack-util")

-- nvim-treesitter `main` branch (the old `master` branch is frozen).
-- It only installs parsers/queries; highlighting and indent are turned on
-- per buffer below. Needs the `tree-sitter` CLI and a C compiler.
u.add({ { src = u.gh("nvim-treesitter/nvim-treesitter"), version = "main" } })

local ts = require("nvim-treesitter")

local ensure_installed = {
    "javascript", "typescript", "c", "lua", "rust",
    "jsdoc", "bash", "c_sharp", "razor",
}
-- Async; does nothing for parsers that are already installed.
ts.install(ensure_installed)

-- Filetypes that also keep vim regex highlighting alongside treesitter.
local additional_vim_regex_highlighting = { markdown = true }

local function attach(buf, lang)
    if not pcall(vim.treesitter.start, buf, lang) then
        return false
    end
    vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    if additional_vim_regex_highlighting[vim.bo[buf].filetype] then
        vim.bo[buf].syntax = "ON"
    end
    return true
end

vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("user-treesitter", { clear = true }),
    callback = function(ev)
        local lang = vim.treesitter.language.get_lang(ev.match)
        if not lang or attach(ev.buf, lang) then
            return
        end
        -- auto_install: fetch a missing parser on first use, then attach.
        if vim.list_contains(ts.get_available(), lang) then
            ts.install(lang):await(function()
                vim.schedule(function()
                    if vim.api.nvim_buf_is_valid(ev.buf) then attach(ev.buf, lang) end
                end)
            end)
        end
    end,
})
