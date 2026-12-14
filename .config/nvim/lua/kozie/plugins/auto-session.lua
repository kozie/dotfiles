return {
  "rmagatti/auto-session",
  opts = {
    suppressed_dirs = { "~/", "~/Site/", "~/Downloads", "~/Documents", "~/Desktop/" },
    session_lens = { load_on_setup = false },
  },
  config = function(_, opts)
    require("auto-session").setup(opts)
    vim.keymap.set("n", "<leader>wr", "<cmd>AutoSession restore<CR>", { desc = "Restore session for cwd" })
    vim.keymap.set("n", "<leader>ws", "<cmd>AutoSession save<CR>", { desc = "Save session for cwd" })
  end,
}
