local M = {}

local ft_emoji = {
    c = "🐤",
    clojure = "🍭",
    coffee = "☕",
    cpp = "🐔",
    css = "🎨",
    scss = "👛",
    eruby = "💍",
    gitcommit = "🔜",
    haml = "🔨",
    help = "😇",
    lua = "🌙",
    html = "🌿",
    php = "🐘",
    xml = "📄",
    java = "👴",
    javascript = "🐒",
    make = "🌱",
    markdown = "📖",
    perl = "🐪",
    python = "🐍",
    ruby = "💎",
    rust = "🦀",
    scala = "💈",
    sh = "🐚",
    slim = "💃",
    text = "📚",
    vim = "💩",
    ["vim-plug"] = "🔌",
    yaml = "😋",
    ["yaml.jinja"] = "😋",
    fish = "🐟",
}

local function filetype(ft)
    if ft == "" then
        return "❓"
    end
    return ft_emoji[ft] or "[" .. ft .. "]"
end

local function modified(options)
    if options.modified then
        return "😘 "
    elseif not options.modifiable then
        return "🚧 "
    end
    return ""
end

local function git_branch(cwd)
    local gitdir = vim.fn.FugitiveExtractGitDir(cwd)
    local head = vim.fn.FugitiveHead(-1, gitdir)
    if head == "" then
        return ""
    end
    local branch = head:match("^refs/heads/(.+)$") or "HEAD"
    return branch == "master" and "👑" or "🍡=" .. branch
end

local braille_chars = { "⠉", "⠒", "⠤", "⣀" }
local function braille(cur, max)
    local len = #braille_chars
    local pos = math.min(math.floor(len * math.max(0, cur - 1) / math.max(1, max - 1)), len - 1)
    return braille_chars[pos + 1]
end

local cherry = "🌸"

local function escape_statusline(text)
    return (text:gsub("%%", "%%%%"))
end

function M.statusline()
    local win = vim.g.statusline_winid or vim.api.nvim_get_current_win()
    local buf = vim.api.nvim_win_get_buf(win)
    local options = vim.bo[buf]
    local cwd = vim.fn.getcwd(win)
    local name = vim.api.nvim_buf_get_name(buf)
    local path = name ~= "" and vim.fn.pathshorten(vim.fs.relpath(cwd, name) or name) or ""
    local readonly = options.readonly and "🔒 " or ""
    local progress = braille(vim.api.nvim_win_get_cursor(win)[1], vim.api.nvim_buf_line_count(buf))

    return string.format(
        "%s %s> %s %s%s %s %%= %s %%l,%%c%%V%s %%P %s",
        cherry,
        escape_statusline(vim.fn.fnamemodify(cwd, ":t")),
        escape_statusline(path),
        modified(options),
        readonly,
        escape_statusline(filetype(options.filetype)),
        escape_statusline(git_branch(cwd)),
        progress,
        cherry
    )
end

vim.o.statusline = "%!v:lua.require'kozie.statusline'.statusline()"

return M
