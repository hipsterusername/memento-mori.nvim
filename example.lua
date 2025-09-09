-- Example configuration for Memento Mori colorscheme
-- This file shows how to customize the colorscheme

local memento_mori = require("memento-mori")

-- Basic setup
memento_mori.setup({
  -- Enable all plugin support
  plugins = {
    treesitter = true,
    lsp = true,
    git = true,
    diagnostics = true,
    telescope = true,
    nvim_tree = true,
    bufferline = true,
    lualine = true,
    gitsigns = true,
    indent_blankline = true,
  },
})

-- Apply the colorscheme
vim.cmd("colorscheme memento-mori")

-- Example: Custom color modifications
--[[
memento_mori.setup({
  on_colors = function(colors)
    -- Change the glow color to a warmer tone
    colors.glow = "#ff6b6b"
    
    -- Make the background slightly lighter
    colors.bg = "#0f1319"
    
    -- Adjust comment color for better readability
    colors.comment = "#7a8aa2"
  end,
  
  on_highlights = function(highlights, colors)
    -- Add custom highlight for TODO comments
    highlights.Todo = { fg = colors.glow, bold = true, italic = true }
    
    -- Customize search highlighting
    highlights.Search = { bg = colors.glow, fg = colors.bg, bold = true }
    
    -- Add custom group for your specific needs
    highlights.CustomImportant = { fg = colors.glow, bg = colors.bg_highlight, bold = true }
  end,
})
--]]
