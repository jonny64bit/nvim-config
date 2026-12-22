local wk = require("which-key")

-- ICONS https://www.nerdfonts.com/cheat-sheet

wk.add({
    -- Telescope
    { "<leader>f", group = "Telescope", icon = "" },
    { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find Files", icon = "" },
    { "<leader>fg", "<cmd>Telescope git_files<cr>", desc = "Find Files Git", icon = "" },
    { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Find Buffers", icon = "" },
    { "<leader>ft", "<cmd>Telescope live_grep<cr>", desc = "Find Text", icon = "󰦨" },
    { "<leader>fo", "<cmd>Telescope oldfiles<cr>", desc = "Find Old Files", icon = "" },
    { "<leader>fc", "<cmd>Telescope commands<cr>", desc = "Find Commands", icon = "" },
    { "<leader>fk", "<cmd>Telescope keymaps<cr>", desc = "Find Keymaps", icon = "" },
    { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Find Help", icon = "󰋖" },
    { "<leader>fy", "<cmd>Telescope registers<cr>", desc = "Find Registers", icon = "󰳴" },
    { "<leader>fr", "<cmd>Telescope lsp_references<cr>", desc = "Find References", icon = "" },
    { "<leader>fi", "<cmd>Telescope lsp_implementations<cr>", desc = "Find Implementations", icon = "" },
    { "<leader>fd", "<cmd>Telescope lsp_definitions<cr>", desc = "Find Definitions", icon = "" },
    { "<leader>fT", "<cmd>Telescope lsp_type_definitions<cr>", desc = "Find Types", icon = "󰛦" },

    -- Plugins (vim.pack) and tooling
    { "<leader>p", group = "Plugins", icon = "" },
    { "<leader>pu", "<cmd>packupdate<cr>", desc = "Update (review, :w to apply)", icon = "󰚰" },
    { "<leader>ps", "<cmd>packupdate ++offline<cr>", desc = "Status (no download)", icon = "" },
    { "<leader>pl", "<cmd>packupdate ++lockfile<cr>", desc = "Restore from Lockfile", icon = "" },
    { "<leader>pc", "<cmd>packdel ++all<cr>", desc = "Clean Unused", icon = "󰃢" },
    { "<leader>ph", "<cmd>checkhealth vim.pack<cr>", desc = "Health", icon = "󰓙" },
    { "<leader>pt", "<cmd>TSUpdate<cr>", desc = "Update Treesitter Parsers", icon = "" },
    { "<leader>pm", "<cmd>Mason<cr>", desc = "Mason", icon = "" },

    -- Goto
    { "<leader>g", group = "Goto", icon = "" },
    { "<leader>gg", vim.lsp.buf.hover, desc = "Details", icon = "" },
    { "<leader>gd", vim.lsp.buf.definition, desc = "Definition", icon = "󱛉" },
    { "<leader>go", vim.lsp.buf.declaration, desc = "Declaration", icon = "󰺄" },
    { "<leader>gi", "<cmd>Telescope lsp_implementations<cr>", desc = "Implementations", icon = "󰭤" },
    { "<leader>gy", vim.lsp.buf.type_definition, desc = "Type Definition", icon = "󱙼" },
    { "<leader>gr", "<cmd>Telescope lsp_references<cr>", desc = "References", icon = "" },
    { "<leader>gs", vim.lsp.buf.signature_help, desc = "Signature Help", icon = "󰞋" },

    -- Refactor
    { "<leader>r", group = "Refactor", icon = "󱍷" },
    { "<leader>rr", function() vim.lsp.buf.format({ async = true }) end, desc = "Format", icon = "󰉼" },
    { "<leader>rn", vim.lsp.buf.rename, desc = "Rename", icon = "󰑕" },
    { "<leader>rp", vim.lsp.buf.code_action, desc = "Code Action", icon = "" },

    -- Trouble
    { "<leader>x", group = "Trouble", icon = "" },
    { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnostics", icon = "" },
    { "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Buffer Diagnostics", icon = "" },
    { "<leader>xs", "<cmd>Trouble symbols toggle focus=false<cr>", desc = "Symbols", icon = "" },
    { "<leader>xl", "<cmd>Trouble lsp toggle focus=false win.position=right<cr>", desc = "LSP Definitions / References", icon = "" },
    { "<leader>xL", "<cmd>Trouble loclist toggle<cr>", desc = "Location List", icon = "" },
    { "<leader>xQ", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix List", icon = "" },

    -- Files (yazi)
    { "<leader>-", "<cmd>Yazi<cr>", mode = { "n", "v" }, desc = "Yazi (current file)", icon = "󰇥" },
    { "<leader>e", group = "Explorer", icon = "󰇥" },
    { "<leader>ee", "<cmd>Yazi<cr>", desc = "Current File", icon = "󰇥" },
    { "<leader>ew", "<cmd>Yazi cwd<cr>", desc = "Working Directory", icon = "" },
    { "<leader>er", "<cmd>Yazi toggle<cr>", desc = "Resume Last Session", icon = "" },
    { "<c-up>", "<cmd>Yazi toggle<cr>", desc = "Resume Yazi", icon = "󰇥" },

    -- Notifications (noice)
    { "<leader>n", group = "Notifications", icon = "󰂚" },
    { "<leader>nh", "<cmd>Noice history<cr>", desc = "History", icon = "" },
    { "<leader>nl", "<cmd>Noice last<cr>", desc = "Last Message", icon = "󰍡" },
    { "<leader>ne", "<cmd>Noice errors<cr>", desc = "Errors", icon = "" },
    { "<leader>nd", "<cmd>Noice dismiss<cr>", desc = "Dismiss All", icon = "󰎟" },

    -- Buffers
    { "<C-h>", "<cmd>bprevious<cr>", desc = "Last Buffer", icon = "" },
    { "<C-l>", "<cmd>bnext<cr>", desc = "Next Buffer", icon = "" },
    { "<leader>q", "<cmd>bd<cr>", desc = "Close Buffer", icon = "󰅗" },

    -- Flash
    { "<leader>s", function() require("flash").jump() end, mode = { "n", "x", "o" }, desc = "Flash", icon = "" },

    -- Hardtime
    {
        "<leader>h",
        function()
            local ht = require("hardtime")
            ht.toggle()
            vim.notify("Hardtime " .. (ht.is_plugin_enabled and "enabled" or "disabled"))
        end,
        desc = "Toggle Hardtime",
        icon = "󰓅",
    },

    -- Test (neotest)
    { "<leader>t", group = "Test", icon = "󰙨" },
    { "<leader>ta", function() require("neotest").run.run({ suite = true }) end, desc = "All Tests", icon = "" },
    { "<leader>tf", function() require("neotest").run.run(vim.fn.expand("%")) end, desc = "File Tests", icon = "" },
    { "<leader>tt", function() require("neotest").run.run() end, desc = "Closest", icon = "󰮭" },
    { "<leader>td", function() require("neotest").run.run({ strategy = "dap" }) end, desc = "Debug Closest", icon = "󰃤" },
    { "<leader>tl", function() require("neotest").run.run_last() end, desc = "Run Last", icon = "" },
    { "<leader>tx", function() require("neotest").run.stop() end, desc = "Stop", icon = "" },
    { "<leader>ts", function() require("neotest").summary.toggle() end, desc = "Summary", icon = "󰙅" },
    { "<leader>to", function() require("neotest").output.open({ enter = true }) end, desc = "Output", icon = "󰆍" },
    { "<leader>tp", function() require("neotest").output_panel.toggle() end, desc = "Output Panel", icon = "" },

    -- Debug (dap / dap-view)
    { "<leader>d", group = "Debug/Run", icon = "" },
    { "<leader>dd", function() require("dap").continue() end, desc = "Debug / Continue", icon = "" },
    { "<leader>dt", function() require("dap").toggle_breakpoint() end, desc = "Toggle Breakpoint", icon = "" },
    { "<leader>dB", function() require("dap").set_breakpoint(vim.fn.input("Condition: ")) end, desc = "Conditional Breakpoint", icon = "" },
    { "<leader>dC", function() require("dap").clear_breakpoints() end, desc = "Clear Breakpoints", icon = "󰅙" },
    { "<leader>do", function() require("dap").step_over() end, desc = "Step Over", icon = "" },
    { "<leader>di", function() require("dap").step_into() end, desc = "Step Into", icon = "" },
    { "<leader>dO", function() require("dap").step_out() end, desc = "Step Out", icon = "" },
    { "<leader>dc", function() require("dap").run_to_cursor() end, desc = "Run to Cursor", icon = "󰆿" },
    { "<leader>dr", function() require("dap").run_last() end, desc = "Run Last", icon = "" },
    { "<leader>dq", function() require("dap").terminate() end, desc = "Terminate", icon = "" },
    { "<leader>dv", "<cmd>DapViewToggle<cr>", desc = "View", icon = "󰈈" },
    { "<leader>dw", "<cmd>DapViewWatch<cr>", mode = { "n", "v" }, desc = "Watch Expression", icon = "󰂥" },
})

-- Clipboard
wk.add({
    { "<C-c>", '"+y', mode = { "n", "v" }, desc = "Copy Clipboard" },
    { "<C-x>", '"+d', mode = { "n", "v" }, desc = "Cut Clipboard" },
    { "<C-v>", '"+p', mode = { "n", "v" }, desc = "Paste Clipboard" },
    { "<C-v>", "<C-r>+", mode = "i", desc = "Paste Clipboard" },
})
