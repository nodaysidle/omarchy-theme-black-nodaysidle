-- omarchy-theme-black-nodaysidle — Hyprland Configuration (Lua)
-- Strictly inspired by BlackArch Linux & Haute Cyberwarfare Minimalism.
-- Razor-sharp geometry (rounding = 0), aggressive crimson-to-blood-red active borders,
-- and solid pitch dark charcoal inactive window framing.

local active_border_color = {
  colors = {
    "rgb(cc0000)", -- Aggressive Crimson Red
    "rgb(800000)", -- Dark Blood Red
  },
  angle = 45,
}

local inactive_border_color = "rgb(121212)" -- Solid dark charcoal

hl.config({
  general = {
    col = {
      active_border = active_border_color,
      inactive_border = inactive_border_color,
    },
    gaps_in = 4,
    gaps_out = { top = 4, right = 8, bottom = 8, left = 8 },
    border_size = 2,
  },

  group = {
    col = {
      border_active = active_border_color,
      border_inactive = inactive_border_color,
      border_locked_active = active_border_color,
      border_locked_inactive = inactive_border_color,
    },

    groupbar = {
      col = {
        active = "rgba(204, 0, 0, 0.35)",
        inactive = "rgba(18, 18, 18, 0.90)",
      },
      text_color = "rgb(e0e0e0)",
      text_color_inactive = "rgba(160, 160, 160, 0.60)",
      blur = false,
      gradient_rounding = 0,
    },
  },

  decoration = {
    rounding = 0,
    rounding_power = 1.0,

    active_opacity = 1.0,
    inactive_opacity = 0.85, -- Clear separation between active focal target and background

    dim_inactive = true,
    dim_strength = 0.20,
    dim_special = 0.35,

    blur = {
      enabled = false,
    },

    shadow = {
      enabled = true,
      range = 14,
      render_power = 2,
      color = "rgba(0, 0, 0, 0.95)",
    },
  },
})

-- Aggressive Digital Snapping Curve
hl.curve("digitalSnap", { type = "bezier", points = { { 0.05, 0.95 }, { 0.20, 1.00 } } })

hl.animation({ leaf = "borderangle", enabled = false })
hl.animation({
  leaf = "windows",
  enabled = true,
  speed = 2.5,
  bezier = "digitalSnap",
})

hl.animation({ leaf = "layersIn", enabled = true, speed = 2.0, bezier = "digitalSnap", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.6, bezier = "digitalSnap", style = "fade" })

-- Opacity rules for Workspace tools (Terminal, Ghostty, Herdr, Chromium/Helium)
o.window({ tag = "terminal" }, { tag = "-default-opacity", opacity = "1.0 0.85" })
o.window({ tag = "default-opacity" }, { opacity = "1.0 0.85" })
o.window({ class = "com.mitchellh.ghostty" }, { opacity = "1.0 0.85" })
o.window({ title = "^Herdr.*" }, { opacity = "1.0 0.85" })
o.window({ tag = "chromium-based-browser" }, { opacity = "1.0 0.90" })

-- Layer rules for Omarchy Quickshell UI
hl.layer_rule({ match = { namespace = "^(omarchy-bar|omarchy-notifications|omarchy-osd|omarchy-reminders)$" }, blur = false })
