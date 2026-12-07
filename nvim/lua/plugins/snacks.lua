return {
  "snacks.nvim",
  opts = {
    indent = { enabled = true },
    input = { enabled = true },
    notifier = { enabled = true },
    scope = { enabled = true },
    scroll = { enabled = false },
    statuscolumn = { enabled = false },
    toggle = { map = LazyVim.safe_keymap_set },
    words = { enabled = true },
    image = { enabled = true },

    picker = {
      sources = {
        files = {
          actions = {
            replace_buf = function(picker)
              local prev_buf = vim.fn.winbufnr(vim.fn.winnr("#"))
              picker:action("confirm")
              vim.schedule(function()
                Snacks.bufdelete({ buf = prev_buf })
              end)
            end,
          },
          win = {
            input = {
              keys = {
                ["<M-r>"] = { "replace_buf", mode = { "i", "n" } },
              },
            },
          },
        },
      },
    },

    dashboard = {
      enabled = true,
      width = 70,
      col = nil,
      row = nil,

      preset = {
        header = [[
      ]],
        keys = {
          { key = "f", desc = "find file", action = ":lua Snacks.dashboard.pick('files')", icon = "" },
          { key = "n", desc = "new file", action = ":ene | startinsert", icon = "" },
          { key = "r", desc = "recent files", action = ":lua Snacks.dashboard.pick('oldfiles')", icon = "" },
          {
            key = "c",
            desc = "config",
            action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
            icon = "",
          },
          { key = "q", desc = "quit", action = ":qa", icon = "" },
        },
        sections = {
          { section = "header" },
          { section = "keys", gap = 0 },
        },
      },
    },
  },
  -- stylua: ignore
  keys = {
    { "<leader>n", function()
      if Snacks.config.picker and Snacks.config.picker.enabled then
        Snacks.picker.notifications()
      else
        Snacks.notifier.show_history()
      end
    end, desc = "Notification History" },
    { "<leader>un", function() Snacks.notifier.hide() end, desc = "Dismiss All Notifications" },
  },
}
