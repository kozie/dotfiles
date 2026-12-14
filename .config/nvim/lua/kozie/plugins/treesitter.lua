local languages = {
    "bash", "blade", "css", "dockerfile", "gitignore", "html", "javascript", "json",
    "lua", "markdown", "markdown_inline", "php", "php_only", "python", "query", "vim",
    "vimdoc", "yaml",
}

local function start(buf)
    local lang = vim.treesitter.language.get_lang(vim.bo[buf].filetype)
    if not lang or not vim.treesitter.language.add(lang) then
        return
    end

    if vim.treesitter.query.get(lang, "highlights") then
        vim.treesitter.start(buf, lang)
    end
    if vim.treesitter.query.get(lang, "indents") then
        vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
end

return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    dependencies = {
        { "nvim-treesitter/nvim-treesitter-context", opts = {} },
    },
    config = function()
        local treesitter = require("nvim-treesitter")
        local group = vim.api.nvim_create_augroup("KozieTreesitter", { clear = true })
        vim.api.nvim_create_autocmd("FileType", {
            group = group,
            callback = function(event)
                start(event.buf)
            end,
        })

        local installed = treesitter.get_installed("parsers")
        local missing = vim.tbl_filter(function(lang)
            return not vim.list_contains(installed, lang)
        end, languages)
        if #missing > 0 then
            treesitter.install(missing):await(vim.schedule_wrap(function()
                for _, buf in ipairs(vim.api.nvim_list_bufs()) do
                    if vim.api.nvim_buf_is_loaded(buf) and not vim.treesitter.highlighter.active[buf] then
                        start(buf)
                    end
                end
            end))
        end
    end,
}
