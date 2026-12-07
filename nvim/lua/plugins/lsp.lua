return {
  "neovim/nvim-lspconfig",
  lazy = true,
  dependencies = {
    "mason-org/mason.nvim",
    "mason-org/mason-lspconfig.nvim",
  },
  opts = {
    diagnostics = {
      virtual_text = false,
      virtual_lines = { only_current_line = true },
      float = {
        border = "rounded",
        source = true,
      },
      underline = true,
      severity_sort = true,
    },
    servers = {
      lua_ls = {},
      pyright = {},
      clang = {},
      marksman = {},
      html = {},
      cssls = {},
      intelephense = {},
      ts_ls = {},
      gopls = {},
    },
  },
}
