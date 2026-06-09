-- Glass-blur effect with gradient borders and workspace animations.

hl.config({
  decoration = {
    rounding = 8,
    blur = {
      enabled = true,
      size = 2,
      passes = 2,
      new_optimizations = true,
      noise = 0.2,
      contrast = 0.8,
      brightness = 0.5,
      special = true,
    },
  },
  general = {

    col = {
      active_border = {
        colors = { "rgba(89b4faee)", "rgba(cba6f7ee)" },
        angle = 45
      },
    },
  },
})

-- Workspace slide animations.
hl.animation({
  leaf = "workspaces",
  enabled = true,
  speed = 3,
  bezier = "easeOutQuint",
  style = "slidefade",
})

-- No gaps/borders when only one window on workspace (replaces old smart_gaps).
hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0, no_border = true })
hl.workspace_rule({ workspace = "f[1]", gaps_out = 0, gaps_in = 0, no_border = true })
hl.window_rule({ match = { workspace = "w[tv1]" }, rounding = 0 })
hl.window_rule({ match = { workspace = "f[1]" }, rounding = 0 })

-- Force Steam to tile (not float).
o.window("steam", { float = false })
