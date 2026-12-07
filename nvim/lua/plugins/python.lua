return {
  "linux-cultist/venv-selector.nvim",
  dependencies = { "neovim/nvim-lspconfig" },
  opts = {
    name = { "venv", ".venv", "env", ".env" },
    auto_refresh = true,
  },
  keys = {
    { "<leader>cv", "<cmd>VenvSelect<cr>", desc = "Select Virtual Env" },
  },
}
