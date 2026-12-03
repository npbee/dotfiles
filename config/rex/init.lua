-- Rex config, migrated from tmux, Herdr, Ghostty and kitty.

-- tmux (prefix ctrl+shift+-)
rex.bind("ctrl+shift+->ctrl+shift+-", "pane.send_key", { key = "ctrl+shift+-" })
rex.bind("ctrl+shift+->shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+shift+->-", "pane.split", { direction = "down" })
rex.bind("ctrl+shift+->r", "client.config.reload")

-- tmux `bind -r` resizes: prefix then key, or prefix ctrl+r for a repeat mode
rex.bind("ctrl+shift+->shift+h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("ctrl+shift+->shift+j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("ctrl+shift+->shift+k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("ctrl+shift+->shift+l", "pane.resize", { amount = 5, direction = "right" })

rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+shift+->ctrl+r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")
rex.bind("repeat/shift+h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("repeat/shift+j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("repeat/shift+k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("repeat/shift+l", "pane.resize", { amount = 5, direction = "right" })

-- Ghostty
rex.bind("shift+cmd+w", "pane.close")

-- kitty
rex.bind("shift+cmd+.", "client.tab.move", { direction = "forward" })
rex.bind("shift+cmd+,", "client.tab.move", { direction = "backward" })
