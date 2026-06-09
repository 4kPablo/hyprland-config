local omarchy_gdk_scale = 1
hl.env("GDK_SCALE", tostring(omarchy_gdk_scale))

-- MONITOR DE ABAJO
hl.monitor({
  output = "HDMI-A-1",
  mode = "1920x1080@74.97",
  position = "0x1080",
  scale = 1
})

-- MONITOR DE ARRIBA
hl.monitor({
  output = "DP-2",
  mode = "1920x1080@60",
  position = "0x0",
  scale = 1
})

hl.config({
  workspaces = {
    { workspace = "1", monitor = "HDMI-A-1", default = true },
    { workspace = "2", monitor = "HDMI-A-1" },
    { workspace = "3", monitor = "DP-2" },
  }
})
