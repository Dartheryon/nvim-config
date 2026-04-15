-- REST client for .http files — send HTTP requests from inside Neovim,
-- response appears in a split. Equivalent to VSCode's "REST Client" extension.
-- Create a file `api.http` with content like:
--   GET https://api.github.com/users/octocat
--   ###
--   POST https://api.example.com/login
--   Content-Type: application/json
--
--   {
--     "user": "will",
--     "pass": "secret"
--   }
return {
  {
    "mistweaverco/kulala.nvim",
    ft = { "http", "rest" },
    opts = {
      default_view = "body",
      debug = false,
      winbar = true,
      show_variable_info_text = "float",
      default_env = "dev",
      environment_scope = "b",
    },
    keys = {
      { "<leader>h", group = "http (kulala)" },
      {
        "<leader>hs",
        function()
          require("kulala").run()
        end,
        ft = { "http", "rest" },
        desc = "Send request",
      },
      {
        "<leader>hS",
        function()
          require("kulala").run_all()
        end,
        ft = { "http", "rest" },
        desc = "Send all in file",
      },
      {
        "<leader>hl",
        function()
          require("kulala").replay()
        end,
        desc = "Replay last",
      },
      {
        "<leader>hb",
        function()
          require("kulala").scratchpad()
        end,
        desc = "Open scratchpad",
      },
      {
        "<leader>hc",
        function()
          require("kulala").copy()
        end,
        ft = { "http", "rest" },
        desc = "Copy as curl",
      },
      {
        "<leader>hp",
        function()
          require("kulala").from_curl()
        end,
        desc = "Paste from curl",
      },
      {
        "<leader>ht",
        function()
          require("kulala").toggle_view()
        end,
        ft = { "http", "rest" },
        desc = "Toggle view (body/headers)",
      },
      {
        "<leader>he",
        function()
          require("kulala").set_selected_env()
        end,
        desc = "Select environment",
      },
    },
  },
}
