return {
  "oskarnurm/koda.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    local koda_config = require("config.koda")
    koda_config.setup("koda")
    vim.cmd.colorscheme("koda-dark")
  end,
}
