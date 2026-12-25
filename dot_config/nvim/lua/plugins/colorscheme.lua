return {
  'olimorris/onedarkpro.nvim',
  priority = 1000,
  lazy = false,
  opts = {
    highlights = {
      TreesitterContext = { bg = "#1a1a1a" },
    },
    colors = {
      onedark_dark = { bg = '#050505' },
    },
  },
  init = function()
    vim.cmd('colorscheme onedark_dark')
  end,
}
--[[
return {
  "Shatur/neovim-ayu",
  priority = 1000,
  config = function()
    require('ayu').setup({
      terminal = false,
    })
    require('ayu').colorscheme()
  end
}
--]]
