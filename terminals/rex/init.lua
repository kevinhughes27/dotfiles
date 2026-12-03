-- Rex configuration, linked to ~/.config/rex/init.lua by setup.sh.
-- Keys are kept in step with tmux.conf and terminals/ghostty/config.

-- prefix ctrl+a, as in tmux. Pressed twice it reaches the program.
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })
rex.bind("ctrl+a>c", "client.tab.new")
rex.bind("ctrl+a>z", "pane.zoom")
rex.bind("ctrl+a>-", "pane.split", { direction = "down" })
rex.bind("ctrl+a>shift+-", "pane.split", { direction = "down" })
rex.bind("ctrl+a>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+a>\\", "pane.split", { direction = "right" })

rex.bind("ctrl+v", "pane.paste")
rex.bind("alt+t", "client.tab.new")
rex.bind("f11", "client.window.fullscreen.toggle")

rex.bind("ctrl+=", "client.font.increase")
rex.bind("ctrl+-", "client.font.decrease")
rex.bind("ctrl+0", "client.font.reset")

-- Navigation shared with nvim's smart-splits (nvim/lua/plugins/splits.lua):
-- ctrl+arrows move focus between panes and alt+arrows resize them. When nvim
-- or tmux is the pane's foreground program the key goes to it instead; nvim
-- hands the move back to Rex at its own edge through smart-splits-backend-rex.
local terminal = "com.superlogical.terminal"
local directions = { "left", "right", "up", "down" }

local function basename(s)
  return (s or ""):match("^%S*"):match("[^/]*$")
end

local function foreground_takes_arrows(ctx)
  local proc = rex.block.call(terminal, "process", { block_id = ctx.block_id })
  local fg = proc and proc.foreground
  if not fg then
    return false
  end
  -- name is not always the executable's name, so check argv0 too
  for _, s in ipairs({ basename(fg.name), basename(fg.argv0) }) do
    if s:match("^n?vim") or s:match("^tmux") then
      return true
    end
  end
  return false
end

-- returning false lets the key fall through to the terminal
for _, direction in ipairs(directions) do
  rex.bind("ctrl+" .. direction, function(ctx)
    if foreground_takes_arrows(ctx) then
      return false
    end
    rex.session.focus_direction({ direction = direction })
    return true
  end)
end

-- pane.resize is a client action, which a key function cannot queue, so
-- resizing is an action that forwards the key itself.
rex.action({
  name = "smart_splits_resize",
  title = "Resize Pane (or send to nvim)",
  args = { direction = "string", key = "string" },
  run = function(ctx, args)
    if foreground_takes_arrows(ctx) then
      rex.client.queue("pane.send_key", { key = args.key })
    else
      rex.client.queue("pane.resize", { direction = args.direction, amount = 5 })
    end
  end,
})

for _, direction in ipairs(directions) do
  rex.bind("alt+" .. direction, "smart_splits_resize", { direction = direction, key = "alt+" .. direction })
end
