vim.pack.add({
  "https://github.com/hiphish/rainbow-delimiters.nvim",
  "https://github.com/stevearc/dressing.nvim",
  "https://github.com/stevearc/oil.nvim",
  -- "https://github.com/github/copilot.vim",
  { src = "https://github.com/felpafel/inlay-hint.nvim", version = "main" },
  "https://github.com/folke/which-key.nvim",
})

-- vim.api.nvim_set_keymap("i", "<C-;>", 'copilot#Accept("<CR>")', { silent = true, expr = true })
-- vim.g.copilot_no_tab_map = true
-- vim.g.copilot_assume_mapped = true
-- vim.g.copilot_tab_fallback = ""

-- have to wait for https://github.com/neovim/neovim/issues/28261 to be resolved
-- Load the built-in implementation before the plugin overrides it.
require("vim.lsp.inlay_hint")
require("inlay-hint").setup({})
require("which-key").setup({
  preset = "helix",
})
require("oil").setup()
