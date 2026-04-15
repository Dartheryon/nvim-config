-- In-editor Markdown rendering — GitHub Flavored Markdown with alerts, icons,
-- heading highlights, code block backgrounds, table alignment, checkboxes.
-- No separate preview window — it all renders directly in your buffer.
return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-tree/nvim-web-devicons",
    },
    ft = { "markdown", "Avante", "codecompanion" },
    opts = {
      file_types = { "markdown", "Avante", "codecompanion" },

      heading = {
        enabled = true,
        sign = true,
        icons = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " },
        width = "block",
      },

      code = {
        enabled = true,
        sign = true,
        style = "full",
        position = "left",
        border = "thin",
        above = "▄",
        below = "▀",
      },

      -- GitHub Flavored Markdown alerts (the `> [!NOTE]` style callouts)
      callout = {
        note = { raw = "[!NOTE]", rendered = "󰋽 Note", highlight = "RenderMarkdownInfo" },
        tip = { raw = "[!TIP]", rendered = "󰌶 Tip", highlight = "RenderMarkdownSuccess" },
        important = { raw = "[!IMPORTANT]", rendered = "󰅾 Important", highlight = "RenderMarkdownHint" },
        warning = { raw = "[!WARNING]", rendered = "󰀪 Warning", highlight = "RenderMarkdownWarn" },
        caution = { raw = "[!CAUTION]", rendered = "󰳦 Caution", highlight = "RenderMarkdownError" },
      },

      bullet = {
        enabled = true,
        icons = { "●", "○", "◆", "◇" },
      },

      checkbox = {
        enabled = true,
        unchecked = { icon = "󰄱 ", highlight = "RenderMarkdownUnchecked" },
        checked = { icon = "󰱒 ", highlight = "RenderMarkdownChecked" },
        custom = {
          todo = { raw = "[-]", rendered = "󰥔 ", highlight = "RenderMarkdownTodo" },
        },
      },

      link = {
        enabled = true,
        image = "󰥶 ",
        hyperlink = "󰌹 ",
      },

      pipe_table = {
        enabled = true,
        style = "full",
        cell = "padded",
      },

      quote = {
        enabled = true,
        icon = "▋",
      },
    },
    keys = {
      { "<leader>um", "<cmd>RenderMarkdown toggle<cr>", desc = "Toggle Markdown rendering" },
    },
  },
}
