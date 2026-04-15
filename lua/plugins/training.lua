-- Vim Mastery Trainer trio:
--   vim-be-good   → game-based motion practice
--   hardtime      → blocks bad habits in real time (off by default)
--   precognition  → shows motion hints as virtual text
return {
  -- 1. Game-based trainer. Launch with :VimBeGood and pick a challenge.
  {
    "ThePrimeagen/vim-be-good",
    cmd = "VimBeGood",
    keys = {
      { "<leader>v", group = "vim training" },
      { "<leader>vg", "<cmd>VimBeGood<cr>", desc = "Vim Be Good (game)" },
    },
  },

  -- 2. Habit breaker. Limits consecutive hjkl/arrow usage and suggests
  --    better alternatives (word motions, search, etc.).
  --    Starts disabled — opt in with <leader>vh when you're ready.
  {
    "m4xshen/hardtime.nvim",
    dependencies = { "MunifTanjim/nui.nvim" },
    event = "VeryLazy",
    opts = {
      enabled = false,
      max_time = 1000,
      max_count = 4,
      disable_mouse = false,
      hint = true,
      notification = true,
      allow_different_key = true,
      restricted_keys = {
        ["h"] = { "n", "x" },
        ["j"] = { "n", "x" },
        ["k"] = { "n", "x" },
        ["l"] = { "n", "x" },
        ["-"] = { "n", "x" },
        ["+"] = { "n", "x" },
        ["gj"] = { "n", "x" },
        ["gk"] = { "n", "x" },
        ["<CR>"] = { "n", "x" },
        ["<C-M>"] = { "n", "x" },
        ["<C-N>"] = { "n", "x" },
        ["<C-P>"] = { "n", "x" },
      },
      disabled_filetypes = {
        "qf",
        "netrw",
        "NvimTree",
        "lazy",
        "mason",
        "oil",
        "TelescopePrompt",
        "snacks_dashboard",
      },
    },
    keys = {
      { "<leader>vh", "<cmd>Hardtime toggle<cr>", desc = "Toggle Hardtime" },
      { "<leader>vH", "<cmd>Hardtime report<cr>", desc = "Hardtime report" },
    },
  },

  -- 3. Motion hints as virtual text: shows keys like w, b, $, 0, ^ floating
  --    near your cursor, teaching you the optimal way to reach any target.
  {
    "tris203/precognition.nvim",
    cmd = { "Precognition" },
    opts = {
      startVisible = false,
      showBlankVirtLine = true,
      highlightColor = { link = "Comment" },
      hints = {
        Caret = { text = "^", prio = 2 },
        Dollar = { text = "$", prio = 1 },
        MatchingPair = { text = "%", prio = 5 },
        Zero = { text = "0", prio = 1 },
        w = { text = "w", prio = 10 },
        b = { text = "b", prio = 9 },
        e = { text = "e", prio = 8 },
        W = { text = "W", prio = 7 },
        B = { text = "B", prio = 6 },
        E = { text = "E", prio = 5 },
      },
      gutterHints = {
        G = { text = "G", prio = 10 },
        gg = { text = "gg", prio = 9 },
        PrevParagraph = { text = "{", prio = 8 },
        NextParagraph = { text = "}", prio = 8 },
      },
    },
    keys = {
      { "<leader>vp", "<cmd>Precognition toggle<cr>", desc = "Toggle Precognition" },
      { "<leader>vP", "<cmd>Precognition peek<cr>", desc = "Peek Precognition" },
    },
  },
}
