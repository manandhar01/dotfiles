return {
    "mrjones2014/smart-splits.nvim",
    build = "./kitty/install-kittens.bash",
    config = function()
        require("smart-splits").setup()

        vim.keymap.set("n", "<C-M-h>", require("smart-splits").resize_left)
        vim.keymap.set("n", "<C-M-j>", require("smart-splits").resize_down)
        vim.keymap.set("n", "<C-M-k>", require("smart-splits").resize_up)
        vim.keymap.set("n", "<C-M-l>", require("smart-splits").resize_right)

        vim.keymap.set("n", "<C-h>", require("smart-splits").move_cursor_left)
        vim.keymap.set("n", "<C-j>", require("smart-splits").move_cursor_down)
        vim.keymap.set("n", "<C-k>", require("smart-splits").move_cursor_up)
        vim.keymap.set("n", "<C-l>", require("smart-splits").move_cursor_right)
        vim.keymap.set("n", "<C-;>", require("smart-splits").move_cursor_previous)

        vim.keymap.set("n", "<leader>bh", require("smart-splits").swap_buf_left, { desc = "Swap buffer left" })
        vim.keymap.set("n", "<leader>bj", require("smart-splits").swap_buf_down, { desc = "Swap buffer down" })
        vim.keymap.set("n", "<leader>bk", require("smart-splits").swap_buf_up, { desc = "Swap buffer up" })
        vim.keymap.set("n", "<leader>bl", require("smart-splits").swap_buf_right, { desc = "Swap buffer right" })
    end,
}
