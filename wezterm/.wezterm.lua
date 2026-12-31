local wezterm = require("wezterm")
local config = wezterm.config_builder()

-- 1. Launch directly into WSL:Ubuntu
config.default_domain = "WSL:Ubuntu"

-- 2. Ghostty Typography
config.font = wezterm.font_with_fallback({
  "JetBrains Mono",
  "Cascadia Code",
})
config.font_size = 13.0
config.line_height = 1.12

-- 3. Top Window Controls (Minimize, Maximize, Close) & Frosted Acrylic
config.window_decorations = "INTEGRATED_BUTTONS|RESIZE"
config.integrated_title_button_style = "Windows"
config.integrated_title_buttons = { "Hide", "Maximize", "Close" }
config.window_background_opacity = 0.94
config.win32_system_backdrop = "Mica"


config.window_padding = {
  left = 14,
  right = 14,
  top = 12,
  bottom = 12,
}

-- 4. Always-Visible Top Tab Bar
config.use_fancy_tab_bar = false
config.tab_bar_at_bottom = false
config.hide_tab_bar_if_only_one_tab = false
config.show_new_tab_button_in_tab_bar = true

-- 5. Ghostty Steady Block Cursor & Charcoal Palette
config.default_cursor_style = "SteadyBlock"

config.colors = {
  foreground = "#d4d4d8",
  background = "#18181b",
  cursor_bg = "#e4e4e7",
  cursor_fg = "#18181b",
  cursor_border = "#e4e4e7",
  selection_bg = "#27272a",
  selection_fg = "#fafafa",
  split = "#27272a",

  ansi = {
    "#27272a", -- black
    "#f87171", -- red
    "#4ade80", -- green
    "#facc15", -- yellow
    "#60a5fa", -- blue
    "#c084fc", -- magenta
    "#22d3ee", -- cyan
    "#e4e4e7", -- white
  },
  brights = {
    "#52525b",
    "#fca5a5",
    "#86efac",
    "#fde047",
    "#93c5fd",
    "#d8b4fe",
    "#67e8f9",
    "#fafafa",
  },

  tab_bar = {
    background = "#121215",
    active_tab = {
      bg_color = "#27272a",
      fg_color = "#fafafa",
      intensity = "Bold",
    },
    inactive_tab = {
      bg_color = "#121215",
      fg_color = "#71717a",
    },
    inactive_tab_hover = {
      bg_color = "#1f1f23",
      fg_color = "#d4d4d8",
    },
    new_tab = {
      bg_color = "#121215",
      fg_color = "#71717a",
    },
    new_tab_hover = {
      bg_color = "#27272a",
      fg_color = "#fafafa",
    },
  },
}

return config
