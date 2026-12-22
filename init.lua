-- albertize's init.lua
-- Copyright(C) 2026 Alberto Vito

local opt = vim.opt

-- Use true color and keep the terminal background.
opt.background = "dark"
opt.termguicolors = true
vim.cmd("highlight Normal guibg=NONE ctermbg=NONE")

-- Editing and indentation
opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.softtabstop = 4
opt.shiftwidth = 4
opt.expandtab = true

-- Search
opt.ignorecase = true
opt.smartcase = true

-- Override both the built-in .bashrc match and the .bash_* patterns.
vim.filetype.add({
    filename = { [".bashrc"] = "bash" },
    pattern = { ["%.bash.*"] = { "bash", { priority = 1 } } },
})

-- Show the mode only in the status line and hide partial commands.
opt.showcmd = false
opt.showmode = false
opt.statusline = "%!v:lua.StatusLine()"

local modes = {
    n = "NORMAL", i = "INSERT", R = "REPLACE", c = "COMMAND", t = "TERMINAL",
    v = "VISUAL", V = "VISUAL", ["\22"] = "VISUAL",
    s = "SELECT", S = "SELECT", ["\19"] = "SELECT",
}

-- Nord palette for the status line blocks.
local dark, slate, light = "#3b4252", "#4c566a", "#eceff4"
local colors = {
    NORMAL = "#88c0d0", INSERT = light, REPLACE = "#bf616a", COMMAND = "#ebcb8b",
    TERMINAL = "#8fbcbb", VISUAL = "#b48ead", SELECT = "#b48ead",
}
local hl = vim.api.nvim_set_hl
hl(0, "StatusLine", { fg = light, bg = slate })
hl(0, "StatusLineNC", { fg = "#d8dee9", bg = dark })
hl(0, "StatusBlock", { fg = light, bg = dark })
for mode, color in pairs(colors) do
    hl(0, "Mode" .. mode, { fg = dark, bg = color, bold = true })
end

function _G.StatusLine()
    local file = " %<%t%( %m%r%) %="
    local position = " %3{max([1, line('.')])}:%-3v "
    if vim.g.statusline_winid ~= vim.api.nvim_get_current_win() then
        return file .. position
    end

    local width = vim.api.nvim_win_get_width(0)
    local mode = modes[vim.fn.mode()] or "NORMAL"
    local accent = "%#Mode" .. mode .. "#"
    local left = accent .. " " .. mode .. " "
    if width < 40 then
        return left .. "%*" .. file .. accent .. position
    end

    if width >= 60 and (vim.b.git_branch or "") ~= "" then
        left = left .. "%#StatusBlock# %.18{b:git_branch} "
    end

    local details = width >= 55 and "%( %{&filetype} %)" or ""
    if width >= 80 then
        details = " %{empty(&fenc) ? &enc : &fenc}  %{&ff}%(  %{&filetype}%) "
    end
    local line = vim.fn.line(".")
    local progress = line <= 1 and "Top" or line == vim.fn.line("$") and "Bot" or "%2p%%"
    return left .. "%*" .. file .. details .. "%#StatusBlock# "
        .. progress .. " " .. accent .. position
end

-- Query Git outside the redraw loop.
local status = vim.api.nvim_create_augroup("StatusLine", { clear = true })
vim.api.nvim_create_autocmd("ModeChanged", { group = status, command = "redrawstatus" })
if vim.fn.executable("git") == 1 then
    vim.api.nvim_create_autocmd({ "BufEnter", "BufFilePost", "FocusGained", "ShellCmdPost" }, {
        group = status,
        callback = function(event)
            local buf = event.buf
            local file = vim.api.nvim_buf_get_name(buf)
            if file == "" or vim.bo[buf].buftype ~= "" then
                return
            end
            local cmd = { "git", "-C", vim.fs.dirname(file), "branch", "--show-current" }
            vim.system(cmd, { text = true }, vim.schedule_wrap(function(result)
                if vim.api.nvim_buf_is_valid(buf) and vim.api.nvim_buf_get_name(buf) == file then
                    vim.b[buf].git_branch = result.code == 0 and vim.trim(result.stdout) or nil
                    vim.cmd.redrawstatus()
                end
            end))
        end,
    })
end

-- Restore the cursor when reopening a file.
vim.api.nvim_create_autocmd("BufReadPost", {
    group = vim.api.nvim_create_augroup("RestoreCursor", { clear = true }),
    callback = function()
        if vim.bo.buftype ~= "" or vim.bo.filetype == "gitcommit" or vim.bo.filetype == "gitrebase" then
            return
        end
        local mark = vim.api.nvim_buf_get_mark(0, '"')
        if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(0) then
            vim.api.nvim_win_set_cursor(0, mark)
        end
    end,
})
