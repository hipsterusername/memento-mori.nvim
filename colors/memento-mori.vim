" Memento Mori Colorscheme for Vim/Neovim
" A dark, contemplative theme with cyan glow accents
" Author: Omarchy
" License: MIT

if exists('g:colors_name')
  unlet g:colors_name
endif

let g:colors_name = 'memento-mori'

" Clear existing highlights
hi clear
if exists('syntax_on')
  syntax reset
endif

" Set terminal colors
let g:terminal_color_0 = '#0a0e14'
let g:terminal_color_1 = '#7aa2f7'
let g:terminal_color_2 = '#73d0ff'
let g:terminal_color_3 = '#8bc4ff'
let g:terminal_color_4 = '#7aa2f7'
let g:terminal_color_5 = '#a9b1d6'
let g:terminal_color_6 = '#5ccfe6'
let g:terminal_color_7 = '#6b7891'
let g:terminal_color_8 = '#3d4757'
let g:terminal_color_9 = '#8faaf8'
let g:terminal_color_10 = '#89d8ff'
let g:terminal_color_11 = '#8bc4ff'
let g:terminal_color_12 = '#6bb5ff'
let g:terminal_color_13 = '#bfc5e6'
let g:terminal_color_14 = '#73d0ff'
let g:terminal_color_15 = '#c5d1eb'

" Basic highlight groups
hi Normal guifg=#c5d1eb guibg=#0a0e14
hi NormalFloat guifg=#c5d1eb guibg=#0a0e14
hi NormalNC guifg=#c5d1eb guibg=#0a0e14

" Cursor
hi Cursor guifg=#0a0e14 guibg=#c5d1eb
hi CursorLine guibg=#1e2733
hi CursorLineNr guifg=#5ccfe6 gui=bold
hi CursorColumn guibg=#1e2733

" Search
hi Search guibg=#3d4757 guifg=#c5d1eb
hi IncSearch guibg=#5ccfe6 guifg=#0a0e14
hi CurSearch guibg=#5ccfe6 guifg=#0a0e14

" Visual mode
hi Visual guibg=#2a3747
hi VisualNOS guibg=#2a3747

" Comments
hi Comment guifg=#6b7891 gui=italic

" Status line
hi StatusLine guifg=#c5d1eb guibg=#1e2733
hi StatusLineNC guifg=#a9b1d6 guibg=#060810

" Popup menu
hi Pmenu guifg=#c5d1eb guibg=#1e2733
hi PmenuSel guifg=#c5d1eb guibg=#2a3747 gui=bold
hi PmenuSbar guibg=#1e2733
hi PmenuThumb guibg=#3d4757

" Folding
hi Folded guifg=#6b7891 guibg=#1e2733
hi FoldColumn guifg=#6b7891 guibg=#0a0e14

" Line numbers
hi LineNr guifg=#3d4757
hi CursorLineNr guifg=#5ccfe6 gui=bold

" Diff
hi DiffAdd guibg=#0f1a20
hi DiffChange guibg=#1a2433
hi DiffDelete guibg=#1a1823
hi DiffText guibg=#2a3747 gui=bold

" Diagnostics
hi DiagnosticError guifg=#8faaf8
hi DiagnosticWarn guifg=#9ed0ff
hi DiagnosticInfo guifg=#5ccfe6
hi DiagnosticHint guifg=#73d0ff

" Git
hi GitSignsAdd guifg=#73d0ff
hi GitSignsChange guifg=#8bc4ff
hi GitSignsDelete guifg=#7aa2f7

" Syntax highlighting
hi Keyword guifg=#8a9bb3
hi Statement guifg=#8a9bb3
hi Conditional guifg=#8a9bb3
hi Repeat guifg=#8a9bb3
hi Label guifg=#8a9bb3
hi Operator guifg=#8a9bb3
hi Exception guifg=#8a9bb3
hi Include guifg=#8a9bb3
hi Define guifg=#8a9bb3
hi Macro guifg=#8a9bb3
hi PreCondit guifg=#8a9bb3
hi StorageClass guifg=#8a9bb3
hi Structure guifg=#8a9bb3
hi Typedef guifg=#8a9bb3

" Colors
hi String guifg=#73d0ff
hi Character guifg=#73d0ff
hi Number guifg=#8bc4ff
hi Boolean guifg=#8bc4ff
hi Float guifg=#8bc4ff
hi Function guifg=#7aa2f7
hi Identifier guifg=#c5d1eb
hi Constant guifg=#5ccfe6
hi Type guifg=#8bc4ff
hi Special guifg=#7aa2f7
hi SpecialChar guifg=#a9b1d6
hi Tag guifg=#7aa2f7
hi Delimiter guifg=#c5d1eb
hi SpecialComment guifg=#6b7891
hi Debug guifg=#7aa2f7
hi Underlined gui=underline
hi Bold gui=bold
hi Italic gui=italic
hi Error guifg=#8faaf8
hi Todo guifg=#8bc4ff gui=bold

