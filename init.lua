-- albertize's init.lua
-- Copyright(C) 2026 Alberto Vito

local opt = vim.opt
local api = vim.api
local highlight = api.nvim_set_hl

-- === Editor ===

opt.mouse = "a"
opt.clipboard = "unnamedplus"

opt.softtabstop = 4
opt.shiftwidth = 4
opt.expandtab = true

opt.ignorecase = true
opt.smartcase = true

opt.background = "dark"
opt.termguicolors = true
opt.showcmd = false
opt.showmode = false

-- === File types and cursor position ===

-- Override Neovim's built-in matches for both .bashrc and .bash_* files.
vim.filetype.add({
    filename = { [".bashrc"] = "bash" },
    pattern = { ["%.bash.*"] = { "bash", { priority = 1 } } },
})

local function restore_cursor()
    local filetype = vim.bo.filetype
    if vim.bo.buftype ~= "" or filetype == "gitcommit" or filetype == "gitrebase" then
        return
    end

    local mark = api.nvim_buf_get_mark(0, '"')
    if mark[1] > 0 and mark[1] <= api.nvim_buf_line_count(0) then
        api.nvim_win_set_cursor(0, mark)
    end
end

api.nvim_create_autocmd("BufReadPost", {
    group = api.nvim_create_augroup("RestoreCursor", { clear = true }),
    callback = restore_cursor,
})

-- === Syntax highlighting ===

local pink = "#d99aab"
local green = "#a6d8a8"

-- Set only the foreground so Normal keeps the terminal background.
local function foreground(color, groups)
    for _, group in ipairs(groups) do
        highlight(0, group, { fg = color })
    end
end

foreground("#e0e2ea", {
    "Normal", "Identifier", "Delimiter", "@module", "@property",
    "@variable", "@variable.builtin", "@variable.member", "@variable.parameter",
    "@constructor.lua", "@punctuation.bracket", "@punctuation.delimiter",
})
foreground("#9699a6", { "Comment" })
foreground(green,     { "String" })
foreground("#89b4da", { "Function", "@function.builtin" })
foreground(pink,      { "Keyword", "Statement", "Conditional", "Repeat", "@keyword", "Boolean" })
foreground("#ebcb8b", { "Number", "Float" })
foreground("#c4a7e7", { "Operator", "@operator", "@keyword.operator" })

-- === Status line colors and modes ===

local bar = "#303036"
local block = "#414149"
local text = "#e0e0e6"

highlight(0, "StatusLine",   { fg = text, bg = bar })
highlight(0, "StatusLineNC", { fg = "#d8dee9", bg = block })
highlight(0, "StatusBlock",  { fg = text, bg = block })

-- Group character, line and block selections under the same label.
local modes = {
    NORMAL   = { color = pink,      codes = { "n" } },
    INSERT   = { color = green,     codes = { "i" } },
    REPLACE  = { color = "#f38ba8", codes = { "R" } },
    COMMAND  = { color = "#f9d79c", codes = { "c" } },
    TERMINAL = { color = "#89dceb", codes = { "t" } },
    VISUAL   = { color = "#cba6f7", codes = { "v", "V", "\22" } },
    SELECT   = { color = "#cba6f7", codes = { "s", "S", "\19" } },
}

local mode_names = {}
for name, mode in pairs(modes) do
    highlight(0, "Mode" .. name, { fg = "#1e1e22", bg = mode.color, bold = true })
    for _, code in ipairs(mode.codes) do
        mode_names[code] = name
    end
end

-- === Status line layout ===

-- %< truncates long names and %= separates the left and right sides.
local filename = " %<%t%( %m%r%) %="
local position = " %3{max([1, line('.')])}:%-3v "

local function progress()
    local line = vim.fn.line(".")
    if line <= 1 then
        return "Top"
    elseif line == vim.fn.line("$") then
        return "Bot"
    end
    return "%2p%%"
end

function _G.StatusLine()
    if vim.g.statusline_winid ~= api.nvim_get_current_win() then
        return filename .. position
    end

    local width = api.nvim_win_get_width(0)
    local mode = mode_names[vim.fn.mode()] or "NORMAL"
    local accent = "%#Mode" .. mode .. "#"
    local label = accent .. " " .. mode .. " "

    local branch = ""
    if width >= 60 and (vim.b.git_branch or "") ~= "" then
        branch = "%#StatusBlock# %.18{b:git_branch} "
    end

    local details = ""
    if width >= 80 then
        details = " %{empty(&fenc) ? &enc : &fenc}  %{&ff}%(  %{&filetype}%) "
    elseif width >= 55 then
        details = "%( %{&filetype} %)"
    end

    local percent = ""
    if width >= 40 then
        percent = "%#StatusBlock# " .. progress() .. " "
    end

    return label .. branch .. "%*" .. filename .. details .. percent .. accent .. position
end

opt.statusline = "%!v:lua.StatusLine()"

-- === Status line updates ===

-- Cache the branch per buffer so redraws never run Git.
local function update_branch(event)
    local buf = event.buf
    local file = api.nvim_buf_get_name(buf)
    if file == "" or vim.bo[buf].buftype ~= "" then
        return
    end

    local cmd = { "git", "-C", vim.fs.dirname(file), "branch", "--show-current" }
    vim.system(cmd, { text = true }, vim.schedule_wrap(function(result)
        -- The buffer may have been closed or renamed while Git was running.
        if not api.nvim_buf_is_valid(buf) or api.nvim_buf_get_name(buf) ~= file then
            return
        end

        vim.b[buf].git_branch = result.code == 0 and vim.trim(result.stdout) or nil
        vim.cmd.redrawstatus()
    end))
end

local status = api.nvim_create_augroup("StatusLine", { clear = true })
api.nvim_create_autocmd("ModeChanged", { group = status, command = "redrawstatus" })

if vim.fn.executable("git") == 1 then
    api.nvim_create_autocmd({ "BufEnter", "BufFilePost", "FocusGained", "ShellCmdPost" }, {
        group = status,
        callback = update_branch,
    })
end
