return {
  -- Docker / yaml / json support
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        yamlls = {},
        jsonls = {},
        bashls = {},
      },
    },
  },

  -- Better syntax highlighting
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "lua",
        "yaml",
        "json",
        "bash",
        "dockerfile",
        "toml",
        "fish",
        "markdown",
      },
    },
  },

  -- Auto pairs brackets
  {
    "echasnovski/mini.pairs",
    enabled = true,
  },

  -- Better file explorer
  {
    "nvim-neo-tree/neo-tree.nvim",
    opts = {
      filesystem = {
        filtered_items = {
          visible = true,
          hide_dotfiles = false,
          hide_gitignored = false,
        },
      },
    },
  },
}
