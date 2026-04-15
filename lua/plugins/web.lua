-- Web development additions on top of LazyVim's lang extras.
-- lang.typescript / lang.tailwind / lang.astro / lang.json already provide
-- LSP, formatters, linters and DAP (for TS/JS) out of the box.
return {
  -- Auto close / rename JSX & HTML tags
  {
    "windwp/nvim-ts-autotag",
    event = "LazyFile",
    opts = {
      opts = {
        enable_close = true,
        enable_rename = true,
        enable_close_on_slash = false,
      },
    },
  },

  -- Extra treesitter parsers for the web stack
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      if type(opts.ensure_installed) == "table" then
        vim.list_extend(opts.ensure_installed, {
          "html",
          "css",
          "scss",
          "prisma",
          "graphql",
          "jsdoc",
          "regex",
          "yaml",
          "toml",
        })
      end
    end,
  },

  -- Tailwind superpowers: inline color swatches on class names,
  -- class sorting, conversion between hex and Tailwind classes.
  -- Complements the LazyVim lang.tailwind extra (which gives you the LSP).
  {
    "luckasRanarison/tailwind-tools.nvim",
    name = "tailwind-tools",
    build = ":UpdateRemotePlugins",
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "neovim/nvim-lspconfig",
    },
    ft = {
      "html",
      "css",
      "scss",
      "javascript",
      "javascriptreact",
      "typescript",
      "typescriptreact",
      "vue",
      "svelte",
      "astro",
    },
    opts = {
      document_color = {
        enabled = true,
        kind = "inline",
        inline_symbol = "󰝤 ",
        debounce = 200,
      },
      conceal = { enabled = false },
      cmp = { highlight = "foreground" },
    },
    cmd = {
      "TailwindConcealEnable",
      "TailwindConcealDisable",
      "TailwindConcealToggle",
      "TailwindColorEnable",
      "TailwindColorDisable",
      "TailwindColorToggle",
      "TailwindSort",
      "TailwindSortSelection",
      "TailwindNextClass",
      "TailwindPrevClass",
    },
  },
}
