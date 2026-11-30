return {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    -- The `main` branch dropped the old `require("nvim-treesitter.configs").setup()`
    -- API, so parsers are installed and started manually below. Load eagerly so the
    -- FileType autocmds are registered before the first buffer's FileType fires.
    lazy = false,
    branch = "main",
    opts = {
        ensure_installed = {
            "bash",
            "c",
            "cpp",
            "css",
            "diff",
            "go",
            "html",
            "javascript",
            "json",
            "json5",
            "latex",
            "lua",
            "luadoc",
            "markdown",
            "markdown_inline",
            "python",
            "query",
            "ruby",
            "rust",
            "scss",
            "toml",
            "tsx",
            "typescript",
            "vim",
            "vimdoc",
            "xml",
            "yaml",
        },
    },
    config = function(_, opts)
        local ts = require("nvim-treesitter")

        -- Async; already-installed parsers are skipped.
        ts.install(opts.ensure_installed)

        local available = {}
        for _, lang in ipairs(ts.get_available()) do
            available[lang] = true
        end

        -- vimtex provides folds for tex (after/ftplugin/tex.lua).
        local no_ts_folds = { tex = true }

        local function attach(buf, lang, ft)
            if not vim.api.nvim_buf_is_valid(buf) or not pcall(vim.treesitter.start, buf, lang) then
                return
            end
            if no_ts_folds[ft] then
                return
            end
            for _, win in ipairs(vim.fn.win_findbuf(buf)) do
                vim.wo[win][0].foldmethod = "expr"
                vim.wo[win][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
            end
        end

        -- Start treesitter for any filetype with a known parser, installing the
        -- parser in the background first if needed (never blocks the UI).
        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true }),
            callback = function(ev)
                local lang = vim.treesitter.language.get_lang(ev.match)
                if not lang or not available[lang] then
                    return
                end

                if vim.list_contains(ts.get_installed(), lang) then
                    attach(ev.buf, lang, ev.match)
                else
                    ts.install({ lang }):await(function(err)
                        if not err then
                            vim.schedule(function()
                                attach(ev.buf, lang, ev.match)
                            end)
                        end
                    end)
                end
            end,
        })
    end,
}
