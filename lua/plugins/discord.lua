-- Discord Rich Presence for Neovim via IogaMaster/neocord (pure Lua fork of presence.nvim).
-- Requires Discord desktop client running locally.
return {
  {
    "IogaMaster/neocord",
    event = "VeryLazy",
    opts = {
      -- General
      auto_update = true,
      logo = "auto",
      logo_tooltip = nil,
      main_image = "language", -- "language" (file icon) or "logo" (neovim logo)
      client_id = "1157438221865717891", -- default neocord application
      log_level = nil,
      debounce_timeout = 10,
      blacklist = {},
      file_assets = {},
      show_time = true,
      global_timer = false,

      -- Rich Presence text overrides (shown in Discord status)
      editing_text = "Editing %s",
      file_explorer_text = "Browsing %s",
      git_commit_text = "Committing changes",
      plugin_manager_text = "Managing plugins",
      reading_text = "Reading %s",
      workspace_text = "Working on %s",
      line_number_text = "Line %s out of %s",
      terminal_text = "Running a terminal",
    },
  },
}
