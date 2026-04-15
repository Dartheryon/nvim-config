-- Quality-of-life editing plugins.
-- Each entry solves a specific pain point not already covered by LazyVim defaults.
return {
  -- 1. Split / Join code blocks — turn a multi-line object into one line and back.
  --    Uses treesitter to know what "a block" means per language.
  {
    "Wansmer/treesj",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    keys = {
      { "<leader>m", "<cmd>TSJToggle<cr>", desc = "Toggle split/join" },
      { "<leader>M", "<cmd>TSJJoin<cr>", desc = "Join to single line" },
    },
    opts = {
      use_default_keymaps = false,
      max_join_length = 150,
    },
  },

  -- 2. Extra text objects: ii (indent), iI (indent no border), rp (rest of paragraph),
  --    r. (rest of line), url, hex color, diagnostic (!), key/value, etc.
  --    Use with any operator (d, y, c, v).
  {
    "chrisgrieser/nvim-various-textobjs",
    event = "VeryLazy",
    opts = {
      useDefaultKeymaps = true,
      disabledKeymaps = {},
    },
  },

  -- 3. Multi-cursor editing — the #1 VSCode feature people miss.
  --    Ctrl+D: select next occurrence. Ctrl+Down/Up: add cursor vertically.
  {
    "mg979/vim-visual-multi",
    event = "VeryLazy",
    init = function()
      vim.g.VM_maps = {
        ["Find Under"] = "<C-d>",
        ["Find Subword Under"] = "<C-d>",
        ["Select All"] = "<leader>A",
        ["Add Cursor Down"] = "<C-Down>",
        ["Add Cursor Up"] = "<C-Up>",
        ["Select h"] = "<S-Left>",
        ["Select l"] = "<S-Right>",
      }
      vim.g.VM_theme = "ocean"
      vim.g.VM_highlight_matches = "underline"
      vim.g.VM_silent_exit = 1
      vim.g.VM_show_warnings = 0
    end,
  },

  -- 4. Modern folding — real VSCode-like folding with LSP + treesitter providers.
  --    Replaces Vim's primitive fold engine.
  {
    "kevinhwang91/nvim-ufo",
    dependencies = { "kevinhwang91/promise-async" },
    event = "BufReadPost",
    init = function()
      vim.o.foldcolumn = "1"
      vim.o.foldlevel = 99
      vim.o.foldlevelstart = 99
      vim.o.foldenable = true
    end,
    opts = {
      provider_selector = function(_, filetype, _)
        -- Dart uses LSP folding (flutter-tools provides it); the rest use treesitter.
        if filetype == "dart" then
          return { "lsp", "indent" }
        end
        return { "treesitter", "indent" }
      end,
      preview = {
        win_config = {
          border = { "", "─", "", "", "", "─", "", "" },
          winhighlight = "Normal:Folded",
          winblend = 0,
        },
      },
    },
    keys = {
      {
        "zR",
        function()
          require("ufo").openAllFolds()
        end,
        desc = "Open all folds",
      },
      {
        "zM",
        function()
          require("ufo").closeAllFolds()
        end,
        desc = "Close all folds",
      },
      {
        "zr",
        function()
          require("ufo").openFoldsExceptKinds()
        end,
        desc = "Open folds except kinds",
      },
      {
        "zp",
        function()
          require("ufo").peekFoldedLinesUnderCursor()
        end,
        desc = "Peek fold",
      },
    },
  },

  -- 5. Project-wide find & replace with preview — equivalent to VSCode's search panel.
  --    Preview every change before applying.
  {
    "nvim-pack/nvim-spectre",
    cmd = "Spectre",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
      open_cmd = "noswapfile vnew",
      live_update = false,
    },
    keys = {
      { "<leader>R", group = "replace (Spectre)" },
      {
        "<leader>Rr",
        function()
          require("spectre").open()
        end,
        desc = "Replace in files",
      },
      {
        "<leader>Rw",
        function()
          require("spectre").open_visual({ select_word = true })
        end,
        desc = "Replace word under cursor",
      },
      {
        "<leader>Rf",
        function()
          require("spectre").open_file_search({ select_word = true })
        end,
        desc = "Replace in current file",
      },
      {
        "<leader>Rw",
        function()
          require("spectre").open_visual()
        end,
        mode = "v",
        desc = "Replace selection in files",
      },
    },
  },

  -- 6. Smart increment / decrement — Ctrl-a / Ctrl-x on steroids.
  --    Handles dates, booleans, semver, logical operators, common word pairs.
  {
    "monaqa/dial.nvim",
    keys = {
      {
        "<C-a>",
        function()
          return require("dial.map").inc_normal()
        end,
        expr = true,
        desc = "Increment",
      },
      {
        "<C-x>",
        function()
          return require("dial.map").dec_normal()
        end,
        expr = true,
        desc = "Decrement",
      },
      {
        "<C-a>",
        function()
          return require("dial.map").inc_visual()
        end,
        mode = "v",
        expr = true,
        desc = "Increment",
      },
      {
        "<C-x>",
        function()
          return require("dial.map").dec_visual()
        end,
        mode = "v",
        expr = true,
        desc = "Decrement",
      },
    },
    config = function()
      local augend = require("dial.augend")
      require("dial.config").augends:register_group({
        default = {
          augend.integer.alias.decimal,
          augend.integer.alias.hex,
          augend.date.alias["%Y-%m-%d"],
          augend.date.alias["%Y/%m/%d"],
          augend.date.alias["%m/%d/%Y"],
          augend.constant.alias.bool,
          augend.semver.alias.semver,
          augend.constant.new({ elements = { "and", "or" }, word = true, cyclic = true }),
          augend.constant.new({ elements = { "&&", "||" }, word = false, cyclic = true }),
          augend.constant.new({ elements = { "let", "const" }, word = true, cyclic = true }),
          augend.constant.new({ elements = { "true", "false" }, word = true, cyclic = true }),
        },
      })
    end,
  },

  -- 7. Rainbow brackets — matches (), {}, [] with alternating colors via treesitter.
  --    Pure visual aid, huge help when you have nested code.
  {
    "HiPhish/rainbow-delimiters.nvim",
    event = "LazyFile",
    config = function()
      local rainbow = require("rainbow-delimiters")
      vim.g.rainbow_delimiters = {
        strategy = {
          [""] = rainbow.strategy["global"],
          vim = rainbow.strategy["local"],
        },
        query = {
          [""] = "rainbow-delimiters",
          lua = "rainbow-blocks",
          tsx = "rainbow-parens",
          javascript = "rainbow-delimiters-react",
        },
        priority = {
          [""] = 110,
          lua = 210,
        },
        highlight = {
          "RainbowDelimiterRed",
          "RainbowDelimiterYellow",
          "RainbowDelimiterBlue",
          "RainbowDelimiterOrange",
          "RainbowDelimiterGreen",
          "RainbowDelimiterViolet",
          "RainbowDelimiterCyan",
        },
      }
    end,
  },

  -- 8. Color picker + converter. Works for hex, rgb, hsl, etc.
  --    (For Tailwind-specific inline colors, see tailwind-tools in web.lua.)
  {
    "uga-rosa/ccc.nvim",
    cmd = { "CccPick", "CccConvert", "CccHighlighterEnable", "CccHighlighterToggle" },
    opts = {
      highlighter = {
        auto_enable = true,
        lsp = true,
      },
    },
    keys = {
      { "<leader>cp", "<cmd>CccPick<cr>", desc = "Color picker" },
    },
  },
}
