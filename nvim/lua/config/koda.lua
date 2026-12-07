local M = {}

function M.setup(name)
  if name ~= "koda-dark" and name ~= "koda" then
    return
  end

  require("koda").setup({
    colors = {
      bg = "#000000",
      line = "#1a1a1a",
      const = "#4a8c55",
    },
  })
end

return M
