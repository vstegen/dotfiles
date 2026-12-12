local utils = require "vstegen.utils"

local map = vim.keymap.set

map({ "n", "v" }, "<Leader>", "<Nop>", { silent = true })

-- Fast escape
map("i", "jk", "<ESC>")

map("n", "<leader>qq", "<cmd>q!<cr>", { desc = "Quit without saving" })
map("n", "<leader>qQ", "<cmd>qa!<cr>", { desc = "Quit all without saving" })
map("n", "<leader>qs", function()
    -- One session per working directory, in the folder rex/init.lua trusts.
    local dir = vim.fn.stdpath "state" .. "/sessions"
    vim.fn.mkdir(dir, "p")
    local file = dir .. "/" .. vim.fn.getcwd():gsub("/", "%%") .. ".vim"
    vim.cmd("mksession! " .. vim.fn.fnameescape(file))
    vim.notify("Session saved: " .. vim.fn.fnamemodify(file, ":~"))
end, { desc = "Save session" })

-- Highlights
map("n", "<esc>", "<cmd>noh<cr><esc>", { desc = "Clear hlsearch" })

local function inspect_highlight_colors()
    local inspected = vim.inspect_pos()
    local groups = {}

    local function add(group)
        if type(group) == "table" then
            for _, name in ipairs(group) do
                add(name)
            end
        elseif group then
            groups[group] = true
        end
    end

    for _, item in ipairs(inspected.treesitter) do
        add(item.hl_group)
    end
    for _, item in ipairs(inspected.syntax) do
        add(item.hl_group)
    end
    for _, item in ipairs(inspected.semantic_tokens) do
        add(item.opts.hl_group)
    end
    for _, item in ipairs(inspected.extmarks) do
        add(item.opts.hl_group)
    end

    local lines = {}
    for group in pairs(groups) do
        local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
        lines[#lines + 1] = string.format(
            "%s: fg=%s bg=%s sp=%s",
            group,
            hl.fg and string.format("#%06X", hl.fg) or "NONE",
            hl.bg and string.format("#%06X", hl.bg) or "NONE",
            hl.sp and string.format("#%06X", hl.sp) or "NONE"
        )
    end

    table.sort(lines)
    vim.notify(#lines > 0 and table.concat(lines, "\n") or "No highlights under cursor", vim.log.levels.INFO, {
        title = "Highlight colors",
    })
end

map("n", "<leader>hi", inspect_highlight_colors, { desc = "Inspect highlight hex colors" })

map("n", "<leader>hI", "<cmd>Inspect<CR>", { desc = "Inspect" })

-- Move lines
map("i", "<A-j>", "<Esc><cmd>m .+1<CR>==gi", { desc = "Move line down" })
map("i", "<A-k>", "<Esc><cmd>m .-2<CR>==gi", { desc = "Move line up" })

map("n", "<A-j>", "<cmd>m .+1<CR>==", { desc = "Move line down" })
map("n", "<A-k>", "<cmd>m .-2<CR>==", { desc = "Move line up" })

map("v", "J", ":move '>+1<CR>gv=gv", { desc = "Move line down" })
map("v", "K", ":move '<-2<CR>gv=gv", { desc = "Move line up" })

map("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move line down" })
map("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Move line up" })

