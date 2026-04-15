-- Flutter + Dart development.
-- flutter-tools.nvim wraps dartls, hot-reload, DevTools, emulator picker,
-- and integrates with nvim-dap for debugging.
return {
  {
    "akinsho/flutter-tools.nvim",
    lazy = false,
    ft = { "dart" },
    dependencies = {
      "nvim-lua/plenary.nvim",
      "stevearc/dressing.nvim",
    },
    opts = {
      -- Use fvm to resolve the Flutter SDK path per project.
      fvm = true,
      ui = {
        border = "rounded",
        notification_style = "native",
      },
      decorations = {
        statusline = {
          app_version = false,
          device = true,
          project_config = false,
        },
      },
      widget_guides = { enabled = true },
      closing_tags = {
        highlight = "Comment",
        prefix = "// ",
        priority = 10,
        enabled = true,
      },
      dev_log = {
        enabled = true,
        filter = nil,
        notify_errors = false,
        open_cmd = "tabnew",
      },
      dev_tools = {
        autostart = false,
        auto_open_browser = false,
      },
      outline = { open_cmd = "30vnew", auto_open = false },
      lsp = {
        color = {
          enabled = true,
          background = false,
          background_color = nil,
          foreground = false,
          virtual_text = true,
          virtual_text_str = "■",
        },
        settings = {
          showTodos = true,
          completeFunctionCalls = true,
          analysisExcludedFolders = {
            vim.fn.expand("$HOME/.pub-cache"),
            vim.fn.expand("$HOME/fvm/versions"),
          },
          renameFilesWithClasses = "prompt",
          enableSnippets = true,
          updateImportsOnRename = true,
        },
      },
      debugger = {
        enabled = true,
        run_via_dap = true,
        exception_breakpoints = {},
        evaluate_to_string_in_debug_views = true,
      },
    },
    keys = {
      { "<leader>F", group = "flutter" },
      { "<leader>Fr", "<cmd>FlutterRun<cr>", desc = "Run" },
      { "<leader>Fq", "<cmd>FlutterQuit<cr>", desc = "Quit" },
      { "<leader>FR", "<cmd>FlutterRestart<cr>", desc = "Restart (hot)" },
      { "<leader>Fl", "<cmd>FlutterReload<cr>", desc = "Reload (hot)" },
      { "<leader>Fd", "<cmd>FlutterDevices<cr>", desc = "Devices" },
      { "<leader>Fe", "<cmd>FlutterEmulators<cr>", desc = "Emulators" },
      { "<leader>FD", "<cmd>FlutterDevTools<cr>", desc = "Open DevTools" },
      { "<leader>Fo", "<cmd>FlutterOutlineToggle<cr>", desc = "Toggle Outline" },
      { "<leader>Fp", "<cmd>FlutterPubGet<cr>", desc = "Pub Get" },
      { "<leader>FU", "<cmd>FlutterPubUpgrade<cr>", desc = "Pub Upgrade" },
      { "<leader>Fs", "<cmd>FlutterSuper<cr>", desc = "Go to super" },
      { "<leader>FL", "<cmd>FlutterLogClear<cr>", desc = "Clear log" },
    },
  },

  -- Ensure dart parser is installed by treesitter.
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      if type(opts.ensure_installed) == "table" then
        vim.list_extend(opts.ensure_installed, { "dart" })
      end
    end,
  },

  -- flutter-tools handles dartls itself — tell mason-lspconfig to skip it
  -- so LazyVim doesn't try to set it up twice.
  {
    "neovim/nvim-lspconfig",
    opts = {
      setup = {
        dartls = function()
          return true
        end,
      },
    },
  },
}
