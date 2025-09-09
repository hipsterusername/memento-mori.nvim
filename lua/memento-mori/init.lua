local M = {}

local colors = require("memento-mori.colors.memento-mori")

-- Default configuration
M.config = {
  -- Style variants (for future expansion)
  style = "default", -- default, dark, light
  
  -- Plugin support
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
  
  -- Customization hooks
  on_colors = nil,
  on_highlights = nil,
}

-- Setup function
function M.setup(opts)
  M.config = vim.tbl_deep_extend("force", M.config, opts or {})
  
  -- Apply custom colors if provided
  if M.config.on_colors then
    M.config.on_colors(colors.colors)
  end
  
  -- Load the colorscheme
  M.load()
end

-- Load the colorscheme
function M.load()
  -- Set terminal colors
  for i, color in pairs(colors.terminal_colors) do
    vim.g["terminal_color_" .. i] = color
  end
  
  -- Apply highlights
  M.apply_highlights()
  
  -- Set the colorscheme
  vim.cmd("hi clear")
  if vim.fn.exists("syntax_on") then
    vim.cmd("syntax reset")
  end
  
  vim.g.colors_name = "memento-mori"
end

-- Apply highlight groups
function M.apply_highlights()
  local c = colors.colors
  local plugins = require("memento-mori.plugins")
  
  -- Basic highlight groups
  local highlights = {
    -- Basic UI
    Normal = { fg = c.fg, bg = c.bg },
    NormalFloat = { fg = c.fg_float, bg = c.bg_float },
    NormalNC = { fg = c.fg, bg = c.bg },
    
    -- Cursor
    Cursor = { fg = c.bg, bg = c.fg },
    CursorLine = { bg = c.bg_highlight },
    CursorLineNr = { fg = c.glow, bold = true },
    CursorColumn = { bg = c.bg_highlight },
    
    -- Search
    Search = { bg = c.bg_search, fg = c.fg },
    IncSearch = { bg = c.glow, fg = c.bg },
    CurSearch = { bg = c.glow, fg = c.bg },
    
    -- Visual mode
    Visual = { bg = c.bg_visual },
    VisualNOS = { bg = c.bg_visual },
    
    -- Comments
    Comment = { fg = c.comment, italic = true },
    
    -- Status line
    StatusLine = { fg = c.fg, bg = c.bg_highlight },
    StatusLineNC = { fg = c.fg_dark, bg = c.bg_dark },
    
    -- Popup menu
    Pmenu = { fg = c.fg, bg = c.bg_highlight },
    PmenuSel = { fg = c.fg, bg = c.bg_visual, bold = true },
    PmenuSbar = { bg = c.bg_highlight },
    PmenuThumb = { bg = c.bg_search },
    
    -- Folding
    Folded = { fg = c.comment, bg = c.bg_highlight },
    FoldColumn = { fg = c.comment, bg = c.bg },
    
    -- Line numbers
    LineNr = { fg = c.fg_gutter },
    CursorLineNr = { fg = c.glow, bold = true },
    
    -- Diff
    DiffAdd = { bg = "#0f1a20" },
    DiffChange = { bg = "#1a2433" },
    DiffDelete = { bg = "#1a1823" },
    DiffText = { bg = "#2a3747", bold = true },
    
    -- Diagnostics
    DiagnosticError = { fg = c.error },
    DiagnosticWarn = { fg = c.warning },
    DiagnosticInfo = { fg = c.info },
    DiagnosticHint = { fg = c.hint },
    
    -- Git
    GitSignsAdd = { fg = c.git.add },
    GitSignsChange = { fg = c.git.change },
    GitSignsDelete = { fg = c.git.delete },
    
    -- Syntax highlighting
    Keyword = { fg = "#8a9bb3" },
    Statement = { fg = "#8a9bb3" },
    Conditional = { fg = "#8a9bb3" },
    Repeat = { fg = "#8a9bb3" },
    Label = { fg = "#8a9bb3" },
    Operator = { fg = "#8a9bb3" },
    Exception = { fg = "#8a9bb3" },
    Include = { fg = "#8a9bb3" },
    Define = { fg = "#8a9bb3" },
    Macro = { fg = "#8a9bb3" },
    PreCondit = { fg = "#8a9bb3" },
    StorageClass = { fg = "#8a9bb3" },
    Structure = { fg = "#8a9bb3" },
    Typedef = { fg = "#8a9bb3" },
    
    -- Treesitter
    ["@keyword"] = { fg = "#8a9bb3" },
    ["@keyword.function"] = { fg = "#8a9bb3" },
    ["@keyword.operator"] = { fg = "#8a9bb3" },
    ["@keyword.return"] = { fg = "#8a9bb3" },
    
    -- Colors
    String = { fg = c.green },
    Character = { fg = c.green },
    Number = { fg = c.orange },
    Boolean = { fg = c.orange },
    Float = { fg = c.orange },
    Function = { fg = c.blue },
    Identifier = { fg = c.fg },
    Constant = { fg = c.cyan },
    Type = { fg = c.yellow },
    Special = { fg = c.blue },
    SpecialChar = { fg = c.magenta },
    Tag = { fg = c.blue },
    Delimiter = { fg = c.fg },
    SpecialComment = { fg = c.comment },
    Debug = { fg = c.red },
    Underlined = { underline = true },
    Bold = { bold = true },
    Italic = { italic = true },
    Error = { fg = c.error },
    Todo = { fg = c.yellow, bold = true },
  }
  
  -- Apply highlights
  for group, hl in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, hl)
  end
  
  -- Apply plugin highlights
  plugins.setup_plugin_highlights()
  
  -- Apply custom highlights if provided
  if M.config.on_highlights then
    M.config.on_highlights(highlights, c)
  end
end

return M