map("x", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move line down" })
map("x", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Move line up" })

-- Create additional breakpoint so that undo stops there
map("i", ",", ",<C-G>u")
map("i", ".", ".<C-G>u")
map("i", "!", "!<C-G>u")
map("i", "?", "?<C-G>u")

-- Paste literally, not as if you typed it. This fixes indentation issues when pasting.
map("i", '<C-r>"', '<C-r><C-o>"')

-- Window management
map("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })

map("n", "<left>", "<C-w>h", { desc = "Go to left window" })
map("n", "<down>", "<C-w>j", { desc = "Go to lower window" })
map("n", "<up>", "<C-w>k", { desc = "Go to upper window" })
map("n", "<right>", "<C-w>l", { desc = "Go to right window" })

map("t", "<esc><esc>", "<c-\\><c-n>", { desc = "Exit Terminal Mode" })
map("t", "<C-h>", "<C-\\><C-N><C-w>h", { desc = "Go to left window" })
map("t", "<C-j>", "<C-\\><C-N><C-w>j", { desc = "Go to lower window" })
map("t", "<C-k>", "<C-\\><C-N><C-w>k", { desc = "Go to upper window" })
map("t", "<C-l>", "<C-\\><C-N><C-w>l", { desc = "Go to right window" })
map("t", "<C-/>", "<cmd>close<cr>", { desc = "Hide Terminal" })

map("n", "<A-Up>", "<cmd>resize +2<CR>", { desc = "Increase window height" })
map("n", "<A-Down>", "<cmd>resize -2<CR>", { desc = "Decrease window height" })
map("n", "<A-Left>", "<cmd>vertical resize -2<CR>", { desc = "Decrease window width" })
map("n", "<A-Right>", "<cmd>vertical resize +2<CR>", { desc = "Increase window width" })

-- Keep cursor at current position when appending line
map("n", "J", "mzJ`z", { desc = "Append lower line" })

-- Keep cursor in the middle of the screen
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")

-- Keep cursor vertically centered during search
map("n", "*", "*zz")
map("n", "#", "#zz")
map("n", "g*", "g*zz")

-- Move cursor normally on wrapped lines
map({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
map({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })

-- Better indenting
map("v", "<", "<gv")
map("v", ">", ">gv")

-- Utils

---- save file
map({ "n", "v" }, "<leader>w", "<cmd>w!<cr><esc>", { desc = "Save file" })

---- improve n & N behavior
---- https://github.com/mhinz/vim-galore#saner-behavior-of-n-and-n
---- 'n' always searches forward, 'N' always backwards, cursor stays centered
map("n", "n", "'Nn'[v:searchforward].'zzzv'", { expr = true, desc = "Next search result" })
map("x", "n", "'Nn'[v:searchforward]", { expr = true, desc = "Next search result" })
map("o", "n", "'Nn'[v:searchforward]", { expr = true, desc = "Next search result" })
map("n", "N", "'nN'[v:searchforward].'zzzv'", { expr = true, desc = "Prev search result" })
map("x", "N", "'nN'[v:searchforward]", { expr = true, desc = "Prev search result" })
map("o", "N", "'nN'[v:searchforward]", { expr = true, desc = "Prev search result" })

---- append ';' to line
map("n", "<leader>;", "A;<C-\\><C-N>", { desc = "Append ';' to line" })

---- navigation tab completion
map("c", "<C-j>", 'pumvisible() ? "\\<down>" : "\\<C-j>"', { expr = true })
map("c", "<C-k>", 'pumvisible() ? "\\<up>" : "\\<C-k>"', { expr = true })

---- use void register
map("x", "<leader>p", '"_dP', { desc = "Paste into void register" })

---- toggle between last 2 buffers
map("n", "<bs>", "<c-^>'\"zz", { desc = "Switch to Other Buffer" })
map("n", "<leader>bb", "<cmd>e #<cr>", { desc = "Switch to Other Buffer" })
map("n", "<leader>`", "<cmd>e #<cr>", { desc = "Switch to Other Buffer" })

---- clear search, diff update, redraw
map(
    "n",
    "<leader>ur",
    "<Cmd>nohlsearch<Bar>diffupdate<Bar>normal! <C-L><CR>",
    { desc = "Redraw / clear hlsearch / diff update" }
)
map("n", "<leader>uR", "<cmd>noh<cr><cmd>redraw<cr><c-l>", { desc = "Redraw and clear hlsearch" })

---- toggle
map("n", "<leader>us", function()
    utils.toggle_local_option "spell"
end, { desc = "Toggle spell" })
map("n", "<leader>uw", function()
    utils.toggle_local_option "wrap"
end, { desc = "Toggle word wrap" })
map("n", "<leader>ul", function()
    utils.toggle_local_option "lazyredraw"
end, { desc = "Toggle lazy redraw" })
local conceallevel = vim.o.conceallevel > 0 and vim.o.conceallevel or 3
map("n", "<leader>uc", function()
    utils.toggle_local_option("conceallevel", { 0, conceallevel })
end, { desc = "Toggle conceal" })
map("n", "<leader>uh", function()
    if vim.lsp.inlay_hint.is_enabled { bufnr = 0 } then
        vim.lsp.inlay_hint.enable(false, { bufnr = 0 })
    else
        vim.lsp.inlay_hint.enable(true, { bufnr = 0 })
    end
end, { desc = "Toggle inlay hints" })
map("n", "<leader>uf", utils.toggle_format, { desc = "Toggle format on save" })

---- utils
map({ "n", "v" }, "<leader>uy", '"+y', { desc = "Yank into os register" })
map("n", "<leader>uY", '"+Y', { desc = "Yank line os register" })
map({ "n", "v" }, "<leader>ud", '"_d', { desc = "Delete into void register" })

---- window
map("n", "<leader>Ww", "<C-W>p", { desc = "Other window", remap = true })
map("n", "<leader>Wd", "<C-W>c", { desc = "Delete window", remap = true })
map("n", "<leader>Wv", "<C-W>s", { desc = "Split window below", remap = true })
map("n", "<leader>Ws", "<C-W>v", { desc = "Split window right", remap = true })

---- tabs
map("n", "<leader><tab>l", "<cmd>tablast<cr>", { desc = "Last Tab" })
map("n", "<leader><tab>f", "<cmd>tabfirst<cr>", { desc = "First Tab" })
map("n", "<leader><tab><tab>", "<cmd>tabnew<cr>", { desc = "New Tab" })
map("n", "<leader><tab>]", "<cmd>tabnext<cr>", { desc = "Next Tab" })
map("n", "<leader><tab>d", "<cmd>tabclose<cr>", { desc = "Close Tab" })
map("n", "<leader><tab>[", "<cmd>tabprevious<cr>", { desc = "Previous Tab" })

---- extend * usage
map({ "n", "x" }, "gW", "*N", { desc = "Search word under cursor" })
map("n", "c*", "*``cgn", { desc = "Replace word under cursor (forward)" })
map("n", "c#", "#``cgN", { desc = "Replace word under cursor (backward)" })
map("n", "d*", "*``dgn", { desc = "Delete word under cursor (forward)" })
map("n", "d#", "#``dgN", { desc = "Delete word under cursor (backward)" })

---- files
map("n", "<leader>fn", "<cmd>enew<cr>", { desc = "New File" })

---- diagnostics
map("n", "<leader>xl", "<cmd>lopen<cr>", { desc = "Location List" })
map("n", "<leader>xq", "<cmd>copen<cr>", { desc = "Quickfix List" })

---- built-in undotree
map("n", "<leader>uu", function()
    vim.cmd "packadd nvim.undotree"
    require("undotree").open()
end, { desc = "Undotree" })

---- built-in difftool
map("n", "<leader>gD", function()
    vim.cmd "packadd nvim.difftool"
    vim.cmd "DiffTool"
end, { desc = "DiffTool" })
