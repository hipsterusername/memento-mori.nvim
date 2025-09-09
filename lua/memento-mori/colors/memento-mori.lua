local M = {}

-- Memento Mori Color Palette
-- A dark, contemplative theme with cyan glow accents
M.colors = {
  -- Base colors
  none = "NONE",
  glow = "#5ccfe6", -- Primary cyan glow
  bg = "#0a0e14", -- Main background
  bg_dark = "#060810", -- Darker variant
  bg_highlight = "#1e2733", -- Highlighted lines
  bg_search = "#3d4757", -- Search highlights
  bg_visual = "#2a3747", -- Visual mode
  bg_sidebar = "#0a0e14",
  bg_float = "#0a0e14",
  bg_statusline = "#1e2733",
  
  -- Foreground colors
  fg = "#c5d1eb", -- Main text
  fg_dark = "#a9b1d6", -- Darker text
  fg_gutter = "#3d4757", -- Line numbers
  fg_sidebar = "#c5d1eb",
  fg_float = "#c5d1eb",
  
  -- Semantic colors
  comment = "#6b7891", -- Comments
  keyword = "#99aac2", -- Light blue-grey for keywords
  purple = "#99aac2", -- Purple maps to same
  purple2 = "#a9b9d1", -- Even lighter
  
  -- Blue variants
  blue = "#7aa2f7",
  blue0 = "#6bb5ff",
  blue1 = "#6bb5ff",
  blue2 = "#8bc4ff",
  blue3 = "#9ed0ff",
  blue4 = "#89d8ff",
  blue5 = "#73d0ff",
  blue6 = "#5ccfe6",
  blue7 = "#7dd6ed",
  
  -- Other colors
  cyan = "#5ccfe6",
  teal = "#73d0ff",
  magenta = "#a9b1d6",
  magenta2 = "#bfc5e6",
  green = "#73d0ff",
  green1 = "#89d8ff",
  green2 = "#9ed0ff",
  orange = "#8bc4ff",
  yellow = "#8bc4ff",
  red = "#7aa2f7",
  red1 = "#8faaf8",
  
  -- Grayscale
  black = "#0a0e14",
  dark3 = "#2a3747",
  dark5 = "#3d4757",
  terminal_black = "#1e2733",
  gray = "#6b7891",
  gray2 = "#7a8aa2",
  
  -- Git colors
  git = {
    add = "#73d0ff",
    change = "#8bc4ff",
    delete = "#7aa2f7",
    text = "#5ccfe6",
  },
  
  -- Diagnostic colors
  error = "#8faaf8",
  warning = "#9ed0ff",
  info = "#5ccfe6",
  hint = "#73d0ff",
}

-- Terminal colors
M.terminal_colors = {
  [0] = M.colors.black,
  [1] = M.colors.red,
  [2] = M.colors.green,
  [3] = M.colors.yellow,
  [4] = M.colors.blue,
  [5] = M.colors.magenta,
  [6] = M.colors.cyan,
  [7] = M.colors.gray,
  [8] = M.colors.dark5,
  [9] = M.colors.red1,
  [10] = M.colors.green1,
  [11] = M.colors.orange,
  [12] = M.colors.blue1,
  [13] = M.colors.magenta2,
  [14] = M.colors.teal,
  [15] = M.colors.fg,
}

return M
