vim.api.nvim_create_user_command("LspInfo", "checkhealth vim.lsp", {
    desc = "Show LSP Info",
})

vim.api.nvim_create_user_command("LspLog", function(_)
    vim.cmd "lsp log"
end, {
    desc = "Show LSP log",
})

vim.api.nvim_create_user_command("LspRestart", "lsp restart", {
    desc = "Restart LSP",
})

vim.api.nvim_create_user_command("Term", "call nvim_open_term(0, #{})", { desc = "Terminal escape sequence" })

vim.api.nvim_create_user_command("R", function()
    vim.cmd.colorscheme(vim.g.colors_name or "prk")
    vim.cmd.redraw { bang = true }
end, {
    desc = "Reload the current colorscheme",
})
