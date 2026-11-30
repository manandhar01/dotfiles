return {
    "neovim/nvim-lspconfig",
    dependencies = {
        { "mason-org/mason.nvim", config = true },
        "mason-org/mason-lspconfig.nvim",
        { "j-hui/fidget.nvim", opts = {} },
    },

    config = function()
        local capabilities = require("cmp_nvim_lsp").default_capabilities()

        vim.lsp.config("ts_ls", {
            init_options = {
                preferences = {
                    importModuleSpecifierPreference = "relative",
                    importModuleSpecifierEnding = "minimal",
                },
            },

            capabilities = capabilities,

            on_attach = function(client)
                client.server_capabilities.documentFormattingProvider = false
                client.server_capabilities.documentRangeFormattingProvider = false
            end,
        })

        vim.lsp.config("lua_ls", {
            capabilities = capabilities,
        })

        vim.lsp.config("bashls", {
            capabilities = capabilities,
        })

        vim.lsp.config("css_variables", {
            capabilities = capabilities,
        })

        vim.lsp.config("cssls", {
            capabilities = capabilities,
        })

        vim.lsp.config("texlab", {
            capabilities = capabilities,
        })

        vim.lsp.config("gopls", {
            capabilities = capabilities,
        })

        vim.api.nvim_create_autocmd("LspAttach", {
            group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
            callback = function(event)
                local map = function(keys, func, desc, mode)
                    mode = mode or "n"
                    vim.keymap.set(mode, keys, func, { buffer = event.buf, nowait = true, desc = "LSP: " .. desc })
                end

                local telescope = require("telescope.builtin")

                map("gd", telescope.lsp_definitions, "[G]oto [D]efinition")
                map("gr", telescope.lsp_references, "[G]oto [R]eferences")
                map("gI", telescope.lsp_implementations, "[G]oto [I]mplementation")
                map("gD", vim.lsp.buf.declaration, "[G]oto [D]eclaration")
                map("K", vim.lsp.buf.hover, "")

                map("<C-g>d", function()
                    telescope.lsp_definitions({ jump_type = "vsplit" })
                end, "[Vsplit] Goto Definition")
                map("<C-g>r", function()
                    telescope.lsp_references({ jump_type = "vsplit" })
                end, "[Vsplit] Goto References")
                map("<C-g>I", function()
                    telescope.lsp_implementations({ jump_type = "vsplit" })
                end, "[Vsplit] Goto Implementation")
                map("<C-g>D", function()
                    vim.cmd("vsplit")
                    vim.lsp.buf.declaration()
                end, "[Vsplit] Goto Declaration")

                map("<leader>D", require("telescope.builtin").lsp_type_definitions, "Type [D]efinition")
                map("<leader>ds", require("telescope.builtin").lsp_document_symbols, "[D]ocument [S]ymbols")
                map("<leader>sS", require("telescope.builtin").lsp_dynamic_workspace_symbols, "[S]earch workspace [S]ymbols")
                map("<leader>rn", vim.lsp.buf.rename, "[R]e[n]ame")
                map("<leader>ca", vim.lsp.buf.code_action, "[C]ode [A]ction", { "n", "x" })

                -- vim.keymap.set('n', '<C-k>', vim.lsp.buf.signature_help, opts)
                -- vim.keymap.set('n', '<space>wa', vim.lsp.buf.add_workspace_folder, opts)
                -- vim.keymap.set('n', '<space>wr', vim.lsp.buf.remove_workspace_folder, opts)
                -- vim.keymap.set('n', '<space>wl', function()
                --     print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
                -- end, opts)
                -- vim.keymap.set('n', '<space>f', function()
                --     vim.lsp.buf.format { async = true }
                -- end, opts)
            end,
        })
    end,
}
