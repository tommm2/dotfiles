rex.bind("ctrl+s>ctrl+s", "pane.send_key", { key = "ctrl+s" })
rex.bind("ctrl+s>shift+s", "client.settings")
rex.bind("ctrl+s>s", "pane.split", { direction = "down" })
rex.bind("ctrl+s>v", "pane.split", { direction = "right" })
rex.bind("ctrl+s>n", "session.new")
rex.bind("ctrl+s>shift+n", "client.tab.next")
rex.bind("ctrl+s>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+s>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+s>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+s>l", "pane.focus", { direction = "right" })

rex.bind("cmd+r", "client.config.reload")
rex.bind("shift+cmd+t", "client.tab.new")

local VIM = { vi = true, vim = true, nvim = true, view = true, vimdiff = true }

local function vim_in_foreground(block_id)
  local p = rex.block.call("com.superlogical.terminal", "process", { block_id = block_id })
  return p and p.foreground and VIM[p.foreground.name]
end

for key, dir in pairs({ h = "left", j = "down", k = "up", l = "right" }) do
  rex.bind("ctrl+" .. key, function(ctx)
    if vim_in_foreground(ctx.block_id) then return false end
    rex.session.focus_direction({ direction = dir })
    return true
  end)
end
