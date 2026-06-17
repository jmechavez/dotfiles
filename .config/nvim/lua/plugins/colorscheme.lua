return {
  -- Rose Pine is closest to Howl warm parchment palette
  {
    "rose-pine/neovim",
    name = "rose-pine",
    opts = {
      variant = "dawn", -- light warm variant
      dark_variant = "moon",
      dim_inactive_windows = true,
      extend_background_behind_borders = true,
      styles = {
        bold = true,
        italic = true,
        transparency = true,
      },
      palette = {
        dawn = {
          base = "#f5efe6",
          surface = "#e8ddd0",
          overlay = "#c9bfb0",
          muted = "#a89880",
          subtle = "#a89880",
          text = "#2d2a23",
          love = "#b5451b",
          gold = "#b87333",
          rose = "#8b5e6e",
          pine = "#5a7a4a",
          foam = "#4a8a8a",
          iris = "#4a6fa5",
          highlight_low = "#f5efe6",
          highlight_med = "#e8ddd0",
          highlight_high = "#c9bfb0",
        },
      },
    },
  },

  -- Set as default colorscheme
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "rose-pine",
    },
  },
}
