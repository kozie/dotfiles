return {
    "nvim-telescope/telescope.nvim",
    tag = "v0.2.2",
    cmd = "Telescope",
    dependencies = {
        "nvim-lua/plenary.nvim",
        { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    keys = {
        { "<leader>pf", "<cmd>Telescope find_files<CR>", desc = "Fuzzy find files in cwd" },
        { "<leader>pr", "<cmd>Telescope oldfiles<CR>", desc = "Fuzzy find recent files" },
        { "<leader>ph", "<cmd>Telescope help_tags<CR>", desc = "Find help tags" },
        { "<leader>pm", "<cmd>Telescope man_pages<CR>", desc = "Find man pages" },
        { "<C-p>", "<cmd>Telescope git_files<CR>", desc = "Fuzzy find git files" },
        { "<Tab>", "<cmd>Telescope buffers<CR>", desc = "Find buffers" },
        {
            "<leader>ps",
            function()
                require("telescope.builtin").grep_string({ search = vim.fn.input("Grep > ") })
            end,
            desc = "Search for a string in cwd",
        },
    },
    opts = {
        defaults = { path_display = { "smart" } },
    },
    config = function(_, opts)
        local telescope = require("telescope")
        telescope.setup(opts)
        telescope.load_extension("fzf")
        telescope.load_extension("session-lens")
    end,
}
