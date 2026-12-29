vim.loader.enable()

-- プラグイン定義（依存プラグインを先に記述）
vim.pack.add({
  "https://github.com/folke/tokyonight.nvim",
  "https://github.com/nvim-tree/nvim-web-devicons",
  "https://github.com/ibhagwan/fzf-lua",
  "https://github.com/windwp/nvim-autopairs",
  "https://github.com/williamboman/mason.nvim",
  "https://github.com/lewis6991/gitsigns.nvim",
  "https://github.com/stevearc/oil.nvim",
  "https://github.com/github/copilot.vim",
  "https://github.com/kosayoda/nvim-lightbulb",
  "https://github.com/coder/claudecode.nvim",
  "https://github.com/MeanderingProgrammer/render-markdown.nvim",
})

-- Colorscheme
vim.cmd.colorscheme("tokyonight")

-- nvim-autopairs
require("nvim-autopairs").setup({})

-- mason
require("mason").setup()

-- gitsigns
require("gitsigns").setup()

-- oil.nvim
require("oil").setup({
  delete_to_trash = true,
  win_options = { cursorline = true },
  float = { border = "rounded", max_width = 0.7, max_height = 0.6 },
  confirmation = { border = "rounded" },
  keymaps = {
    ["l"] = { "actions.select", mode = "n" },
    ["h"] = { "actions.parent", mode = "n" },
    ["q"] = { "actions.close", mode = "n" },
    ["<C-s>"] = { "actions.select", opts = { horizontal = true } },
    ["<C-v>"] = { "actions.select", opts = { vertical = true } },
    ["<C-t>"] = { "actions.select", opts = { tab = true } },
    ["."] = { "actions.toggle_hidden", mode = "n" },
    ["@"] = { "actions.cd", mode = "n" },
    ["Y"] = { "actions.yank_entry", mode = "n" },
    -- ウィンドウ移動のキーと衝突するため無効化
    ["<C-h>"] = false,
    ["<C-l>"] = false,
  },
})

vim.keymap.set("n", "<C-n>", function()
  require("oil").toggle_float()
end, { desc = "Toggle file explorer" })

-- nvim-lightbulb
require("nvim-lightbulb").setup({
  autocmd = { enabled = true },
  sign = { enabled = false },
  virtual_text = { enabled = true },
})

-- claudecode
require("claudecode").setup({})

-- render-markdown
require("render-markdown").setup({
  completions = { lsp = { enabled = true } },
})
