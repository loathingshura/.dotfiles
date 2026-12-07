return {
  "MeanderingProgrammer/render-markdown.nvim",
  ft = { "markdown", "Avante" },
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "nvim-mini/mini.icons",
  },
  lazy = false,
  opts = {
    restart_highlighter = true,
    change_events = { "BufWinEnter" },
    render_modes = true,
    latex = { enabled = false },
    code = {
      conceal_delimiters = false,
      sign = false,
      border = "thick",
      language_name = false,
      language_icon = true,

      left_pad = 1,
      right_pad = 2,
    },
    checkbox = {
      left_pad = 1,
      right_pad = 1,
      unchecked = {
        icon = "○",
        highlight = "@markup.heading.1.markdown",
        scope_highlight = "RenderMarkdownQuote",
      },
      checked = {
        icon = "●",
        highlight = "@markup.list.checked",
        scope_highlight = "@markup.list.checked",
      },
      custom = {
        todo = { raw = "[-]", rendered = " ", highlight = "nil", scope_highlight = nil },
        important = { raw = "[~]", rendered = "󰓎 ", highlight = "DiagnosticWarn" },
      },
    },
    heading = {
      sign = false,
      position = "overlay",
      icons = { "" },
      setext = false,
      --icons = { "# ", "## ", "### ", "#### ", "#####", "######" },
    },
    bullet = {
      icons = { "-" },
      highlight = "@markup.heading.1.markdown",
    },
    dash = {
      render_modes = true,
      highlight = "@markup.heading.1.markdown",
    },
    quote = { repeat_linebreak = true },
    --inline_highlight = { highlight = "RenderMarkdownWarn" },
    inline_highlight = { highlight = "RenderMarkdownTodo" },
  },
}
