local u = require("config.pack-util")

u.add({ u.gh("seblyng/roslyn.nvim") })

---@module 'roslyn.config'
---@type RoslynNvimConfig
require("roslyn").setup({
    -- your configuration comes here; leave empty for default settings
})
