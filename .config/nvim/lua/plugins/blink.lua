return {
    "saghen/blink.cmp",
    -- release tags ship a prebuilt fuzzy-matcher binary (no Rust toolchain needed)
    version = "1.*",
    event = { "InsertEnter", "CmdlineEnter" },
    dependencies = { "L3MON4D3/LuaSnip" },
    opts = {
        snippets = { preset = "luasnip" },

        -- Same keys as the previous nvim-cmp setup.
        keymap = {
            preset = "none",
            ["<C-Space>"] = { "show", "show_documentation", "hide_documentation" },
            ["<C-e>"] = { "hide", "fallback" },
            ["<CR>"] = { "accept", "fallback" },
            ["<Tab>"] = { "accept", "fallback" },
            ["<C-n>"] = { "select_next", "fallback" },
            ["<C-p>"] = { "select_prev", "fallback" },
            ["<Down>"] = { "select_next", "fallback" },
            ["<Up>"] = { "select_prev", "fallback" },
            ["<C-b>"] = { "scroll_documentation_up", "fallback" },
            ["<C-f>"] = { "scroll_documentation_down", "fallback" },
        },

        completion = {
            -- like completeopt=menu,menuone,noinsert: first item selected, not inserted
            list = { selection = { preselect = true, auto_insert = false } },
            documentation = { auto_show = true, auto_show_delay_ms = 200 },
        },

        sources = {
            default = { "lsp", "path", "snippets", "buffer" },
        },

        -- noice handles the cmdline; cmp-cmdline was dropped earlier on purpose.
        cmdline = { enabled = false },

        signature = { enabled = true },
    },
}
