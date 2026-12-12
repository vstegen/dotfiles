-- Rex (Superlogical) config: ~/.config/rex/init.lua
-- Docs: https://www.superlogical.com/rex/docs/customize/config
--
-- Apply changes:   rexr   (fish abbr for `rex config check && rex config reload`)
-- Rex does not watch this file. A misspelled action name is not caught by
-- `rex config check`; run `rex keymap` and look for client warnings.
--
-- Rex's defaults already match Ghostty for splits, tabs and zoom, so they are
-- kept rather than rebound:
--   cmd+d / shift+cmd+d   split right / down
--   cmd+t, cmd+1..9       new tab, go to tab
--   shift+cmd+[ / ]       previous / next tab
--   shift+cmd+enter       zoom pane
--   cmd+k                 switch session
--   shift+cmd+c           vi copy mode (v, y, /, n, ...)
--   shift+cmd+p           command palette
--
-- Free on purpose, because Neovim uses them:
--   alt+j / alt+k         move lines (nvim keymaps.lua)
--   ctrl+h/j/k/l          window navigation (nvim keymaps.lua)

------------------------------------------------------------------------------
-- Panes: same keys as ghostty/config.
-- On the Corne, alt is the X / . home-row mod, so these are cross-hand chords.
------------------------------------------------------------------------------
rex.bind("alt+h", "pane.focus.left")
rex.bind("alt+l", "pane.focus.right")
rex.bind("alt+n", "pane.focus_next")
rex.bind("alt+p", "pane.focus_previous")

------------------------------------------------------------------------------
-- Resize mode: shift+cmd+r, then h/j/k/l (shift for big steps), = to balance,
-- enter or escape to leave. Exclusive, so stray keys don't reach the shell.
------------------------------------------------------------------------------
rex.mode("resize", { exclusive = true })
rex.bind("shift+cmd+r", "client.mode.enter", { name = "resize" })

local dirs = { h = "left", j = "down", k = "up", l = "right" }
for key, direction in pairs(dirs) do
    rex.bind("resize/" .. key, "pane.resize", { direction = direction })
    rex.bind("resize/shift+" .. key, "pane.resize", { direction = direction, amount = 15 })
end
rex.bind("resize/=", "pane.balance")
rex.bind("resize/enter", "client.mode.exit")

------------------------------------------------------------------------------
-- Look: theme, font and keyboard settings live in the app, not in this file
-- (rex.set only covers resume rules today). Run this once from the command
-- palette ("Apply Dotfiles Look") to match ghostty/config.
------------------------------------------------------------------------------
rex.action {
    name = "apply_look",
    title = "Apply Dotfiles Look",
    description = "Catppuccin Mocha, Berkeley Mono Medium 18, block cursor, left option as alt",
    run = function()
        rex.client.queue("client.theme.change", { name = "Catppuccin Mocha" })
        rex.client.queue("client.setting.terminal.typography.font", { value = "Berkeley Mono" })
        rex.client.queue("client.setting.terminal.typography.style", { value = "Medium" })
        rex.client.queue("client.setting.terminal.typography.size", { value = 18 })
        rex.client.queue("client.setting.terminal.cursor.style", { value = "block" })
        -- Ghostty: macos-option-as-alt = left. Needed for nvim's alt+j/k.
        rex.client.queue("client.setting.terminal.keyboard.option", { value = "left_sends_alt" })
    end,
}

-- Session restore: the built-in rules already resume pi (pi --session) and
-- Claude Code, so nothing is set here. Codex (`sudo -u llm codex`, fish abbr
-- `c`) won't resume: Rex skips programs started under something other than a
-- shell.

-- Neovim reports `nvim -S <file>` when a session is saved (<leader>qs, see
-- nvim/lua/vstegen/autocmds.lua). -S runs the file as a script, so only trust
-- session files in Neovim's session folder.
rex.set("resume.trust.nvim", {
    command = { "nvim", "-S", rex.match.under("~/.local/state/nvim/sessions") },
})
