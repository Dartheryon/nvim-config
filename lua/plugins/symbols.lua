-- LSP Symbols outline — equivalent to VSCode's "Outline" panel.
-- Tree view of classes, functions, methods, etc. Navigate with j/k, <CR> to jump.
return {
  {
    "stevearc/aerial.nvim",
    cmd = { "AerialToggle", "AerialOpen", "AerialClose", "AerialNavToggle" },
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-tree/nvim-web-devicons",
    },
    opts = {
      backends = { "lsp", "treesitter", "markdown", "man" },
      layout = {
        min_width = 30,
        max_width = { 50, 0.3 },
        default_direction = "right",
        placement = "window",
      },
      attach_mode = "window",
      highlight_on_hover = true,
      show_guides = true,
      guides = {
        mid_item = "├─",
        last_item = "└─",
        nested_top = "│ ",
        whitespace = "  ",
      },
      filter_kind = {
        "Class",
        "Constructor",
        "Enum",
        "Function",
        "Interface",
        "Module",
        "Method",
        "Struct",
        "Variable",
      },
      float = {
        border = "rounded",
        relative = "cursor",
        max_height = 0.9,
        height = nil,
        min_height = { 8, 0.1 },
      },
      nav = {
        border = "rounded",
        max_height = 0.9,
        min_height = { 10, 0.1 },
        max_width = 0.5,
        min_width = { 0.2, 20 },
      },
    },
    keys = {
      { "<leader>cO", "<cmd>AerialToggle!<cr>", desc = "Symbols outline (Aerial)" },
      { "<leader>cn", "<cmd>AerialNavToggle<cr>", desc = "Symbols nav popup" },
    },
  },
}
