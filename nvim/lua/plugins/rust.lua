return {
  "mrcjkb/rustaceanvim",
  version = "^9",
  lazy = false,
  config = function()
    vim.g.rustaceanvim = {
      server = {
        on_attach = function(client, bufnr) end,
      },
    }
  end,
}
