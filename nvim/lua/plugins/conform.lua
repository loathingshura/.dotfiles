return {
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = {
      lua = { "stylua" },
      sh = { "shfmt" },
      rust = { "rustfmt", lsp_format = "fallback" },
    },
  },
}
