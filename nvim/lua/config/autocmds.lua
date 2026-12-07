-- 1. Delete LazyVim's default group (turns off spellcheck and wrapping)
vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- 2. Recreate an autocommand, enabling only wrapping
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("user_wrap_only", { clear = true }),
  pattern = { "text", "plaintex", "typst", "gitcommit", "markdown" },
  callback = function()
    vim.opt_local.wrap = true
  end,
})
