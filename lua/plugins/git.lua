-- Visual git tools:
--   diffview.nvim  → side-by-side diff & file history (the "Source Control" tab of VSCode)
--   gitgraph.nvim  → visual commit graph (like `git log --graph --all`, navigable)
return {
  {
    "sindrets/diffview.nvim",
    cmd = {
      "DiffviewOpen",
      "DiffviewClose",
      "DiffviewToggleFiles",
      "DiffviewFocusFiles",
      "DiffviewFileHistory",
      "DiffviewRefresh",
    },
    opts = {
      enhanced_diff_hl = true,
      view = {
        default = { winbar_info = true, layout = "diff2_horizontal" },
        merge_tool = { layout = "diff3_horizontal", disable_diagnostics = true },
        file_history = { layout = "diff2_horizontal" },
      },
      file_panel = {
        listing_style = "tree",
        tree_options = {
          flatten_dirs = true,
          folder_statuses = "only_folded",
        },
        win_config = {
          position = "left",
          width = 35,
        },
      },
    },
    keys = {
      { "<leader>gv", group = "diffview" },
      { "<leader>gvo", "<cmd>DiffviewOpen<cr>", desc = "Open Diffview" },
      { "<leader>gvc", "<cmd>DiffviewClose<cr>", desc = "Close Diffview" },
      { "<leader>gvh", "<cmd>DiffviewFileHistory %<cr>", desc = "File history (current)" },
      { "<leader>gvH", "<cmd>DiffviewFileHistory<cr>", desc = "File history (all)" },
      { "<leader>gvt", "<cmd>DiffviewToggleFiles<cr>", desc = "Toggle file panel" },
      { "<leader>gvr", "<cmd>DiffviewRefresh<cr>", desc = "Refresh" },
    },
  },

  {
    "isakbm/gitgraph.nvim",
    dependencies = { "sindrets/diffview.nvim" },
    opts = {
      symbols = {
        merge_commit = "",
        commit = "",
        merge_commit_end = "",
        commit_end = "",
        GVER = "│",
        GHOR = "─",
        GCLD = "╮",
        GCRD = "╭",
        GCLU = "╯",
        GCRU = "╰",
        GLRU = "┴",
        GLRD = "┬",
        GLUD = "┤",
        GRUD = "├",
        GFORKU = "┼",
        GFORKD = "┼",
        GRUDCD = "├",
        GRUDCU = "├",
        GLUDCD = "┤",
        GLUDCU = "┤",
        GLRDCL = "┬",
        GLRDCR = "┬",
        GLRUCL = "┴",
        GLRUCR = "┴",
      },
      format = {
        timestamp = "%Y-%m-%d %H:%M",
        fields = { "hash", "timestamp", "author", "branch_name", "tag" },
      },
      hooks = {
        on_select_commit = function(commit)
          vim.cmd(":DiffviewOpen " .. commit.hash .. "^!")
        end,
        on_select_range_commit = function(from, to)
          vim.cmd(":DiffviewOpen " .. from.hash .. "~1.." .. to.hash)
        end,
      },
    },
    keys = {
      {
        "<leader>gl",
        function()
          require("gitgraph").draw({}, { all = true, max_count = 500 })
        end,
        desc = "Git graph (log)",
      },
    },
  },
}
