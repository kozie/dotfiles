return {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
        "hrsh7th/cmp-nvim-lsp",
        "mason-org/mason.nvim",
        "mason-org/mason-lspconfig.nvim",
    },
    config = function()
        require("mason").setup()

        local capabilities = vim.tbl_deep_extend(
            "force",
            vim.lsp.protocol.make_client_capabilities(),
            require("cmp_nvim_lsp").default_capabilities()
        )

        -- Lua
        vim.lsp.config("lua_ls", {
            capabilities = capabilities,
            settings = {
                Lua = {
                    runtime = { version = "Lua 5.4" },
                    diagnostics = {
                        globals = { "bit", "vim", "it", "describe", "before_each", "after_each" },
                    },
                },
            },
        })

        -- Emmet
        vim.lsp.config("emmet_ls", {
            capabilities = capabilities,
            filetypes = { "html", "typescriptreact", "javascriptreact", "css",
                "sass", "scss", "less", "svelte" },
        })

        -- PHP
        local phpactor = {
            capabilities = capabilities,
            filetypes = { "php", "cucumber" },
        }
        local php_bin = "/opt/homebrew/opt/php@8.4/bin"
        if vim.fn.executable(php_bin .. "/php") == 1 then
            -- Prefer the team's default PHP runtime for Phpactor.
            phpactor.cmd_env = { PATH = php_bin .. ":" .. vim.env.PATH }
        end
        vim.lsp.config("phpactor", phpactor)

        -- Python
        vim.lsp.config("pyright", {
            capabilities = capabilities,
        })

        -- This is where you enable features that only work
        -- if there is a language server active in the file
        vim.api.nvim_create_autocmd('LspAttach', {
            desc = 'LSP actions',
            callback = function(event)
                local opts = {buffer = event.buf}

                vim.keymap.set('n', 'K', '<cmd>lua vim.lsp.buf.hover()<cr>', opts)
                vim.keymap.set('n', 'gd', '<cmd>lua vim.lsp.buf.definition()<cr>', opts)
                vim.keymap.set('n', 'gD', '<cmd>lua vim.lsp.buf.declaration()<cr>', opts)
                vim.keymap.set('n', 'gi', '<cmd>lua vim.lsp.buf.implementation()<cr>', opts)
                vim.keymap.set('n', 'go', '<cmd>lua vim.lsp.buf.type_definition()<cr>', opts)
                vim.keymap.set('n', 'gr', '<cmd>lua vim.lsp.buf.references()<cr>', opts)
                vim.keymap.set('n', 'gs', '<cmd>lua vim.lsp.buf.signature_help()<cr>', opts)
                vim.keymap.set('n', '<F2>', '<cmd>lua vim.lsp.buf.rename()<cr>', opts)
                vim.keymap.set({'n', 'x'}, '<F3>', '<cmd>lua vim.lsp.buf.format({async = true})<cr>', opts)
                vim.keymap.set('n', '<F4>', '<cmd>lua vim.lsp.buf.code_action()<cr>', opts)
            end,
        })

        vim.diagnostic.config({
            virtual_text = {
                prefix = "󰀧",
                spacing = 2,
            },
            underline = true,
            signs = true,
            update_in_insert = false,
        })

        require("mason-lspconfig").setup({
            ensure_installed = { "lua_ls", "emmet_ls", "phpactor", "pyright" },
        })
    end
}
