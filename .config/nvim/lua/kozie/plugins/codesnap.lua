return {
    "mistricky/codesnap.nvim",
    tag = "v2.1.1",
    cmd = { "CodeSnap", "CodeSnapSave", "CodeSnapASCII", "CodeSnapHighlight", "CodeSnapHighlightSave" },
    keys = {
        { "<leader>cc", ":CodeSnap<cr>", mode = "x", desc = "Save selected code snapshot into clipboard" },
        {
            "<leader>cs",
            function()
                local name = os.date("codesnap-%Y%m%d-%H%M%S-") .. (vim.uv.hrtime() % 1000000) .. ".png"
                local path = vim.fs.joinpath(vim.fn.expand("~/Pictures"), name)
                return ":CodeSnapSave " .. vim.fn.fnameescape(path) .. "<CR>"
            end,
            mode = "x",
            expr = true,
            desc = "Save selected code snapshot in ~/Pictures",
        },
    },
    opts = {
        show_line_number = true,
        snapshot_config = {
            code_config = { breadcrumbs = { enable = true } },
            watermark = { content = "Kozie's Excellent Code Examples" },
        },
    },
}
