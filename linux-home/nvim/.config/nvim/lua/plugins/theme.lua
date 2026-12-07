return {
  {
    "folke/tokyonight.nvim",
    init = function()
      -- Ask the terminal again after startup, when TokyoNight is loaded.
      vim.api.nvim_create_autocmd("UIEnter", {
        once = true,
        callback = function()
          vim.api.nvim_create_autocmd("TermResponse", {
            callback = function(event)
              local r, g, b = event.data.sequence:match("^\027%]11;rgb:(%x+)/(%x+)/(%x+)")
              if not r then
                return
              end
              local red = tonumber(r, 16) / (16 ^ #r - 1)
              local green = tonumber(g, 16) / (16 ^ #g - 1)
              local blue = tonumber(b, 16) / (16 ^ #b - 1)
              local light = 0.299 * red + 0.587 * green + 0.114 * blue > 0.5
              vim.schedule(function()
                vim.o.background = light and "light" or "dark"
              end)
              return true
            end,
          })
          vim.api.nvim_ui_send("\027]11;?\027\\")
        end,
      })
    end,
    opts = {
      transparent = true,
      styles = { sidebars = "transparent" },
    },
  },
}
