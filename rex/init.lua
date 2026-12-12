-- Rex (Superlogical) config: ~/.config/rex/init.lua
--
-- Apply changes:  rex config check && rex config reload
-- (Rex does not watch this file; the fish abbr `rexr` runs both.)
--
-- Design notes
-- * Bindings mirror ghostty/config so muscle memory carries over:
--   alt+h/l = pane left/right, alt+n/p = next/previous pane.
-- * alt+j/k are deliberately left free: nvim uses them to move lines.
-- * ctrl+h/j/k/l are left free: nvim uses them for window navigation.
-- * On the Corne, alt is the X / . home-row mod, so alt+h/l/n/p is
--   always a cross-hand chord (left-hand alt on X, right-hand letter).
-- * Rex sessions persist on disconnect, which covers what tmux was used
--   for (long-running agents like pi/codex/claude); no tmux layer needed.
--
-- VERIFY: only `rex.bind(key, action, args)`, `rex.unbind(key)` and the
-- `pane.split` action are confirmed from Rex's docs. Every other action
-- name below is a best guess. Run `rex config check`, and fix any
-- name it rejects using https://www.superlogical.com/rex/docs.

-- Splits (Ghostty's defaults)
rex.bind("cmd+d", "pane.split", { direction = "right" })
rex.bind("cmd+shift+d", "pane.split", { direction = "down" })

-- Pane navigation (same as ghostty/config)
rex.bind("alt+h", "pane.focus", { direction = "left" }) -- VERIFY
rex.bind("alt+l", "pane.focus", { direction = "right" }) -- VERIFY
rex.bind("alt+n", "pane.focus", { direction = "next" }) -- VERIFY
rex.bind("alt+p", "pane.focus", { direction = "previous" }) -- VERIFY

-- Tabs: alt+shift+h/l, same as M-H / M-L in tmux
rex.bind("alt+shift+h", "tab.previous") -- VERIFY
rex.bind("alt+shift+l", "tab.next") -- VERIFY

-- Theme and font: one source says these live in Rex's app settings,
-- not in init.lua. Match the rest of the dotfiles:
--   theme: Catppuccin Mocha
--   font:  Berkeley Mono, Medium, 18
