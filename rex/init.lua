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
