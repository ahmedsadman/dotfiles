-- Seamless argus <-> tmux navigation with C-h/j/k/l (pairs with the
-- is_vim pass-through in ~/.tmux.conf). Moves between argus panes; at an
-- edge, hands off to the neighbouring tmux pane.
local pane = os.getenv("TMUX") and os.getenv("TMUX_PANE")

local function nav(action, dir)
  return function()
    local r = argus.invoke(action)
    if not r then
      return false
    end
    if pane and not r.ok then
      argus.exec({ "tmux", "select-pane", "-t", pane, "-" .. dir })
    end
    return true
  end
end

argus.bind("ctrl+h", nav("client.pane.focus.left", "L"))
argus.bind("ctrl+j", nav("client.pane.focus.down", "D"))
argus.bind("ctrl+k", nav("client.pane.focus.up", "U"))
argus.bind("ctrl+l", nav("client.pane.focus.right", "R"))
