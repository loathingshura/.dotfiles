return {
  "nvim-lualine/lualine.nvim",
  dependencies = {
    "yavorski/lualine-macro-recording.nvim",
  },
  config = function()
    require("lualine").setup({
      options = {
        icons_enabled = false,
        theme = "auto",
      },
      sections = {
        lualine_a = { "mode" },
        lualine_b = {},
        lualine_c = { "filename" },
        lualine_x = { "macro_recording" },
        lualine_y = {},
        lualine_z = { "location" },
      },
    })
  end,
}