" Treesitter
hi @keyword guifg=#8a9bb3
hi @keyword.function guifg=#8a9bb3
hi @keyword.operator guifg=#8a9bb3
hi @keyword.return guifg=#8a9bb3
hi @function guifg=#7aa2f7
hi @function.builtin guifg=#7aa2f7
hi @function.macro guifg=#7aa2f7
hi @method guifg=#7aa2f7
hi @constructor guifg=#8bc4ff
hi @parameter guifg=#8bc4ff
hi @variable guifg=#c5d1eb
hi @variable.builtin guifg=#8bc4ff
hi @constant guifg=#5ccfe6
hi @constant.builtin guifg=#8bc4ff
hi @constant.macro guifg=#5ccfe6
hi @string guifg=#73d0ff
hi @string.regex guifg=#7aa2f7
hi @string.escape guifg=#5ccfe6
hi @number guifg=#8bc4ff
hi @boolean guifg=#8bc4ff
hi @float guifg=#8bc4ff
hi @operator guifg=#c5d1eb
hi @punctuation guifg=#c5d1eb
hi @punctuation.bracket guifg=#c5d1eb
hi @punctuation.delimiter guifg=#c5d1eb
hi @punctuation.special guifg=#a9b1d6
hi @comment guifg=#6b7891 gui=italic
hi @comment.documentation guifg=#6b7891 gui=italic
hi @comment.error guifg=#8faaf8
hi @comment.warning guifg=#9ed0ff
hi @comment.todo guifg=#8bc4ff gui=bold
hi @comment.note guifg=#5ccfe6
hi @type guifg=#8bc4ff
hi @type.builtin guifg=#8bc4ff
hi @type.definition guifg=#8bc4ff
hi @type.qualifier guifg=#99aac2
hi @storageclass guifg=#99aac2
hi @attribute guifg=#5ccfe6
hi @field guifg=#7aa2f7
hi @property guifg=#7aa2f7
hi @namespace guifg=#8bc4ff
hi @module guifg=#8bc4ff
hi @label guifg=#7aa2f7
hi @include guifg=#99aac2
hi @exception guifg=#7aa2f7
hi @repeat guifg=#99aac2
hi @conditional guifg=#99aac2
hi @debug guifg=#7aa2f7
hi @tag guifg=#7aa2f7
hi @tag.delimiter guifg=#c5d1eb
hi @tag.attribute guifg=#5ccfe6
hi @text guifg=#c5d1eb
hi @text.strong gui=bold
hi @text.emphasis gui=italic
hi @text.underline gui=underline
hi @text.strike gui=strikethrough
hi @text.title guifg=#7aa2f7 gui=bold
hi @text.literal guifg=#73d0ff
hi @text.uri guifg=#7aa2f7 gui=underline
hi @text.math guifg=#5ccfe6
hi @text.reference guifg=#7aa2f7
hi @text.environment guifg=#a9b1d6
hi @text.environment.name guifg=#a9b1d6
hi @text.diff.add guifg=#73d0ff
hi @text.diff.delete guifg=#7aa2f7

" LSP
hi LspReferenceText guibg=#1e2733
hi LspReferenceRead guibg=#1e2733
hi LspReferenceWrite guibg=#1e2733
hi LspCodeLens guifg=#6b7891
hi LspCodeLensSeparator guifg=#6b7891
hi LspSignatureActiveParameter guifg=#5ccfe6

" Diagnostic
hi DiagnosticUnderlineError gui=undercurl guisp=#8faaf8
hi DiagnosticUnderlineWarn gui=undercurl guisp=#9ed0ff
hi DiagnosticUnderlineInfo gui=undercurl guisp=#5ccfe6
hi DiagnosticUnderlineHint gui=undercurl guisp=#73d0ff
hi DiagnosticVirtualTextError guifg=#8faaf8
hi DiagnosticVirtualTextWarn guifg=#9ed0ff
hi DiagnosticVirtualTextInfo guifg=#5ccfe6
hi DiagnosticVirtualTextHint guifg=#73d0ff
hi DiagnosticFloatingError guifg=#8faaf8
hi DiagnosticFloatingWarn guifg=#9ed0ff
hi DiagnosticFloatingInfo guifg=#5ccfe6
hi DiagnosticFloatingHint guifg=#73d0ff
hi DiagnosticSignError guifg=#8faaf8
hi DiagnosticSignWarn guifg=#9ed0ff
hi DiagnosticSignInfo guifg=#5ccfe6
hi DiagnosticSignHint guifg=#73d0ff
