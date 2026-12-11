rex.bind("ctrl+b>ctrl+b", "pane.send_key", { key = "ctrl+b" })

-- tmux pane focus
rex.bind("ctrl+b>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+b>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+b>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+b>l", "pane.focus", { direction = "right" })

-- tmux repeatable resize mode
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+b>ctrl+r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")

rex.bind("ctrl+b>shift+h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("repeat/shift+h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("ctrl+b>shift+j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("repeat/shift+j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("ctrl+b>shift+k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("repeat/shift+k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("ctrl+b>shift+l", "pane.resize", { amount = 5, direction = "right" })
rex.bind("repeat/shift+l", "pane.resize", { amount = 5, direction = "right" })

-- tmux config reload
rex.bind("ctrl+b>r", "client.config.reload")

-- tmux default prefix bindings
rex.bind("ctrl+b>c", "client.tab.new")
rex.bind("ctrl+b>n", "client.tab.next")
rex.bind("ctrl+b>p", "client.tab.previous")
rex.bind("ctrl+b>shift+2", "pane.split", { direction = "down" })
rex.bind("ctrl+b>shift+5", "pane.split", { direction = "right" })
rex.bind("ctrl+b>x", "pane.close")
rex.bind("ctrl+b>z", "pane.zoom")
rex.bind("ctrl+b>shift+4", "session.rename")

for i = 1, 9 do
  rex.bind("ctrl+b>" .. i, "client.tab.goto", { index = i })
end

local function current_cwd(ctx)
  local params = {}
  if ctx and ctx.block_id then
    params.block_id = ctx.block_id
  end
  local p = rex.block.call("com.superlogical.terminal", "process", params)
  if p then
    if p.foreground and p.foreground.cwd then
      return p.foreground.cwd
    end
    if p.ancestors then
      for _, a in ipairs(p.ancestors) do
        if a.cwd then
          return a.cwd
        end
      end
    end
    if p.child and p.child.cwd then
      return p.child.cwd
    end
  end
  return nil
end

local function popup(ctx, label, command, bounds, extra_opts)
  local wrapped = {
    "sh", "-c",
    'PATH="$HOME/.local/share/mise/shims:$HOME/go/bin:$HOME/.local/bin:$PATH"; for d in "$HOME"/.local/share/mise/installs/go/*/bin; do [ -d "$d" ] && PATH="$d:$PATH"; done; exec "$@"',
    "--",
    unpack(command),
  }
  local options = {
    command = wrapped,
    exit = { on_completion = true },
  }
  if extra_opts then
    for k, v in pairs(extra_opts) do
      options[k] = v
    end
  end
  return assert(rex.session.new_layer({
    session_id = ctx.session_id,
    window_id = ctx.window_id,
    bounds = bounds or { 0.1, 0.1, 0.8, 0.8 },
    focus = true,
    layout = rex.layout.block({
      flavor = "com.superlogical.terminal.shell",
      label = label,
      options = options,
    }),
  }))
end

rex.action({
  name = "sesh_pick",
  title = "Sesh Picker",
  category = "Sessions",
  run = function(ctx)
    popup(ctx, "sesh", { "sesh", "picker", "-i", "--no-preview" }, { 0.1, 0.1, 0.8, 0.8 }, {
      env = { SESH_REX_CLIENT = ctx.client_id or "" },
    })
  end,
})

rex.action({
  name = "lazygit_popup",
  title = "Lazygit",
  category = "Git",
  run = function(ctx)
    popup(ctx, "lazygit", { "lazygit" }, { 0.05, 0.05, 0.9, 0.9 }, {
      cwd = current_cwd(ctx),
    })
  end,
})

rex.bind("ctrl+b>o", "sesh_pick")
rex.bind("ctrl+b>s", "client.host.switch")
rex.bind("ctrl+b>g", "lazygit_popup")
