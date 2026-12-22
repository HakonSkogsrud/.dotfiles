return {
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = "catppuccin-nvim" },
  },
  {
    "catppuccin/nvim",
    name = "catppuccin",
    init = function()
      -- Ask the terminal again after startup, when Catppuccin is loaded.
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
      flavour = "auto",
      transparent_background = true,
      color_overrides = {
        -- Muted accents from the Nordic Light Konsole profile.
        latte = {
          text = "#242424",
          blue = "#347ea4",
          lavender = "#375e89",
          sapphire = "#28696f",
          sky = "#28696f",
          teal = "#28696f",
          green = "#2f684c",
          mauve = "#7b4074",
          red = "#9f3442",
          peach = "#8a5e26",
          yellow = "#7c5824",
        },
        -- Accent colors shared by the Nordic Dark and Dark Pastels profiles.
        mocha = {
          red = "#dca3a3",
          green = "#72d5a3",
          yellow = "#f0dfaf",
          peach = "#dfaf8f",
          blue = "#9ab8d7",
          sapphire = "#8cd0d3",
          teal = "#8cd0d3",
          mauve = "#dc8cc3",
        },
      },
      custom_highlights = function(colors)
        return {
          SnacksPicker = { link = "Normal" },
          SnacksPickerInput = { link = "Normal" },
          SnacksPickerBorder = { fg = colors.overlay1 },
        }
      end,
    },
  },
}
