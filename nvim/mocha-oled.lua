-- mocha-oled Neovim theme (Catppuccin Mocha on true black).
-- Palette source: ~/Projects/mocha-oled/opencode/mocha-oled.json

local M = {}

-- Canonical role colours (mocha-oled.json).
M.roles = {
  bg = "#000000",
  surface = "#1e1e2e",
  border = "#313244",
  muted = "#6c7086",
  text = "#cdd6f4",
  accent = "#00ff9d",
  blue = "#89b4fa",
}

function M.catppuccin_opts()
  return {
    flavour = "mocha",
    transparent_background = false,
    term_colors = true,
    color_overrides = {
      mocha = {
        base = M.roles.bg,
        mantle = M.roles.bg,
        crust = M.roles.bg,
      },
    },
    custom_highlights = function(c)
      return {
        CursorLine = { bg = "#11111b" },
        CursorLineNr = { fg = M.roles.accent, bold = true },
        LineNr = { fg = c.surface2 },
        WinSeparator = { fg = M.roles.border, bg = M.roles.bg },
        FloatBorder = { fg = M.roles.border, bg = M.roles.bg },
        NormalFloat = { bg = M.roles.bg },
        TelescopeNormal = { bg = M.roles.bg },
        TelescopeBorder = { fg = M.roles.border, bg = M.roles.bg },
        TelescopePromptNormal = { bg = M.roles.bg },
        TelescopePromptBorder = { fg = M.roles.border, bg = M.roles.bg },
        TelescopeResultsNormal = { bg = M.roles.bg },
        TelescopeResultsBorder = { fg = M.roles.border, bg = M.roles.bg },
        TelescopePreviewNormal = { bg = M.roles.bg },
        TelescopePreviewBorder = { fg = M.roles.border, bg = M.roles.bg },
      }
    end,
    integrations = {
      cmp = true,
      gitsigns = true,
      mason = true,
      native_lsp = { enabled = true },
      treesitter = true,
      telescope = { enabled = true },
      which_key = true,
    },
  }
end

return M
