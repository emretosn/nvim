return {
    "voldikss/vim-floaterm",
    keys = {
        { "<leader>tt", "<cmd>FloatermToggle<CR>", desc = "Toggle Floaterm" },
    },
    init = function()
        vim.g.floaterm_width = 0.9
        vim.g.floaterm_height = 0.9
        vim.g.floaterm_borderchars = "─│─│╭╮╯╰"
        vim.g.floaterm_title = ""
    end,
}
