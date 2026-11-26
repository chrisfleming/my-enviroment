return {
  {
    "omacom/aether.nvim",
    branch = "v3",
    name = "aether",
    priority = 1000,
    opts = {
      colors = {
        bg = "#0f2440",
        dark_bg = "#0a1a30",
        darker_bg = "#071426",
        lighter_bg = "#17325a",

        fg = "#f5f3f1",
        dark_fg = "#b9c4d3",
        light_fg = "#e4e9f0",
        bright_fg = "#ffffff",
        muted = "#2f4b73",

        red = "#ff8a80",
        yellow = "#fbd36b",
        orange = "#f5821f",
        green = "#a9c98a",
        cyan = "#6cc6c6",
        blue = "#8fb2db",
        magenta = "#b38fc7",
        brown = "#7a4a1f",

        bright_red = "#ffb3ad",
        bright_yellow = "#fde08f",
        bright_green = "#c4e0a4",
        bright_cyan = "#9fdcdc",
        bright_blue = "#b5cdea",
        bright_magenta = "#d0b2e0",

        accent = "#f5821f",
        cursor = "#ffffff",
        foreground = "#f5f3f1",
        background = "#0f2440",
        selection = "#17325a",
        selection_foreground = "#ffffff",
        selection_background = "#17325a",
      },
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "aether",
    },
  },
}
