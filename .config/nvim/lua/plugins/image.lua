return {
    "3rd/image.nvim",
    -- Load only where images get rendered: the filetypes of image.nvim's enabled
    -- integrations, or when an image file is opened directly (file hijacking).
    ft = { "markdown", "vimwiki", "asciidoc", "typst", "norg", "syslang" },
    event = {
        "BufReadPre *.png",
        "BufReadPre *.jpg",
        "BufReadPre *.jpeg",
        "BufReadPre *.gif",
        "BufReadPre *.webp",
        "BufReadPre *.avif",
    },
    config = function()
        require("image").setup({})
    end,
}
