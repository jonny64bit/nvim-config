local u = require("config.pack-util")

u.add({ u.gh("mason-org/mason.nvim") })

require("mason").setup({
    registries = {
        "github:mason-org/mason-registry",
        "github:Crashdummyy/mason-registry"
    },
})
