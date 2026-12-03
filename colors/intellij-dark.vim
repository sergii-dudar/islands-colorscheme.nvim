" -----------------------------------------------------------------------------
" Name:           IntelliJ Dark
" Description:    IntelliJ IDEA Islands Dark
" Based on:       gruvbox-material by sainnhe <i@sainnhe.dev>, https://github.com/sainnhe/gruvbox-material
" Colours:        IntelliJ IDEA `Islands Dark` theme and editor scheme
" License:        MIT
" -----------------------------------------------------------------------------

" Initialization: {{{
" Dark only: there is no light palette.
if &background !=# 'dark'
  set background=dark
endif
let s:configuration = intellij_dark#get_configuration()
let s:palette = intellij_dark#get_palette(s:configuration.background, s:configuration.foreground, s:configuration.colors_override)
let s:path = expand('<sfile>:p') " the path of this script
let s:last_modified = 'Thu Dec  3 00:00:00 UTC 2026'
let g:intellij_dark_loaded_file_types = []

if !(exists('g:colors_name') && g:colors_name ==# 'intellij-dark' && s:configuration.better_performance)
  highlight clear
  if exists('syntax_on')
    syntax reset
  endif
endif

let g:colors_name = 'intellij-dark'

if !(has('termguicolors') && &termguicolors) && !has('gui_running') && &t_Co < 256
  finish
endif
" }}}
" Common Highlight Groups: {{{
" UI: {{{
if s:configuration.transparent_background
  call intellij_dark#highlight('Normal', s:palette.fg0, s:palette.none)
  call intellij_dark#highlight('NormalNC', s:palette.fg0, s:palette.none)
  call intellij_dark#highlight('Terminal', s:palette.fg0, s:palette.none)
  if s:configuration.show_eob
    call intellij_dark#highlight('EndOfBuffer', s:palette.bg5, s:palette.none)
  else
    call intellij_dark#highlight('EndOfBuffer', s:palette.bg0, s:palette.none)
  endif
  if s:configuration.ui_contrast ==# 'low'
    call intellij_dark#highlight('FoldColumn', s:palette.bg5, s:palette.none)
  else
    call intellij_dark#highlight('FoldColumn', s:palette.grey0, s:palette.none)
  endif
  call intellij_dark#highlight('Folded', s:palette.grey1, s:palette.none)
  call intellij_dark#highlight('SignColumn', s:palette.fg0, s:palette.none)
  call intellij_dark#highlight('ToolbarLine', s:palette.fg0, s:palette.none)
else
  call intellij_dark#highlight('Normal', s:palette.fg0, s:palette.bg0)
  if s:configuration.dim_inactive_windows
    call intellij_dark#highlight('NormalNC', s:palette.fg0, s:palette.bg_dim)
  else
    call intellij_dark#highlight('NormalNC', s:palette.fg0, s:palette.bg0)
  endif
  call intellij_dark#highlight('Terminal', s:palette.fg0, s:palette.bg0)
  if s:configuration.show_eob
    call intellij_dark#highlight('EndOfBuffer', s:palette.bg5, s:palette.none)
  else
    call intellij_dark#highlight('EndOfBuffer', s:palette.bg0, s:palette.none)
  endif
  call intellij_dark#highlight('Folded', s:palette.grey1, s:palette.bg2)
  call intellij_dark#highlight('ToolbarLine', s:palette.fg1, s:palette.bg3)
  if s:configuration.sign_column_background ==# 'grey' || s:configuration.sign_column_background ==# 'linenr'
    call intellij_dark#highlight('SignColumn', s:palette.fg0, s:palette.bg2)
    call intellij_dark#highlight('FoldColumn', s:palette.grey1, s:palette.bg2)
  else
    call intellij_dark#highlight('SignColumn', s:palette.fg0, s:palette.none)
    if s:configuration.ui_contrast ==# 'low'
      call intellij_dark#highlight('FoldColumn', s:palette.bg5, s:palette.none)
    else
      call intellij_dark#highlight('FoldColumn', s:palette.grey0, s:palette.none)
    endif
  endif
endif
if has('nvim')
  call intellij_dark#highlight('IncSearch', s:palette.bg0, s:palette.bg_incsearch)
  call intellij_dark#highlight('Search', s:palette.none, s:palette.bg_search)
else
  call intellij_dark#highlight('IncSearch', s:palette.bg_red, s:palette.bg0, 'reverse')
  call intellij_dark#highlight('Search', s:palette.bg_green, s:palette.bg0, 'reverse')
endif
highlight! link CurSearch IncSearch
call intellij_dark#highlight('ColorColumn', s:palette.none, s:palette.bg2)
if s:configuration.ui_contrast ==# 'low'
  call intellij_dark#highlight('Conceal', s:palette.bg5, s:palette.none)
else
  call intellij_dark#highlight('Conceal', s:palette.grey0, s:palette.none)
endif
if s:configuration.cursor ==# 'auto'
  call intellij_dark#highlight('Cursor', s:palette.none, s:palette.none, 'reverse')
elseif s:configuration.cursor != ''
  call intellij_dark#highlight('Cursor', s:palette.bg0, s:palette[s:configuration.cursor])
endif
highlight! link vCursor Cursor
highlight! link iCursor Cursor
highlight! link lCursor Cursor
highlight! link CursorIM Cursor
if &diff
  call intellij_dark#highlight('CursorLine', s:palette.none, s:palette.none, 'underline')
  call intellij_dark#highlight('CursorColumn', s:palette.none, s:palette.none, 'bold')
else
  call intellij_dark#highlight('CursorLine', s:palette.none, s:palette.bg1)
  call intellij_dark#highlight('CursorColumn', s:palette.none, s:palette.bg1)
endif
if s:configuration.ui_contrast ==# 'low'
  if s:configuration.sign_column_background ==# 'linenr' && !s:configuration.transparent_background
    call intellij_dark#highlight('LineNr', s:palette.bg5, s:palette.bg1)
    if &diff
      call intellij_dark#highlight('CursorLineNr', s:palette.grey2, s:palette.bg1, 'underline')
    elseif (&relativenumber == 1 && &cursorline == 0)
      call intellij_dark#highlight('CursorLineNr', s:palette.grey2, s:palette.none)
    else
      call intellij_dark#highlight('CursorLineNr', s:palette.grey2, s:palette.bg1)
    endif
  else
    call intellij_dark#highlight('LineNr', s:palette.bg5, s:palette.none)
    if &diff
      call intellij_dark#highlight('CursorLineNr', s:palette.grey2, s:palette.none, 'underline')
    elseif (&relativenumber == 1 && &cursorline == 0) || s:configuration.sign_column_background ==# 'none'
      call intellij_dark#highlight('CursorLineNr', s:palette.grey2, s:palette.none)
    else
      call intellij_dark#highlight('CursorLineNr', s:palette.grey2, s:palette.bg1)
    endif
  endif
else
  if s:configuration.sign_column_background ==# 'linenr' && !s:configuration.transparent_background
    call intellij_dark#highlight('LineNr', s:palette.grey0, s:palette.bg1)
    if &diff
      call intellij_dark#highlight('CursorLineNr', s:palette.grey2, s:palette.none, 'underline')
    elseif (&relativenumber == 1 && &cursorline == 0)
      call intellij_dark#highlight('CursorLineNr', s:palette.grey2, s:palette.none)
    else
      call intellij_dark#highlight('CursorLineNr', s:palette.grey2, s:palette.bg1)
    endif
  else
    call intellij_dark#highlight('LineNr', s:palette.grey0, s:palette.none)
    if &diff
      call intellij_dark#highlight('CursorLineNr', s:palette.grey2, s:palette.none, 'underline')
    elseif (&relativenumber == 1 && &cursorline == 0) || s:configuration.sign_column_background ==# 'none'
      call intellij_dark#highlight('CursorLineNr', s:palette.grey2, s:palette.none)
    else
      call intellij_dark#highlight('CursorLineNr', s:palette.grey2, s:palette.bg1)
    endif
  endif
endif
call intellij_dark#highlight('DiffAdd', s:palette.none, s:palette.bg_diff_green)
call intellij_dark#highlight('DiffChange', s:palette.none, s:palette.bg_diff_blue)
call intellij_dark#highlight('DiffDelete', s:palette.none, s:palette.bg_diff_red)
if has('nvim')
  call intellij_dark#highlight('DiffText', s:palette.none, s:palette.bg_diff_text)
else
  call intellij_dark#highlight('DiffText', s:palette.blue, s:palette.bg0, 'reverse')
endif
call intellij_dark#highlight('Directory', s:palette.blue, s:palette.none)
call intellij_dark#highlight('ErrorMsg', s:palette.red, s:palette.none, 'bold,underline')
call intellij_dark#highlight('WarningMsg', s:palette.yellow, s:palette.none, 'bold')
call intellij_dark#highlight('ModeMsg', s:palette.fg0, s:palette.none, 'bold')
call intellij_dark#highlight('MoreMsg', s:palette.yellow, s:palette.none, 'bold')
call intellij_dark#highlight('MatchParen', s:palette.fg1, s:palette.bg_matchparen, 'bold')
call intellij_dark#highlight('NonText', s:palette.bg5, s:palette.none)
if has('nvim')
  call intellij_dark#highlight('Whitespace', s:palette.bg5, s:palette.none)
  call intellij_dark#highlight('SpecialKey', s:palette.orange, s:palette.none)
else
  call intellij_dark#highlight('SpecialKey', s:palette.bg5, s:palette.none)
endif
call intellij_dark#highlight('Pmenu', s:palette.fg1, s:palette.bg3)
call intellij_dark#highlight('PmenuSbar', s:palette.none, s:palette.bg3)
if s:configuration.menu_selection_background ==# 'intellij'
  call intellij_dark#highlight('PmenuSel', s:palette.none, s:palette.bg_menu_sel)
elseif s:configuration.menu_selection_background ==# 'grey'
  call intellij_dark#highlight('PmenuSel', s:palette.bg3, s:palette.grey2)
elseif s:configuration.menu_selection_background ==# 'green'
  call intellij_dark#highlight('PmenuSel', s:palette.bg3, s:palette.bg_green)
elseif s:configuration.menu_selection_background ==# 'red'
  call intellij_dark#highlight('PmenuSel', s:palette.bg3, s:palette.bg_red)
else
  call intellij_dark#highlight('PmenuSel', s:palette.bg3, s:palette[s:configuration.menu_selection_background])
endif
call intellij_dark#highlight('PmenuKind', s:palette.blue, s:palette.bg3)
call intellij_dark#highlight('PmenuExtra', s:palette.grey2, s:palette.bg3)
highlight! link WildMenu PmenuSel
call intellij_dark#highlight('PmenuThumb', s:palette.none, s:palette.grey0)
if s:configuration.float_style ==# 'dim'
  call intellij_dark#highlight('NormalFloat', s:palette.fg1, s:palette.bg_dim)
  call intellij_dark#highlight('FloatBorder', s:palette.grey1, s:palette.bg_dim)
  call intellij_dark#highlight('FloatTitle', s:palette.orange, s:palette.bg0, 'bold')
elseif s:configuration.float_style ==# 'blend'
  if s:configuration.transparent_background
    highlight! link NormalFloat Normal
    highlight! link FloatBorder Grey
    call intellij_dark#highlight('FloatTitle', s:palette.orange, s:palette.none, 'bold')
  else
    call intellij_dark#highlight('NormalFloat', s:palette.fg1, s:palette.bg0)
    call intellij_dark#highlight('FloatBorder', s:palette.grey1, s:palette.bg0)
    call intellij_dark#highlight('FloatTitle', s:palette.orange, s:palette.bg1, 'bold')
  endif
else
  call intellij_dark#highlight('NormalFloat', s:palette.fg1, s:palette.bg3)
  call intellij_dark#highlight('FloatBorder', s:palette.grey1, s:palette.bg3)
  call intellij_dark#highlight('FloatTitle', s:palette.orange, s:palette.bg5, 'bold')
endif
call intellij_dark#highlight('Question', s:palette.yellow, s:palette.none)
if s:configuration.spell_foreground ==# 'none'
  call intellij_dark#highlight('SpellBad', s:palette.none, s:palette.none, 'undercurl', s:palette.red)
  call intellij_dark#highlight('SpellCap', s:palette.none, s:palette.none, 'undercurl', s:palette.blue)
  call intellij_dark#highlight('SpellLocal', s:palette.none, s:palette.none, 'undercurl', s:palette.aqua)
  call intellij_dark#highlight('SpellRare', s:palette.none, s:palette.none, 'undercurl', s:palette.purple)
else
  call intellij_dark#highlight('SpellBad', s:palette.red, s:palette.none, 'undercurl', s:palette.red)
  call intellij_dark#highlight('SpellCap', s:palette.blue, s:palette.none, 'undercurl', s:palette.blue)
  call intellij_dark#highlight('SpellLocal', s:palette.aqua, s:palette.none, 'undercurl', s:palette.aqua)
  call intellij_dark#highlight('SpellRare', s:palette.purple, s:palette.none, 'undercurl', s:palette.purple)
endif
if s:configuration.transparent_background == 2
  if s:configuration.statusline_style ==# 'original'
    call intellij_dark#highlight('StatusLine', s:palette.grey2, s:palette.none)
    call intellij_dark#highlight('StatusLineTerm', s:palette.grey2, s:palette.none)
    call intellij_dark#highlight('StatusLineNC', s:palette.grey1, s:palette.none)
    call intellij_dark#highlight('StatusLineTermNC', s:palette.grey1, s:palette.none)
    call intellij_dark#highlight('TabLine', s:palette.grey2, s:palette.bg_statusline2)
    call intellij_dark#highlight('TabLineFill', s:palette.grey2, s:palette.none)
    call intellij_dark#highlight('TabLineSel', s:palette.bg0, s:palette.grey2)
    if has('nvim')
      call intellij_dark#highlight('WinBar', s:palette.grey2, s:palette.none, 'bold')
      call intellij_dark#highlight('WinBarNC', s:palette.grey1, s:palette.none)
    endif
  elseif s:configuration.statusline_style ==# 'mix'
    call intellij_dark#highlight('StatusLine', s:palette.grey2, s:palette.none)
    call intellij_dark#highlight('StatusLineTerm', s:palette.grey2, s:palette.none)
    call intellij_dark#highlight('StatusLineNC', s:palette.grey1, s:palette.none)
    call intellij_dark#highlight('StatusLineTermNC', s:palette.grey1, s:palette.none)
    call intellij_dark#highlight('TabLine', s:palette.grey2, s:palette.bg_statusline3)
    call intellij_dark#highlight('TabLineFill', s:palette.grey2, s:palette.none)
    call intellij_dark#highlight('TabLineSel', s:palette.bg0, s:palette.grey2)
    if has('nvim')
      call intellij_dark#highlight('WinBar', s:palette.grey2, s:palette.none, 'bold')
      call intellij_dark#highlight('WinBarNC', s:palette.grey1, s:palette.none)
    endif
  else
    call intellij_dark#highlight('StatusLine', s:palette.fg1, s:palette.none)
    call intellij_dark#highlight('StatusLineTerm', s:palette.fg1, s:palette.none)
    call intellij_dark#highlight('StatusLineNC', s:palette.grey1, s:palette.none)
    call intellij_dark#highlight('StatusLineTermNC', s:palette.grey1, s:palette.none)
    call intellij_dark#highlight('TabLine', s:palette.fg1, s:palette.bg_statusline3)
    call intellij_dark#highlight('TabLineFill', s:palette.fg1, s:palette.none)
    call intellij_dark#highlight('TabLineSel', s:palette.bg0, s:palette.grey2)
    if has('nvim')
      call intellij_dark#highlight('WinBar', s:palette.fg1, s:palette.none, 'bold')
      call intellij_dark#highlight('WinBarNC', s:palette.grey1, s:palette.none)
    endif
  endif
else
  if s:configuration.statusline_style ==# 'original'
    call intellij_dark#highlight('StatusLine', s:palette.grey2, s:palette.bg_statusline2)
    call intellij_dark#highlight('StatusLineTerm', s:palette.grey2, s:palette.bg_statusline2)
    call intellij_dark#highlight('StatusLineNC', s:palette.grey1, s:palette.bg_statusline1)
    call intellij_dark#highlight('StatusLineTermNC', s:palette.grey1, s:palette.bg_statusline1)
    call intellij_dark#highlight('TabLine', s:palette.grey2, s:palette.bg_statusline2)
    call intellij_dark#highlight('TabLineFill', s:palette.grey2, s:palette.bg0)
    call intellij_dark#highlight('TabLineSel', s:palette.bg0, s:palette.grey2)
    if has('nvim')
      call intellij_dark#highlight('WinBar', s:palette.grey2, s:palette.bg_statusline2, 'bold')
      call intellij_dark#highlight('WinBarNC', s:palette.grey1, s:palette.bg_statusline1)
    endif
  elseif s:configuration.statusline_style ==# 'mix'
    call intellij_dark#highlight('StatusLine', s:palette.grey2, s:palette.bg_statusline2)
    call intellij_dark#highlight('StatusLineTerm', s:palette.grey2, s:palette.bg_statusline2)
    call intellij_dark#highlight('StatusLineNC', s:palette.grey1, s:palette.bg_statusline1)
    call intellij_dark#highlight('StatusLineTermNC', s:palette.grey1, s:palette.bg_statusline1)
    call intellij_dark#highlight('TabLine', s:palette.grey2, s:palette.bg_statusline3)
    call intellij_dark#highlight('TabLineFill', s:palette.grey2, s:palette.bg_statusline2)
    call intellij_dark#highlight('TabLineSel', s:palette.bg0, s:palette.grey2)
    if has('nvim')
      call intellij_dark#highlight('WinBar', s:palette.grey2, s:palette.bg_statusline2, 'bold')
      call intellij_dark#highlight('WinBarNC', s:palette.grey1, s:palette.bg_statusline1)
    endif
  else
    call intellij_dark#highlight('StatusLine', s:palette.fg1, s:palette.bg_statusline1)
    call intellij_dark#highlight('StatusLineTerm', s:palette.fg1, s:palette.bg_statusline1)
    call intellij_dark#highlight('StatusLineNC', s:palette.grey1, s:palette.bg_statusline1)
    call intellij_dark#highlight('StatusLineTermNC', s:palette.grey1, s:palette.bg_statusline1)
    call intellij_dark#highlight('TabLine', s:palette.fg1, s:palette.bg_statusline3)
    call intellij_dark#highlight('TabLineFill', s:palette.fg1, s:palette.bg_statusline1)
    call intellij_dark#highlight('TabLineSel', s:palette.bg0, s:palette.grey2)
    if has('nvim')
      call intellij_dark#highlight('WinBar', s:palette.fg1, s:palette.bg_statusline1, 'bold')
      call intellij_dark#highlight('WinBarNC', s:palette.grey1, s:palette.bg_statusline1)
    endif
  endif
endif
if s:configuration.dim_inactive_windows
  call intellij_dark#highlight('VertSplit', s:palette.bg4, s:palette.bg_dim)
else
  call intellij_dark#highlight('VertSplit', s:palette.bg4, s:palette.none)
endif
highlight! link WinSeparator VertSplit
if s:configuration.visual ==# 'intellij'
  call intellij_dark#highlight('Visual', s:palette.none, s:palette.bg_selection)
  call intellij_dark#highlight('VisualNOS', s:palette.none, s:palette.bg_selection)
elseif s:configuration.visual ==# 'grey background'
  call intellij_dark#highlight('Visual', s:palette.none, s:palette.bg3)
  call intellij_dark#highlight('VisualNOS', s:palette.none, s:palette.bg3)
elseif s:configuration.visual ==# 'green background'
  call intellij_dark#highlight('Visual', s:palette.none, s:palette.bg_visual_green)
  call intellij_dark#highlight('VisualNOS', s:palette.none, s:palette.bg_visual_green)
elseif s:configuration.visual ==# 'blue background'
  call intellij_dark#highlight('Visual', s:palette.none, s:palette.bg_visual_blue)
  call intellij_dark#highlight('VisualNOS', s:palette.none, s:palette.bg_visual_blue)
elseif s:configuration.visual ==# 'red background'
  call intellij_dark#highlight('Visual', s:palette.none, s:palette.bg_visual_red)
  call intellij_dark#highlight('VisualNOS', s:palette.none, s:palette.bg_visual_red)
elseif s:configuration.visual ==# 'reverse'
  call intellij_dark#highlight('Visual', s:palette.none, s:palette.none, 'reverse')
  call intellij_dark#highlight('VisualNOS', s:palette.none, s:palette.none, 'reverse')
endif
call intellij_dark#highlight('QuickFixLine', s:palette.purple, s:palette.none, 'bold')
call intellij_dark#highlight('Debug', s:palette.orange, s:palette.none)
call intellij_dark#highlight('debugPC', s:palette.none, s:palette.bg_exec)
call intellij_dark#highlight('debugBreakpoint', s:palette.none, s:palette.bg_breakpoint)
call intellij_dark#highlight('ToolbarButton', s:palette.bg0, s:palette.grey2)
if has('nvim')
  call intellij_dark#highlight('Substitute', s:palette.bg0, s:palette.yellow)
  if s:configuration.diagnostic_text_highlight
    call intellij_dark#highlight('DiagnosticError', s:palette.red, s:palette.bg_visual_red)
    call intellij_dark#highlight('DiagnosticUnderlineError', s:palette.none, s:palette.bg_visual_red, 'undercurl', s:palette.red)
    call intellij_dark#highlight('DiagnosticWarn', s:palette.yellow, s:palette.bg_visual_yellow)
    call intellij_dark#highlight('DiagnosticUnderlineWarn', s:palette.none, s:palette.bg_visual_yellow, 'undercurl', s:palette.yellow)
    call intellij_dark#highlight('DiagnosticInfo', s:palette.blue, s:palette.bg_visual_blue)
    call intellij_dark#highlight('DiagnosticUnderlineInfo', s:palette.none, s:palette.bg_visual_blue, 'undercurl', s:palette.blue)
    call intellij_dark#highlight('DiagnosticHint', s:palette.purple, s:palette.bg_visual_purple)
    call intellij_dark#highlight('DiagnosticUnderlineHint', s:palette.none, s:palette.bg_visual_purple, 'undercurl', s:palette.purple)
    call intellij_dark#highlight('DiagnosticOk', s:palette.green, s:palette.bg_visual_green)
    call intellij_dark#highlight('DiagnosticUnderlineOk', s:palette.none, s:palette.bg_visual_green, 'undercurl', s:palette.green)
  else
    call intellij_dark#highlight('DiagnosticError', s:palette.red, s:palette.none)
    call intellij_dark#highlight('DiagnosticUnderlineError', s:palette.none, s:palette.none, 'undercurl', s:palette.red)
    call intellij_dark#highlight('DiagnosticWarn', s:palette.yellow, s:palette.none)
    call intellij_dark#highlight('DiagnosticUnderlineWarn', s:palette.none, s:palette.none, 'undercurl', s:palette.yellow)
    call intellij_dark#highlight('DiagnosticInfo', s:palette.blue, s:palette.none)
    call intellij_dark#highlight('DiagnosticUnderlineInfo', s:palette.none, s:palette.none, 'undercurl', s:palette.blue)
    call intellij_dark#highlight('DiagnosticHint', s:palette.purple, s:palette.none)
    call intellij_dark#highlight('DiagnosticUnderlineHint', s:palette.none, s:palette.none, 'undercurl', s:palette.purple)
    call intellij_dark#highlight('DiagnosticOk', s:palette.green, s:palette.none)
    call intellij_dark#highlight('DiagnosticUnderlineOk', s:palette.none, s:palette.none, 'undercurl', s:palette.green)
  endif
  highlight! link DiagnosticFloatingError ErrorFloat
  highlight! link DiagnosticFloatingWarn WarningFloat
  highlight! link DiagnosticFloatingInfo InfoFloat
  highlight! link DiagnosticFloatingHint HintFloat
  highlight! link DiagnosticFloatingOk OkFloat
  highlight! link DiagnosticVirtualTextError VirtualTextError
  highlight! link DiagnosticVirtualTextWarn VirtualTextWarning
  highlight! link DiagnosticVirtualTextInfo VirtualTextInfo
  highlight! link DiagnosticVirtualTextHint VirtualTextHint
  highlight! link DiagnosticVirtualTextOk VirtualTextOk
  highlight! link DiagnosticSignError RedSign
  highlight! link DiagnosticSignWarn YellowSign
  highlight! link DiagnosticSignInfo BlueSign
  highlight! link DiagnosticSignHint PurpleSign
  highlight! link DiagnosticSignOk GreenSign
  highlight! link LspDiagnosticsFloatingError DiagnosticFloatingError
  highlight! link LspDiagnosticsFloatingWarning DiagnosticFloatingWarn
  highlight! link LspDiagnosticsFloatingInformation DiagnosticFloatingInfo
  highlight! link LspDiagnosticsFloatingHint DiagnosticFloatingHint
  highlight! link LspDiagnosticsDefaultError DiagnosticError
  highlight! link LspDiagnosticsDefaultWarning DiagnosticWarn
  highlight! link LspDiagnosticsDefaultInformation DiagnosticInfo
  highlight! link LspDiagnosticsDefaultHint DiagnosticHint
  highlight! link LspDiagnosticsVirtualTextError DiagnosticVirtualTextError
  highlight! link LspDiagnosticsVirtualTextWarning DiagnosticVirtualTextWarn
  highlight! link LspDiagnosticsVirtualTextInformation DiagnosticVirtualTextInfo
  highlight! link LspDiagnosticsVirtualTextHint DiagnosticVirtualTextHint
  highlight! link LspDiagnosticsUnderlineError DiagnosticUnderlineError
  highlight! link LspDiagnosticsUnderlineWarning DiagnosticUnderlineWarn
  highlight! link LspDiagnosticsUnderlineInformation DiagnosticUnderlineInfo
  highlight! link LspDiagnosticsUnderlineHint DiagnosticUnderlineHint
  highlight! link LspDiagnosticsSignError DiagnosticSignError
  highlight! link LspDiagnosticsSignWarning DiagnosticSignWarn
  highlight! link LspDiagnosticsSignInformation DiagnosticSignInfo
  highlight! link LspDiagnosticsSignHint DiagnosticSignHint
  highlight! link LspReferenceText CurrentWord
  highlight! link LspReferenceRead CurrentWord
  highlight! link LspReferenceWrite CurrentWordWrite
  highlight! link LspInlayHint InlayHints
  highlight! link LspCodeLens VirtualTextInfo
  highlight! link LspCodeLensSeparator VirtualTextHint
  highlight! link LspSignatureActiveParameter Search
  highlight! link TermCursor Cursor
  highlight! link healthError Red
  highlight! link healthSuccess Green
  highlight! link healthWarning Yellow
endif
" }}}
" Syntax: {{{
" IntelliJ roles: keywords orange, strings green, numbers teal, declarations blue, fields and constants
" purple, annotations olive; types, calls, operators and punctuation stay on the editor foreground.
call intellij_dark#highlight('Boolean', s:palette.orange, s:palette.none)
call intellij_dark#highlight('Number', s:palette.aqua, s:palette.none)
call intellij_dark#highlight('Float', s:palette.aqua, s:palette.none)
if s:configuration.enable_italic
  call intellij_dark#highlight('PreProc', s:palette.orange, s:palette.none, 'italic')
  call intellij_dark#highlight('PreCondit', s:palette.orange, s:palette.none, 'italic')
  call intellij_dark#highlight('Include', s:palette.orange, s:palette.none, 'italic')
  call intellij_dark#highlight('Define', s:palette.orange, s:palette.none, 'italic')
  call intellij_dark#highlight('Conditional', s:palette.orange, s:palette.none, 'italic')
  call intellij_dark#highlight('Repeat', s:palette.orange, s:palette.none, 'italic')
  call intellij_dark#highlight('Keyword', s:palette.orange, s:palette.none, 'italic')
  call intellij_dark#highlight('Typedef', s:palette.orange, s:palette.none, 'italic')
  call intellij_dark#highlight('Exception', s:palette.orange, s:palette.none, 'italic')
  call intellij_dark#highlight('Statement', s:palette.orange, s:palette.none, 'italic')
else
  call intellij_dark#highlight('PreProc', s:palette.orange, s:palette.none)
  call intellij_dark#highlight('PreCondit', s:palette.orange, s:palette.none)
  call intellij_dark#highlight('Include', s:palette.orange, s:palette.none)
  call intellij_dark#highlight('Define', s:palette.orange, s:palette.none)
  call intellij_dark#highlight('Conditional', s:palette.orange, s:palette.none)
  call intellij_dark#highlight('Repeat', s:palette.orange, s:palette.none)
  call intellij_dark#highlight('Keyword', s:palette.orange, s:palette.none)
  call intellij_dark#highlight('Typedef', s:palette.orange, s:palette.none)
  call intellij_dark#highlight('Exception', s:palette.orange, s:palette.none)
  call intellij_dark#highlight('Statement', s:palette.orange, s:palette.none)
endif
call intellij_dark#highlight('Error', s:palette.red, s:palette.none)
call intellij_dark#highlight('StorageClass', s:palette.orange, s:palette.none)
call intellij_dark#highlight('Tag', s:palette.tag, s:palette.none)
call intellij_dark#highlight('Label', s:palette.aqua, s:palette.none)
call intellij_dark#highlight('Structure', s:palette.orange, s:palette.none)
call intellij_dark#highlight('Operator', s:palette.fg0, s:palette.none)
call intellij_dark#highlight('Title', s:palette.orange, s:palette.none, 'bold')
call intellij_dark#highlight('Special', s:palette.orange, s:palette.none)
call intellij_dark#highlight('SpecialChar', s:palette.orange, s:palette.none)
call intellij_dark#highlight('Type', s:palette.fg0, s:palette.none)
if s:configuration.enable_bold
  call intellij_dark#highlight('Function', s:palette.blue, s:palette.none, 'bold')
else
  call intellij_dark#highlight('Function', s:palette.blue, s:palette.none)
endif
call intellij_dark#highlight('String', s:palette.green, s:palette.none)
call intellij_dark#highlight('Character', s:palette.green, s:palette.none)
call intellij_dark#highlight('Constant', s:palette.purple, s:palette.none)
call intellij_dark#highlight('Macro', s:palette.annotation, s:palette.none)
call intellij_dark#highlight('Identifier', s:palette.fg0, s:palette.none)
call intellij_dark#highlight('Todo', s:palette.todo, s:palette.none, 'italic')
if s:configuration.disable_italic_comment
  call intellij_dark#highlight('Comment', s:palette.grey1, s:palette.none)
  call intellij_dark#highlight('SpecialComment', s:palette.grey1, s:palette.none)
else
  call intellij_dark#highlight('Comment', s:palette.grey1, s:palette.none, 'italic')
  call intellij_dark#highlight('SpecialComment', s:palette.grey1, s:palette.none, 'italic')
endif
call intellij_dark#highlight('Delimiter', s:palette.fg0, s:palette.none)
call intellij_dark#highlight('Ignore', s:palette.grey1, s:palette.none)
call intellij_dark#highlight('Underlined', s:palette.none, s:palette.none, 'underline')
" }}}
" Predefined Highlight Groups: {{{
call intellij_dark#highlight('Fg', s:palette.fg0, s:palette.none)
call intellij_dark#highlight('Grey', s:palette.grey1, s:palette.none)
call intellij_dark#highlight('Red', s:palette.red, s:palette.none)
call intellij_dark#highlight('Orange', s:palette.orange, s:palette.none)
call intellij_dark#highlight('Yellow', s:palette.yellow, s:palette.none)
call intellij_dark#highlight('Green', s:palette.green, s:palette.none)
call intellij_dark#highlight('Aqua', s:palette.aqua, s:palette.none)
call intellij_dark#highlight('Blue', s:palette.blue, s:palette.none)
call intellij_dark#highlight('Purple', s:palette.purple, s:palette.none)
if s:configuration.enable_italic
  call intellij_dark#highlight('RedItalic', s:palette.red, s:palette.none, 'italic')
  call intellij_dark#highlight('OrangeItalic', s:palette.orange, s:palette.none, 'italic')
  call intellij_dark#highlight('YellowItalic', s:palette.yellow, s:palette.none, 'italic')
  call intellij_dark#highlight('GreenItalic', s:palette.green, s:palette.none, 'italic')
  call intellij_dark#highlight('AquaItalic', s:palette.aqua, s:palette.none, 'italic')
  call intellij_dark#highlight('BlueItalic', s:palette.blue, s:palette.none, 'italic')
  call intellij_dark#highlight('PurpleItalic', s:palette.purple, s:palette.none, 'italic')
else
  call intellij_dark#highlight('RedItalic', s:palette.red, s:palette.none)
  call intellij_dark#highlight('OrangeItalic', s:palette.orange, s:palette.none)
  call intellij_dark#highlight('YellowItalic', s:palette.yellow, s:palette.none)
  call intellij_dark#highlight('GreenItalic', s:palette.green, s:palette.none)
  call intellij_dark#highlight('AquaItalic', s:palette.aqua, s:palette.none)
  call intellij_dark#highlight('BlueItalic', s:palette.blue, s:palette.none)
  call intellij_dark#highlight('PurpleItalic', s:palette.purple, s:palette.none)
endif
if s:configuration.enable_bold
  call intellij_dark#highlight('RedBold', s:palette.red, s:palette.none, 'bold')
  call intellij_dark#highlight('OrangeBold', s:palette.orange, s:palette.none, 'bold')
  call intellij_dark#highlight('YellowBold', s:palette.yellow, s:palette.none, 'bold')
  call intellij_dark#highlight('GreenBold', s:palette.green, s:palette.none, 'bold')
  call intellij_dark#highlight('AquaBold', s:palette.aqua, s:palette.none, 'bold')
  call intellij_dark#highlight('BlueBold', s:palette.blue, s:palette.none, 'bold')
  call intellij_dark#highlight('PurpleBold', s:palette.purple, s:palette.none, 'bold')
else
  call intellij_dark#highlight('RedBold', s:palette.red, s:palette.none)
  call intellij_dark#highlight('OrangeBold', s:palette.orange, s:palette.none)
  call intellij_dark#highlight('YellowBold', s:palette.yellow, s:palette.none)
  call intellij_dark#highlight('GreenBold', s:palette.green, s:palette.none)
  call intellij_dark#highlight('AquaBold', s:palette.aqua, s:palette.none)
  call intellij_dark#highlight('BlueBold', s:palette.blue, s:palette.none)
  call intellij_dark#highlight('PurpleBold', s:palette.purple, s:palette.none)
endif
" IntelliJ-specific roles. The italics here are part of the IntelliJ scheme (doc comments, static members,
" constants), so they do not depend on `g:intellij_dark_enable_italic`.
call intellij_dark#highlight('IjAnnotation', s:palette.annotation, s:palette.none)
call intellij_dark#highlight('IjTag', s:palette.tag, s:palette.none)
call intellij_dark#highlight('IjTypeParam', s:palette.type_param, s:palette.none)
call intellij_dark#highlight('IjLink', s:palette.link, s:palette.none, 'underline')
call intellij_dark#highlight('IjDocComment', s:palette.doc, s:palette.none, 'italic')
call intellij_dark#highlight('IjDocTag', s:palette.doc_tag, s:palette.none, 'underline')
call intellij_dark#highlight('IjConstant', s:palette.purple, s:palette.none, 'italic')
call intellij_dark#highlight('IjStatic', s:palette.none, s:palette.none, 'italic')
call intellij_dark#highlight('IjCode', s:palette.fg1, s:palette.bg_code)
call intellij_dark#highlight('IjDeprecated', s:palette.none, s:palette.none, 'strikethrough', s:palette.fg0)
" Icon colours of IntelliJ's own icon set (expui/fileTypes and expui/nodes, dark variants)
call intellij_dark#highlight('IjIconGrey', s:palette.icon_grey, s:palette.none)
call intellij_dark#highlight('IjIconFolder', s:palette.icon_folder, s:palette.none)
call intellij_dark#highlight('IjIconBlue', s:palette.icon_blue, s:palette.none)
call intellij_dark#highlight('IjIconGreen', s:palette.icon_green, s:palette.none)
call intellij_dark#highlight('IjIconOrange', s:palette.icon_orange, s:palette.none)
call intellij_dark#highlight('IjIconPurple', s:palette.icon_purple, s:palette.none)
call intellij_dark#highlight('IjIconRed', s:palette.icon_red, s:palette.none)
call intellij_dark#highlight('IjIconYellow', s:palette.icon_yellow, s:palette.none)
" File status colours of the project view and the commit tool window (FILESTATUS_*)
call intellij_dark#highlight('IjFsAdded', s:palette.fs_added, s:palette.none)
call intellij_dark#highlight('IjFsModified', s:palette.fs_modified, s:palette.none)
call intellij_dark#highlight('IjFsDeleted', s:palette.fs_deleted, s:palette.none)
call intellij_dark#highlight('IjFsUntracked', s:palette.fs_untracked, s:palette.none)
call intellij_dark#highlight('IjFsIgnored', s:palette.fs_ignored, s:palette.none)
call intellij_dark#highlight('IjFsConflict', s:palette.fs_conflict, s:palette.none)
" Selected row of lists, trees and pickers (`selection-bg-active`)
call intellij_dark#highlight('Selection', s:palette.none, s:palette.bg_menu_sel)
if s:configuration.transparent_background || s:configuration.sign_column_background ==# 'none'
  call intellij_dark#highlight('RedSign', s:palette.red, s:palette.none)
  call intellij_dark#highlight('OrangeSign', s:palette.orange, s:palette.none)
  call intellij_dark#highlight('YellowSign', s:palette.yellow, s:palette.none)
  call intellij_dark#highlight('GreenSign', s:palette.green, s:palette.none)
  call intellij_dark#highlight('AquaSign', s:palette.aqua, s:palette.none)
  call intellij_dark#highlight('BlueSign', s:palette.blue, s:palette.none)
  call intellij_dark#highlight('PurpleSign', s:palette.purple, s:palette.none)
else
  call intellij_dark#highlight('RedSign', s:palette.red, s:palette.bg2)
  call intellij_dark#highlight('OrangeSign', s:palette.orange, s:palette.bg2)
  call intellij_dark#highlight('YellowSign', s:palette.yellow, s:palette.bg2)
  call intellij_dark#highlight('GreenSign', s:palette.green, s:palette.bg2)
  call intellij_dark#highlight('AquaSign', s:palette.aqua, s:palette.bg2)
  call intellij_dark#highlight('BlueSign', s:palette.blue, s:palette.bg2)
  call intellij_dark#highlight('PurpleSign', s:palette.purple, s:palette.bg2)
endif
" Gutter change markers (ADDED_LINES_COLOR / MODIFIED_LINES_COLOR / DELETED_LINES_COLOR)
if s:configuration.transparent_background || s:configuration.sign_column_background ==# 'none'
  call intellij_dark#highlight('AddedSign', s:palette.vcs_added, s:palette.none)
  call intellij_dark#highlight('ChangedSign', s:palette.vcs_modified, s:palette.none)
  call intellij_dark#highlight('RemovedSign', s:palette.vcs_deleted, s:palette.none)
else
  call intellij_dark#highlight('AddedSign', s:palette.vcs_added, s:palette.bg2)
  call intellij_dark#highlight('ChangedSign', s:palette.vcs_modified, s:palette.bg2)
  call intellij_dark#highlight('RemovedSign', s:palette.vcs_deleted, s:palette.bg2)
endif
highlight! link Added Green
highlight! link Removed Red
highlight! link Changed Blue
if s:configuration.diagnostic_text_highlight
  call intellij_dark#highlight('ErrorText', s:palette.none, s:palette.bg_visual_red, 'undercurl', s:palette.red)
  call intellij_dark#highlight('WarningText', s:palette.none, s:palette.bg_visual_yellow, 'undercurl', s:palette.yellow)
  call intellij_dark#highlight('InfoText', s:palette.none, s:palette.bg_visual_blue, 'undercurl', s:palette.blue)
  call intellij_dark#highlight('HintText', s:palette.none, s:palette.bg_visual_purple, 'undercurl', s:palette.purple)
else
  call intellij_dark#highlight('ErrorText', s:palette.none, s:palette.none, 'undercurl', s:palette.red)
  call intellij_dark#highlight('WarningText', s:palette.none, s:palette.none, 'undercurl', s:palette.yellow)
  call intellij_dark#highlight('InfoText', s:palette.none, s:palette.none, 'undercurl', s:palette.blue)
  call intellij_dark#highlight('HintText', s:palette.none, s:palette.none, 'undercurl', s:palette.purple)
endif
if s:configuration.diagnostic_line_highlight
  call intellij_dark#highlight('ErrorLine', s:palette.none, s:palette.bg_visual_red)
  call intellij_dark#highlight('WarningLine', s:palette.none, s:palette.bg_visual_yellow)
  call intellij_dark#highlight('InfoLine', s:palette.none, s:palette.bg_visual_blue)
  call intellij_dark#highlight('HintLine', s:palette.none, s:palette.bg_visual_purple)
else
  highlight clear ErrorLine
  highlight clear WarningLine
  highlight clear InfoLine
  highlight clear HintLine
endif
if s:configuration.diagnostic_virtual_text ==# 'grey'
  highlight! link VirtualTextWarning Grey
  highlight! link VirtualTextError Grey
  highlight! link VirtualTextInfo Grey
  highlight! link VirtualTextHint Grey
  highlight! link VirtualTextOk Grey
elseif s:configuration.diagnostic_virtual_text ==# 'colored'
  highlight! link VirtualTextWarning Yellow
  highlight! link VirtualTextError Red
  highlight! link VirtualTextInfo Blue
  highlight! link VirtualTextHint Purple
  highlight! link VirtualTextOk Green
else
  call intellij_dark#highlight('VirtualTextWarning', s:palette.yellow, s:palette.bg_visual_yellow)
  call intellij_dark#highlight('VirtualTextError', s:palette.red, s:palette.bg_visual_red)
  call intellij_dark#highlight('VirtualTextInfo', s:palette.blue, s:palette.bg_visual_blue)
  call intellij_dark#highlight('VirtualTextHint', s:palette.purple, s:palette.bg_visual_purple)
  call intellij_dark#highlight('VirtualTextOk', s:palette.green, s:palette.bg_visual_green)
endif
call intellij_dark#highlight('ErrorFloat', s:palette.red, s:palette.none)
call intellij_dark#highlight('WarningFloat', s:palette.yellow, s:palette.none)
call intellij_dark#highlight('InfoFloat', s:palette.blue, s:palette.none)
call intellij_dark#highlight('HintFloat', s:palette.purple, s:palette.none)
call intellij_dark#highlight('OkFloat', s:palette.green, s:palette.none)
if &diff
  call intellij_dark#highlight('CurrentWord', s:palette.bg0, s:palette.bg_green)
elseif s:configuration.current_word ==# 'grey background'
  call intellij_dark#highlight('CurrentWord', s:palette.none, s:palette.bg_current_word)
elseif s:configuration.current_word ==# 'high contrast background'
  call intellij_dark#highlight('CurrentWord', s:palette.none, s:palette.bg4)
else
  call intellij_dark#highlight('CurrentWord', s:palette.none, s:palette.none, s:configuration.current_word)
endif
if &diff || s:configuration.current_word !=# 'grey background'
  highlight! link CurrentWordWrite CurrentWord
else
  call intellij_dark#highlight('CurrentWordWrite', s:palette.none, s:palette.bg_current_word_write)
endif
if s:configuration.inlay_hints_background ==# 'none'
  call intellij_dark#highlight('InlayHints', s:palette.grey1, s:palette.none)
else
  if &background ==# 'dark'
    call intellij_dark#highlight('InlayHints', s:palette.grey1, s:palette.bg4)
  else
    call intellij_dark#highlight('InlayHints', s:palette.grey1, s:palette.bg_dim)
  endif
endif
" Define a color for each LSP item kind to create highlights for nvim-cmp, aerial.nvim, nvim-navic and coc.nvim
" LSP item kinds, in the colours of IntelliJ's node icons (class blue, interface green, method red, field orange)
let g:intellij_dark_lsp_kind_color = [
      \ ["Array", "IjIconOrange"],
      \ ["Boolean", "IjIconOrange"],
      \ ["Class", "IjIconBlue"],
      \ ["Color", "IjIconPurple"],
      \ ["Constant", "IjIconOrange"],
      \ ["Constructor", "IjIconRed"],
      \ ["Default", "IjIconGrey"],
      \ ["Enum", "IjIconPurple"],
      \ ["EnumMember", "IjIconOrange"],
      \ ["Event", "IjIconYellow"],
      \ ["Field", "IjIconOrange"],
      \ ["File", "IjIconGrey"],
      \ ["Folder", "IjIconFolder"],
      \ ["Function", "IjIconRed"],
      \ ["Interface", "IjIconGreen"],
      \ ["Key", "IjIconPurple"],
      \ ["Keyword", "Orange"],
      \ ["Method", "IjIconRed"],
      \ ["Module", "IjIconBlue"],
      \ ["Namespace", "IjIconGrey"],
      \ ["Null", "IjIconOrange"],
      \ ["Number", "IjIconOrange"],
      \ ["Object", "IjIconOrange"],
      \ ["Operator", "IjIconGrey"],
      \ ["Package", "IjIconGrey"],
      \ ["Property", "IjIconPurple"],
      \ ["Reference", "IjIconGrey"],
      \ ["Snippet", "IjIconGreen"],
      \ ["String", "IjIconGreen"],
      \ ["Struct", "IjIconBlue"],
      \ ["Text", "IjIconGrey"],
      \ ["TypeParameter", "IjIconBlue"],
      \ ["Unit", "IjIconGrey"],
      \ ["Value", "IjIconOrange"],
      \ ["Variable", "IjIconOrange"],
      \ ]
" }}}
" }}}
" Terminal: {{{
if ((has('termguicolors') && &termguicolors) || has('gui_running')) && !s:configuration.disable_terminal_colors
  " Definition: IntelliJ's terminal palette (BLOCK_TERMINAL_* of the `Darcula` parent scheme)
  let s:terminal = ['#1e1f22', '#f27481', '#6bcc62', '#e0ce70', '#5594fa', '#c092fa', '#47ccbd', '#ced0d6',
        \ '#4e5157', '#ff6b7a', '#67ff59', '#ffec1a', '#3399ff', '#d970ff', '#40ffe9', '#ffffff']
  " Implementation: {{{
  if !has('nvim')
    let g:terminal_ansi_colors = copy(s:terminal)
  else
    for s:index in range(16)
      let g:terminal_color_{s:index} = s:terminal[s:index]
    endfor
  endif
  " }}}
endif
" }}}
" Plugins: {{{
" nvim-treesitter/nvim-treesitter {{{
call intellij_dark#highlight('TSStrong', s:palette.none, s:palette.none, 'bold')
call intellij_dark#highlight('TSEmphasis', s:palette.none, s:palette.none, 'italic')
call intellij_dark#highlight('TSUnderline', s:palette.none, s:palette.none, 'underline')
call intellij_dark#highlight('TSNote', s:palette.bg0, s:palette.green, 'bold')
call intellij_dark#highlight('TSWarning', s:palette.bg0, s:palette.yellow, 'bold')
call intellij_dark#highlight('TSDanger', s:palette.bg0, s:palette.red, 'bold')
highlight! link TSAnnotation IjAnnotation
highlight! link TSAttribute IjAnnotation
highlight! link TSBoolean Orange
highlight! link TSCharacter Green
highlight! link TSCharacterSpecial SpecialChar
highlight! link TSComment Comment
highlight! link TSConditional Orange
highlight! link TSConstBuiltin Orange
highlight! link TSConstMacro IjConstant
highlight! link TSConstant IjConstant
highlight! link TSConstructor Fg
highlight! link TSDebug Debug
highlight! link TSDefine Define
highlight! link TSEnvironment Macro
highlight! link TSEnvironmentName Type
highlight! link TSError Error
highlight! link TSException Orange
highlight! link TSField Purple
highlight! link TSFloat Aqua
highlight! link TSFuncBuiltin Fg
highlight! link TSFuncMacro IjAnnotation
highlight! link TSFunction Function
highlight! link TSFunctionCall Fg
highlight! link TSInclude Orange
highlight! link TSKeyword Orange
highlight! link TSKeywordFunction Orange
highlight! link TSKeywordOperator Orange
highlight! link TSKeywordReturn Orange
highlight! link TSLabel Aqua
highlight! link TSLiteral String
highlight! link TSMath Blue
highlight! link TSMethod Function
highlight! link TSMethodCall Fg
highlight! link TSNamespace Fg
highlight! link TSNone Fg
highlight! link TSNumber Aqua
highlight! link TSOperator Fg
highlight! link TSParameter Fg
highlight! link TSParameterReference Fg
highlight! link TSPreProc PreProc
highlight! link TSProperty Purple
highlight! link TSPunctBracket Fg
highlight! link TSPunctDelimiter Fg
highlight! link TSPunctSpecial Orange
highlight! link TSRepeat Orange
highlight! link TSStorageClass Orange
highlight! link TSStorageClassLifetime Orange
highlight! link TSStrike Grey
highlight! link TSString Green
highlight! link TSStringEscape Orange
highlight! link TSStringRegex Aqua
highlight! link TSStringSpecial SpecialChar
highlight! link TSSymbol Fg
highlight! link TSTag IjTag
highlight! link TSTagAttribute Fg
highlight! link TSTagDelimiter IjTag
highlight! link TSText Fg
highlight! link TSTextReference IjLink
highlight! link TSTitle Title
highlight! link TSTodo Todo
highlight! link TSType Fg
highlight! link TSTypeBuiltin Orange
highlight! link TSTypeDefinition Fg
highlight! link TSTypeQualifier Orange
call intellij_dark#highlight('TSURI', s:palette.link, s:palette.none, 'underline')
highlight! link TSVariable Fg
highlight! link TSVariableBuiltin Orange
if has('nvim-0.8')
  highlight! link @annotation TSAnnotation
  highlight! link @attribute TSAttribute
  highlight! link @boolean TSBoolean
  highlight! link @character TSCharacter
  highlight! link @character.special TSCharacterSpecial
  highlight! link @comment TSComment
  highlight! link @comment.error TSDanger
  highlight! link @comment.note TSNote
  highlight! link @comment.todo TSTodo
  highlight! link @comment.warning TSWarning
  highlight! link @conceal Grey
  highlight! link @conditional TSConditional
  highlight! link @constant TSConstant
  highlight! link @constant.builtin TSConstBuiltin
  highlight! link @constant.macro TSConstMacro
  highlight! link @constructor TSConstructor
  highlight! link @debug TSDebug
  highlight! link @define TSDefine
  highlight! link @diff.delta diffChanged
  highlight! link @diff.minus diffRemoved
  highlight! link @diff.plus diffAdded
  highlight! link @error TSError " This has been removed from nvim-treesitter
  highlight! link @exception TSException
  highlight! link @field TSField
  highlight! link @float TSFloat
  highlight! link @function TSFunction
  highlight! link @function.builtin TSFuncBuiltin
  highlight! link @function.call TSFunctionCall
  highlight! link @function.macro TSFuncMacro
  highlight! link @function.method TSMethod
  highlight! link @function.method.call TSMethodCall
  highlight! link @include TSInclude
  highlight! link @keyword TSKeyword
  highlight! link @keyword.conditional TSConditional
  highlight! link @keyword.debug TSDebug
  highlight! link @keyword.directive TSPreProc
  highlight! link @keyword.directive.define TSDefine
  highlight! link @keyword.exception TSException
  highlight! link @keyword.function TSKeywordFunction
  highlight! link @keyword.import TSInclude
  highlight! link @keyword.operator TSKeywordOperator
  highlight! link @keyword.repeat TSRepeat
  highlight! link @keyword.return TSKeywordReturn
  highlight! link @keyword.storage TSStorageClass
  highlight! link @label TSLabel
  highlight! link @markup.emphasis TSEmphasis
  highlight! link @markup.environment TSEnvironment
  highlight! link @markup.environment.name TSEnvironmentName
  highlight! link @markup.heading TSTitle
  highlight! link @markup.link TSTextReference
  highlight! link @markup.link.label TSStringSpecial
  highlight! link @markup.link.url TSURI
  highlight! link @markup.list TSPunctSpecial
  highlight! link @markup.list.checked Green
  highlight! link @markup.list.unchecked Ignore
  highlight! link @markup.math TSMath
  highlight! link @markup.note TSNote
  highlight! link @markup.quote Grey
  highlight! link @markup.raw TSLiteral
  highlight! link @markup.strike TSStrike
  highlight! link @markup.strong TSStrong
  highlight! link @markup.underline TSUnderline
  highlight! link @math TSMath
  highlight! link @method TSMethod
  highlight! link @method.call TSMethodCall
  highlight! link @module TSNamespace
  highlight! link @namespace TSNamespace
  highlight! link @none TSNone
  highlight! link @number TSNumber
  highlight! link @number.float TSFloat
  highlight! link @operator TSOperator
  highlight! link @parameter TSParameter
  highlight! link @parameter.reference TSParameterReference
  highlight! link @preproc TSPreProc
  highlight! link @property TSProperty
  highlight! link @punctuation.bracket TSPunctBracket
  highlight! link @punctuation.delimiter TSPunctDelimiter
  highlight! link @punctuation.special TSPunctSpecial
  highlight! link @repeat TSRepeat
  highlight! link @storageclass TSStorageClass
  highlight! link @storageclass.lifetime TSStorageClassLifetime
  highlight! link @strike TSStrike
  highlight! link @string TSString
  highlight! link @string.escape TSStringEscape
  highlight! link @string.regex TSStringRegex
  highlight! link @string.regexp TSStringRegex
  highlight! link @string.special TSStringSpecial
  highlight! link @string.special.symbol TSSymbol
  highlight! link @string.special.uri TSURI
  highlight! link @symbol TSSymbol
  highlight! link @tag TSTag
  highlight! link @tag.attribute TSTagAttribute
  highlight! link @tag.delimiter TSTagDelimiter
  highlight! link @text TSText
  highlight! link @text.danger TSDanger
  highlight! link @text.diff.add diffAdded
  highlight! link @text.diff.delete diffRemoved
  highlight! link @text.emphasis TSEmphasis
  highlight! link @text.environment TSEnvironment
  highlight! link @text.environment.name TSEnvironmentName
  highlight! link @text.literal TSLiteral
  highlight! link @text.math TSMath
  highlight! link @text.note TSNote
  highlight! link @text.reference TSTextReference
  highlight! link @text.strike TSStrike
  highlight! link @text.strong TSStrong
  highlight! link @text.title TSTitle
  highlight! link @text.todo TSTodo
  highlight! link @text.todo.checked Green
  highlight! link @text.todo.unchecked Ignore
  highlight! link @text.underline TSUnderline
  highlight! link @text.uri TSURI
  highlight! link @text.warning TSWarning
  highlight! link @todo TSTodo
  highlight! link @type TSType
  highlight! link @type.builtin TSTypeBuiltin
  highlight! link @type.definition TSTypeDefinition
  highlight! link @type.qualifier TSTypeQualifier
  highlight! link @uri TSURI
  highlight! link @variable TSVariable
  highlight! link @variable.builtin TSVariableBuiltin
  highlight! link @variable.member TSField
  highlight! link @variable.parameter TSParameter
  highlight! link @comment.documentation IjDocComment
  highlight! link @string.documentation IjDocComment
  highlight! link @markup.raw IjCode
  highlight! link @markup.raw.block Fg
  highlight! link @markup.link.label IjLink
  highlight! link @string.special.url IjLink
  highlight! link @type.parameter IjTypeParam
  highlight! link @constructor.lua Fg
  " Keys of configuration files are keywords in IntelliJ (YAML, TOML, .properties); JSON keys are fields.
  highlight! link @property.yaml Orange
  highlight! link @property.toml Orange
  highlight! link @property.properties Orange
endif
if has('nvim-0.9')
  " Semantic tokens sit above treesitter. Kinds IntelliJ leaves on the editor foreground are cleared, so the
  " treesitter colour underneath stays (declaration blue vs. plain call, keyword `this`, constants, ...).
  for s:kind in ['class', 'enum', 'interface', 'struct', 'type', 'record', 'variable', 'parameter', 'namespace',
        \ 'method', 'function', 'comment', 'event', 'annotationMember']
    call nvim_set_hl(0, '@lsp.type.' . s:kind, {})
  endfor
  highlight! link @lsp.type.annotation IjAnnotation
  highlight! link @lsp.type.decorator IjAnnotation
  highlight! link @lsp.type.macro IjAnnotation
  highlight! link @lsp.type.enumMember IjConstant
  highlight! link @lsp.type.events TSLabel
  highlight! link @lsp.type.keyword TSKeyword
  highlight! link @lsp.type.modifier TSTypeQualifier
  highlight! link @lsp.type.number TSNumber
  highlight! link @lsp.type.operator TSOperator
  highlight! link @lsp.type.property TSProperty
  highlight! link @lsp.type.regexp TSStringRegex
  highlight! link @lsp.type.string TSString
  highlight! link @lsp.type.typeParameter IjTypeParam
  " Declarations are blue, calls stay plain; static members are italic (jdtls reports both modifiers).
  highlight! link @lsp.typemod.method.declaration Function
  highlight! link @lsp.typemod.method.definition Function
  highlight! link @lsp.typemod.function.declaration Function
  highlight! link @lsp.typemod.function.definition Function
  highlight! link @lsp.typemod.method.static IjStatic
  highlight! link @lsp.typemod.function.static IjStatic
  highlight! link @lsp.typemod.property.static IjConstant
  highlight! link @lsp.mod.deprecated IjDeprecated
  call intellij_dark#highlight('DiagnosticUnnecessary', s:palette.grey0, s:palette.none)
  call intellij_dark#highlight('DiagnosticDeprecated', s:palette.none, s:palette.none, 'strikethrough', s:palette.fg0)
endif
highlight! link TSModuleInfoGood Green
highlight! link TSModuleInfoBad Red
" }}}
" nvim-treesitter/nvim-treesitter-context {{{
call intellij_dark#highlight('TreesitterContext', s:palette.fg1, s:palette.bg2)
if s:configuration.dim_inactive_windows && !s:configuration.transparent_background && s:configuration.sign_column_background !=# 'linenr'
  if s:configuration.ui_contrast ==# 'low'
    call intellij_dark#highlight('TreesitterContextLineNumber', s:palette.bg5, s:palette.bg0)
  else
    call intellij_dark#highlight('TreesitterContextLineNumber', s:palette.grey0, s:palette.bg0)
  endif
endif
" }}}
" github/copilot.vim {{{
highlight! link CopilotSuggestion Grey
" }}}
" neoclide/coc.nvim {{{
call intellij_dark#highlight('CocHoverRange', s:palette.none, s:palette.none, 'bold,underline')
call intellij_dark#highlight('CocSearch', s:palette.green, s:palette.none, 'bold')
call intellij_dark#highlight('CocPumSearch', s:palette.green, s:palette.none, 'bold')
call intellij_dark#highlight('CocMarkdownHeader', s:palette.orange, s:palette.none, 'bold')
call intellij_dark#highlight('CocMarkdownLink', s:palette.green, s:palette.none, 'underline')
highlight! link CocMarkdownCode Green
highlight! link CocPumShortcut Grey
highlight! link CocPumVirtualText Grey
highlight! link CocPumMenu Pmenu
highlight! link CocMenuSel PmenuSel
highlight! link CocDisabled Grey
highlight! link CocSnippetVisual DiffAdd
highlight! link CocInlayHint InlayHints
highlight! link CocNotificationProgress Green
highlight! link CocNotificationButton PmenuSel
highlight! link CocSemClass TSType
highlight! link CocSemEnum TSType
highlight! link CocSemInterface TSType
highlight! link CocSemStruct TSType
highlight! link CocSemTypeParameter TSType
highlight! link CocSemVariable TSVariable
highlight! link CocSemEnumMember TSProperty
highlight! link CocSemEvent TSLabel
highlight! link CocSemModifier TSOperator
highlight! link CocErrorFloat ErrorFloat
highlight! link CocWarningFloat WarningFloat
highlight! link CocInfoFloat InfoFloat
highlight! link CocHintFloat HintFloat
highlight! link CocFloating NormalFloat
highlight! link CocFloatDividingLine Grey
highlight! link CocErrorHighlight ErrorText
highlight! link CocWarningHighlight WarningText
highlight! link CocInfoHighlight InfoText
highlight! link CocHintHighlight HintText
highlight! link CocHighlightText CurrentWord
highlight! link CocHoverRange CurrentWord
highlight! link CocErrorSign RedSign
highlight! link CocWarningSign YellowSign
highlight! link CocInfoSign BlueSign
highlight! link CocHintSign PurpleSign
highlight! link CocWarningVirtualText VirtualTextWarning
highlight! link CocErrorVirtualText VirtualTextError
highlight! link CocInfoVirtualText VirtualTextInfo
highlight! link CocHintVirtualText VirtualTextHint
highlight! link CocErrorLine ErrorLine
highlight! link CocWarningLine WarningLine
highlight! link CocInfoLine InfoLine
highlight! link CocHintLine HintLine
highlight! link CocCodeLens Grey
highlight! link CocFadeOut Grey
highlight! link CocStrikeThrough Grey
highlight! link CocListMode StatusLine
highlight! link CocListPath StatusLine
highlight! link CocSelectedText Orange
highlight! link CocListsLine Fg
highlight! link CocListsDesc Grey
highlight! link HighlightedyankRegion Visual
highlight! link CocGitAddedSign GreenSign
highlight! link CocGitChangeRemovedSign PurpleSign
highlight! link CocGitChangedSign BlueSign
highlight! link CocGitRemovedSign RedSign
highlight! link CocGitTopRemovedSign RedSign
highlight! link CocInlineVirtualText Grey
" }}}
" prabirshrestha/vim-lsp {{{
highlight! link LspErrorVirtualText VirtualTextError
highlight! link LspWarningVirtualText VirtualTextWarning
highlight! link LspInformationVirtualText VirtualTextInfo
highlight! link LspHintVirtualText VirtualTextHint
highlight! link LspErrorHighlight ErrorText
highlight! link LspWarningHighlight WarningText
highlight! link LspInformationHighlight InfoText
highlight! link LspHintHighlight HintText
highlight! link lspReference CurrentWord
highlight! link lspInlayHintsType InlayHints
highlight! link lspInlayHintsParameter InlayHints
highlight! link LspSemanticType TSType
highlight! link LspSemanticClass TSType
highlight! link LspSemanticEnum TSType
highlight! link LspSemanticInterface TSType
highlight! link LspSemanticStruct TSType
highlight! link LspSemanticTypeParameter TSType
highlight! link LspSemanticParameter TSParameter
highlight! link LspSemanticVariable TSVariable
highlight! link LspSemanticProperty TSProperty
highlight! link LspSemanticEnumMember TSProperty
highlight! link LspSemanticEvents TSLabel
highlight! link LspSemanticFunction TSFunction
highlight! link LspSemanticMethod TSMethod
highlight! link LspSemanticKeyword TSKeyword
highlight! link LspSemanticModifier TSOperator
highlight! link LspSemanticComment TSComment
highlight! link LspSemanticString TSString
highlight! link LspSemanticNumber TSNumber
highlight! link LspSemanticRegexp TSStringRegex
highlight! link LspSemanticOperator TSOperator
" }}}
" yegappan/lsp {{{
highlight! link LspDiagInlineError ErrorText
highlight! link LspDiagInlineWarning WarningText
highlight! link LspDiagInlineInfo InfoText
highlight! link LspDiagInlineHint HintText
highlight! link LspDiagSignErrorText RedSign
highlight! link LspDiagSignWarningText YellowSign
highlight! link LspDiagSignInfoText BlueSign
highlight! link LspDiagSignHintText PurpleSign
highlight! link LspDiagVirtualTextError VirtualTextError
highlight! link LspDiagVirtualTextWarning VirtualTextWarning
highlight! link LspDiagVirtualTextInfo VirtualTextInfo
highlight! link LspDiagVirtualTextHint VirtualTextHint
highlight! link LspInlayHintsParam InlayHints
highlight! link LspSigActiveParameter DiffAdd
" }}}
" ycm-core/YouCompleteMe {{{
highlight! link YcmErrorSign RedSign
highlight! link YcmWarningSign YellowSign
highlight! link YcmErrorLine ErrorLine
highlight! link YcmWarningLine WarningLine
highlight! link YcmErrorSection ErrorText
highlight! link YcmWarningSection WarningText
highlight! link YcmInlayHint InlayHints
highlight! link YcmErrorText VirtualTextError
highlight! link YcmWarningText VirtualTextWarning
if !has('nvim') && has('textprop') && !exists('g:YCM_HIGHLIGHT_GROUP')
  let g:YCM_HIGHLIGHT_GROUP = {
        \ 'typeParameter': 'TSType',
        \ 'parameter': 'TSParameter',
        \ 'variable': 'TSVariable',
        \ 'property': 'TSProperty',
        \ 'enumMember': 'TSVariableBuiltin',
        \ 'event': 'TSLabel',
        \ 'member': 'TSVariable',
        \ 'method': 'TSMethod',
        \ 'class': 'TSType',
        \ 'namespace': 'TSNamespace',
        \ }
  for tokenType in keys( g:YCM_HIGHLIGHT_GROUP )
    try
      call prop_type_add( 'YCM_HL_' . tokenType,
            \ { 'highlight': g:YCM_HIGHLIGHT_GROUP[ tokenType ] } )
    catch
    endtry
  endfor
endif
" }}}
" dense-analysis/ale {{{
highlight! link ALEError ErrorText
highlight! link ALEWarning WarningText
highlight! link ALEInfo InfoText
highlight! link ALEErrorSign RedSign
highlight! link ALEWarningSign YellowSign
highlight! link ALEInfoSign BlueSign
highlight! link ALEErrorLine ErrorLine
highlight! link ALEWarningLine WarningLine
highlight! link ALEInfoLine InfoLine
highlight! link ALEVirtualTextError VirtualTextError
highlight! link ALEVirtualTextWarning VirtualTextWarning
highlight! link ALEVirtualTextInfo VirtualTextInfo
highlight! link ALEVirtualTextStyleError VirtualTextHint
highlight! link ALEVirtualTextStyleWarning VirtualTextHint
" }}}
" neomake/neomake {{{
highlight! link NeomakeError ErrorText
highlight! link NeomakeWarning WarningText
highlight! link NeomakeInfo InfoText
highlight! link NeomakeMessage HintText
highlight! link NeomakeErrorSign RedSign
highlight! link NeomakeWarningSign YellowSign
highlight! link NeomakeInfoSign BlueSign
highlight! link NeomakeMessageSign AquaSign
highlight! link NeomakeVirtualtextError VirtualTextError
highlight! link NeomakeVirtualtextWarning VirtualTextWarning
highlight! link NeomakeVirtualtextInfo VirtualTextInfo
highlight! link NeomakeVirtualtextMessag VirtualTextHint
" }}}
" vim-syntastic/syntastic {{{
highlight! link SyntasticError ErrorText
highlight! link SyntasticWarning WarningText
highlight! link SyntasticErrorSign RedSign
highlight! link SyntasticWarningSign YellowSign
highlight! link SyntasticErrorLine ErrorLine
highlight! link SyntasticWarningLine WarningLine
" }}}
" Yggdroot/LeaderF {{{
if !exists('g:Lf_StlColorscheme')
  let g:Lf_StlColorscheme = 'intellij_dark'
endif
if !exists('g:Lf_PopupColorscheme')
  let g:Lf_PopupColorscheme = 'intellij_dark'
endif
call intellij_dark#highlight('Lf_hl_match', s:palette.green, s:palette.none, 'bold')
call intellij_dark#highlight('Lf_hl_match0', s:palette.green, s:palette.none, 'bold')
call intellij_dark#highlight('Lf_hl_match1', s:palette.aqua, s:palette.none, 'bold')
call intellij_dark#highlight('Lf_hl_match2', s:palette.blue, s:palette.none, 'bold')
call intellij_dark#highlight('Lf_hl_match3', s:palette.purple, s:palette.none, 'bold')
call intellij_dark#highlight('Lf_hl_match4', s:palette.orange, s:palette.none, 'bold')
call intellij_dark#highlight('Lf_hl_matchRefine', s:palette.red, s:palette.none, 'bold')
call intellij_dark#highlight('Lf_hl_popup_normalMode', s:palette.bg0, s:palette.grey2, 'bold')
call intellij_dark#highlight('Lf_hl_popup_inputMode', s:palette.bg0, s:palette.grey2, 'bold')
call intellij_dark#highlight('Lf_hl_popup_category', s:palette.bg0, s:palette.grey1)
call intellij_dark#highlight('Lf_hl_popup_nameOnlyMode', s:palette.fg1, s:palette.bg_statusline3)
call intellij_dark#highlight('Lf_hl_popup_fullPathMode', s:palette.fg1, s:palette.bg_statusline3)
call intellij_dark#highlight('Lf_hl_popup_fuzzyMode', s:palette.bg0, s:palette.grey0)
call intellij_dark#highlight('Lf_hl_popup_regexMode', s:palette.fg1, s:palette.bg_statusline3)
call intellij_dark#highlight('Lf_hl_popup_lineInfo', s:palette.bg0, s:palette.green)
call intellij_dark#highlight('Lf_hl_popup_total', s:palette.bg0, s:palette.yellow)
call intellij_dark#highlight('Lf_hl_popup_cursor', s:palette.bg0, s:palette.green)
call intellij_dark#highlight('Lf_hl_popup_inputText', s:palette.green, s:palette.bg3)
call intellij_dark#highlight('Lf_hl_cursorline', s:palette.fg1, s:palette.none)
highlight! link Lf_hl_selection DiffAdd
highlight! link Lf_hl_rgHighlight Visual
highlight! link Lf_hl_gtagsHighlight Visual
highlight! link Lf_hl_popup_window Pmenu
highlight! link Lf_hl_popup_prompt Orange
highlight! link Lf_hl_popup_cwd Pmenu
highlight! link Lf_hl_popup_blank Lf_hl_popup_window
highlight! link Lf_hl_popup_spin Purple
" }}}
" liuchengxu/vim-clap {{{
call intellij_dark#highlight('ClapSelected', s:palette.red, s:palette.none, 'bold')
call intellij_dark#highlight('ClapCurrentSelection', s:palette.none, s:palette.bg1, 'bold')
call intellij_dark#highlight('ClapSpinner', s:palette.orange, s:palette.bg3, 'bold')
call intellij_dark#highlight('ClapBlines', s:palette.fg1, s:palette.none)
call intellij_dark#highlight('ClapProviderId', s:palette.fg1, s:palette.none, 'bold')
call intellij_dark#highlight('ClapMatches1', s:palette.red, s:palette.none, 'bold')
call intellij_dark#highlight('ClapMatches2', s:palette.orange, s:palette.none, 'bold')
call intellij_dark#highlight('ClapMatches3', s:palette.yellow, s:palette.none, 'bold')
call intellij_dark#highlight('ClapMatches4', s:palette.aqua, s:palette.none, 'bold')
call intellij_dark#highlight('ClapMatches5', s:palette.blue, s:palette.none, 'bold')
call intellij_dark#highlight('ClapMatches6', s:palette.purple, s:palette.none, 'bold')
call intellij_dark#highlight('ClapFuzzyMatches', s:palette.green, s:palette.none, 'bold')
call intellij_dark#highlight('ClapNoMatchesFound', s:palette.red, s:palette.none, 'bold')
highlight! link ClapInput Pmenu
highlight! link ClapDisplay Pmenu
highlight! link ClapPreview Pmenu
highlight! link ClapFuzzyMatches1 ClapFuzzyMatches
highlight! link ClapFuzzyMatches2 ClapFuzzyMatches
highlight! link ClapFuzzyMatches3 ClapFuzzyMatches
highlight! link ClapFuzzyMatches4 ClapFuzzyMatches
highlight! link ClapFuzzyMatches5 ClapFuzzyMatches
highlight! link ClapFuzzyMatches6 ClapFuzzyMatches
highlight! link ClapFuzzyMatches7 ClapFuzzyMatches
highlight! link ClapFuzzyMatches8 ClapFuzzyMatches
highlight! link ClapFuzzyMatches9 ClapFuzzyMatches
highlight! link ClapFuzzyMatches10 ClapFuzzyMatches
highlight! link ClapFuzzyMatches11 ClapFuzzyMatches
highlight! link ClapFuzzyMatches12 ClapFuzzyMatches
highlight! link ClapBlinesLineNr Grey
highlight! link ClapProviderColon ClapBlines
highlight! link ClapProviderAbout ClapBlines
highlight! link ClapFile Fg
highlight! link ClapSearchText ClapFuzzyMatches
" }}}
" junegunn/fzf.vim {{{
let g:fzf_colors = {
      \ 'fg':      ['fg', 'Normal'],
      \ 'bg':      ['bg', 'Normal'],
      \ 'hl':      ['fg', 'Green'],
      \ 'fg+':     ['fg', 'CursorLine', 'CursorColumn', 'Normal'],
      \ 'bg+':     ['bg', 'CursorLine', 'CursorColumn'],
      \ 'hl+':     ['fg', 'Aqua'],
      \ 'info':    ['fg', 'Aqua'],
      \ 'border':  ['fg', 'Grey'],
      \ 'prompt':  ['fg', 'Orange'],
      \ 'pointer': ['fg', 'Blue'],
      \ 'marker':  ['fg', 'Yellow'],
      \ 'spinner': ['fg', 'Yellow'],
      \ 'header':  ['fg', 'Grey']
      \ }
" }}}
" Shougo/denite.nvim {{{
call intellij_dark#highlight('deniteMatchedChar', s:palette.green, s:palette.none, 'bold')
call intellij_dark#highlight('deniteMatchedRange', s:palette.green, s:palette.none, 'bold,underline')
call intellij_dark#highlight('deniteInput', s:palette.green, s:palette.bg4, 'bold')
call intellij_dark#highlight('deniteStatusLineNumber', s:palette.purple, s:palette.bg4)
call intellij_dark#highlight('deniteStatusLinePath', s:palette.fg0, s:palette.bg4)
highlight! link deniteSelectedLin Green
" }}}
" kien/ctrlp.vim {{{
call intellij_dark#highlight('CtrlPMatch', s:palette.green, s:palette.none, 'bold')
call intellij_dark#highlight('CtrlPPrtBase', s:palette.bg4, s:palette.none)
call intellij_dark#highlight('CtrlPLinePre', s:palette.bg4, s:palette.none)
call intellij_dark#highlight('CtrlPMode1', s:palette.blue, s:palette.bg4, 'bold')
call intellij_dark#highlight('CtrlPMode2', s:palette.bg0, s:palette.blue, 'bold')
call intellij_dark#highlight('CtrlPStats', s:palette.grey2, s:palette.bg4, 'bold')
highlight! link CtrlPNoEntries Red
highlight! link CtrlPPrtCursor Blue
" }}}
" airblade/vim-gitgutter {{{
highlight! link GitGutterAdd GreenSign
highlight! link GitGutterChange BlueSign
highlight! link GitGutterDelete RedSign
highlight! link GitGutterChangeDelete PurpleSign
highlight! link GitGutterAddLine DiffAdd
highlight! link GitGutterChangeLine DiffChange
highlight! link GitGutterDeleteLine DiffDelete
highlight! link GitGutterChangeDeleteLine DiffChange
highlight! link GitGutterAddLineNr Green
highlight! link GitGutterChangeLineNr Blue
highlight! link GitGutterDeleteLineNr Red
highlight! link GitGutterChangeDeleteLineNr Purple
" }}}
" mhinz/vim-signify {{{
highlight! link SignifySignAdd GreenSign
highlight! link SignifySignChange BlueSign
highlight! link SignifySignDelete RedSign
highlight! link SignifySignChangeDelete PurpleSign
highlight! link SignifyLineAdd DiffAdd
highlight! link SignifyLineChange DiffChange
highlight! link SignifyLineChangeDelete DiffChange
highlight! link SignifyLineDelete DiffDelete
" }}}
" andymass/vim-matchup {{{
call intellij_dark#highlight('MatchParenCur', s:palette.none, s:palette.none, 'bold')
call intellij_dark#highlight('MatchWord', s:palette.none, s:palette.none, 'underline')
call intellij_dark#highlight('MatchWordCur', s:palette.none, s:palette.none, 'underline')
" }}}
" easymotion/vim-easymotion {{{
highlight! link EasyMotionTarget Search
highlight! link EasyMotionShade Grey
" }}}
" justinmk/vim-sneak {{{
call intellij_dark#highlight('SneakLabelMask', s:palette.bg_green, s:palette.bg_green)
highlight! link Sneak Search
highlight! link SneakLabel Search
highlight! link SneakScope DiffText
" }}}
" rhysd/clever-f.vim {{{
highlight! link CleverFDefaultLabel Search
" }}}
" terryma/vim-multiple-cursors {{{
highlight! link multiple_cursors_cursor Cursor
highlight! link multiple_cursors_visual Visual
" }}}
" mg979/vim-visual-multi {{{
call intellij_dark#highlight('VMCursor', s:palette.blue, s:palette.bg5)
let g:VM_Mono_hl = 'VMCursor'
let g:VM_Extend_hl = 'Visual'
let g:VM_Cursor_hl = 'VMCursor'
let g:VM_Insert_hl = 'VMCursor'
" }}}
" dominikduda/vim_current_word {{{
highlight! link CurrentWordTwins CurrentWord
" }}}
" RRethy/vim-illuminate {{{
highlight! link illuminatedWord CurrentWord
highlight! link IlluminatedWordText CurrentWord
highlight! link IlluminatedWordRead CurrentWord
highlight! link IlluminatedWordWrite CurrentWord
" }}}
" itchyny/vim-cursorword {{{
highlight! link CursorWord0 CurrentWord
highlight! link CursorWord1 CurrentWord
" }}}
" Yggdroot/indentLine {{{
if s:configuration.ui_contrast ==# 'low'
  let g:indentLine_color_gui = s:palette.bg5[0]
  let g:indentLine_color_term = s:palette.bg5[1]
else
  let g:indentLine_color_gui = s:palette.grey0[0]
  let g:indentLine_color_term = s:palette.grey0[1]
endif
" }}}
" nathanaelkane/vim-indent-guides {{{
if get(g:, 'indent_guides_auto_colors', 1) == 0
  call intellij_dark#highlight('IndentGuidesOdd', s:palette.bg0, s:palette.bg2)
  call intellij_dark#highlight('IndentGuidesEven', s:palette.bg0, s:palette.bg3)
endif
" }}}
" thiagoalessio/rainbow_levels.vim {{{
highlight! link RainbowLevel0 Red
highlight! link RainbowLevel1 Orange
highlight! link RainbowLevel2 Yellow
highlight! link RainbowLevel3 Green
highlight! link RainbowLevel4 Aqua
highlight! link RainbowLevel5 Blue
highlight! link RainbowLevel6 Purple
highlight! link RainbowLevel7 Yellow
highlight! link RainbowLevel8 Green
" }}}
" HiPhish/rainbow-delimiters.nvim {{{
highlight! link RainbowDelimiterRed Red
highlight! link RainbowDelimiterYellow Yellow
highlight! link RainbowDelimiterBlue Blue
highlight! link RainbowDelimiterOrange Orange
highlight! link RainbowDelimiterGreen Green
highlight! link RainbowDelimiterViolet Purple
highlight! link RainbowDelimiterCyan Aqua
" }}}
" luochen1990/rainbow {{{
if !exists('g:rbpt_colorpairs')
  let g:rbpt_colorpairs = [['blue', s:palette.blue[0]], ['magenta', s:palette.purple[0]],
        \ ['red', s:palette.red[0]], ['166', s:palette.orange[0]]]
endif

let g:rainbow_guifgs = [ s:palette.orange[0], s:palette.red[0], s:palette.purple[0], s:palette.blue[0] ]
let g:rainbow_ctermfgs = [ '166', 'red', 'magenta', 'blue' ]

if !exists('g:rainbow_conf')
  let g:rainbow_conf = {}
endif
if !has_key(g:rainbow_conf, 'guifgs')
  let g:rainbow_conf['guifgs'] = g:rainbow_guifgs
endif
if !has_key(g:rainbow_conf, 'ctermfgs')
  let g:rainbow_conf['ctermfgs'] = g:rainbow_ctermfgs
endif

let g:niji_dark_colours = g:rbpt_colorpairs
let g:niji_light_colours = g:rbpt_colorpairs
" }}}
" kshenoy/vim-signature {{{
highlight! link SignatureMarkText BlueSign
highlight! link SignatureMarkerText PurpleSign
" }}}
" ap/vim-buftabline {{{
highlight! link BufTabLineCurrent TabLineSel
highlight! link BufTabLineActive TabLine
highlight! link BufTabLineHidden TabLineFill
highlight! link BufTabLineFill TabLineFill
" }}}
" liuchengxu/vim-which-key {{{
highlight! link WhichKey Red
highlight! link WhichKeySeperator Green
highlight! link WhichKeyGroup Yellow
highlight! link WhichKeyDesc Blue
" }}}
" junegunn/limelight.vim {{{
let g:limelight_conceal_ctermfg = s:palette.grey0[1]
let g:limelight_conceal_guifg = s:palette.grey0[0]
" }}}
" unblevable/quick-scope {{{
call intellij_dark#highlight('QuickScopePrimary', s:palette.aqua, s:palette.none, 'underline')
call intellij_dark#highlight('QuickScopeSecondary', s:palette.blue, s:palette.none, 'underline')
" }}}
" APZelos/blamer.nvim {{{
highlight! link Blamer Grey
" }}}
" cohama/agit.vim {{{
highlight! link agitTree Grey
highlight! link agitDate Green
highlight! link agitRemote Red
highlight! link agitHead Orange
highlight! link agitRef Aqua
highlight! link agitTag Orange
highlight! link agitStatFile Blue
highlight! link agitStatRemoved Red
highlight! link agitStatAdded Green
highlight! link agitStatMessage Orange
highlight! link agitDiffRemove Red
highlight! link agitDiffAdd Green
highlight! link agitDiffHeader Purple
" }}}
" voldikss/vim-floaterm {{{
highlight! link FloatermBorder Grey
" }}}
" MattesGroeger/vim-bookmarks {{{
highlight! link BookmarkSign BlueSign
highlight! link BookmarkAnnotationSign GreenSign
highlight! link BookmarkLine DiffChange
highlight! link BookmarkAnnotationLine DiffAdd
" }}}
" ggml-org/llama.vim {{{
highlight! link llama_hl_fim_hint Grey
highlight! link llama_hl_fim_info InlayHints
highlight! link llama_hl_inst_src Visual
highlight! link llama_hl_inst_virt_proc Grey
highlight! link llama_hl_inst_virt_gen Grey
highlight! link llama_hl_inst_virt_ready Grey
" }}}
if has('nvim')
" hrsh7th/nvim-cmp {{{
call intellij_dark#highlight('CmpItemAbbrMatch', s:palette.blue, s:palette.none, 'bold')
call intellij_dark#highlight('CmpItemAbbrMatchFuzzy', s:palette.green, s:palette.none, 'bold')
highlight! link CmpItemAbbr Fg
highlight! link CmpItemAbbrDeprecated Grey
highlight! link CmpItemMenu Fg
highlight! link CmpItemKind Yellow
for kind in g:intellij_dark_lsp_kind_color
  execute "highlight! link CmpItemKind" . kind[0] . " " . kind[1]
endfor
" }}}
" Saghen/blink.cmp {{{
call intellij_dark#highlight('BlinkCmpLabelMatch', s:palette.blue, s:palette.none, 'bold')
" Menu, documentation and signature look like every other float (the menu would otherwise follow Pmenu and
" differ from the documentation window next to it when `float_style` is not 'bright').
highlight! link BlinkCmpMenu NormalFloat
highlight! link BlinkCmpMenuBorder FloatBorder
highlight! link BlinkCmpMenuSelection PmenuSel
highlight! link BlinkCmpDocBorder FloatBorder
highlight! link BlinkCmpDocSeparator FloatBorder
highlight! link BlinkCmpSignatureHelpBorder FloatBorder
highlight! link BlinkCmpKind Blue
highlight! link BlinkCmpSource Grey
highlight! link BlinkCmpLabelDetail Grey
highlight! link BlinkCmpLabelDescription Grey
call intellij_dark#highlight('BlinkCmpLabelDeprecated', s:palette.grey1, s:palette.none, 'strikethrough')
for kind in g:intellij_dark_lsp_kind_color
  execute "highlight! link BlinkCmpKind" . kind[0] . " " . kind[1]
endfor
" }}}
" SmiteshP/nvim-navic {{{
highlight! link NavicText Fg
highlight! link NavicSeparator Grey
for kind in g:intellij_dark_lsp_kind_color
  execute "highlight! link NavicIcons" . kind[0] . " " . kind[1]
endfor
" }}}
" folke/trouble.nvim {{{
highlight! link TroubleText Fg
highlight! link TroubleSource Grey
highlight! link TroubleCode Grey
" }}}
" nvim-telescope/telescope.nvim {{{
call intellij_dark#highlight('TelescopeMatching', s:palette.blue, s:palette.none, 'bold')
highlight! link TelescopeBorder Grey
highlight! link TelescopePromptPrefix Orange
highlight! link TelescopeSelection Selection
" }}}
" ibhagwan/fzf-lua {{{
highlight! link FzfLuaBorder Grey
highlight! link FzfLuaTitle Title
" }}}
" folke/snacks.nvim {{{
highlight! link SnacksPicker Normal
highlight! link SnacksPickerBorder Grey
highlight! link SnacksPickerTitle Title
highlight! link SnacksPickerFooter SnacksPickerTitle
highlight! link SnacksPickerPrompt Orange
highlight! link SnacksPickerTotals Grey
highlight! link SnacksPickerInputCursorLine Normal
highlight! link SnacksPickerListCursorLine Selection
call intellij_dark#highlight('SnacksIndent', s:palette.bg_indent, s:palette.none, 'nocombine')
call intellij_dark#highlight('SnacksIndentScope', s:palette.bg5, s:palette.none, 'nocombine')
call intellij_dark#highlight('SnacksPickerMatch', s:palette.blue, s:palette.none, 'bold')
highlight! link SnacksPickerToggle CursorLine
highlight! link SnacksPickerDir Comment
highlight! link SnacksPickerBufFlags Blue
highlight! link SnacksPickerKeymapRhs Normal
" }}}
" folke/flash.nvim {{{
call intellij_dark#highlight('FlashBackdrop', s:palette.grey0, s:palette.none)
call intellij_dark#highlight('FlashMatch', s:palette.fg1, s:palette.bg4)
call intellij_dark#highlight('FlashCurrent', s:palette.bg0, s:palette.aqua)
call intellij_dark#highlight('FlashLabel', s:palette.bg0, s:palette.yellow, 'bold,underline,italic')
" }}}
" folke/snacks.nvim: pickers, explorer, dashboard, input, notifier, lazygit {{{
" (lazygit takes its theme from Normal, FloatBorder, MatchParen, Function, Visual and DiagnosticError)
highlight! link SnacksPickerDirectory Fg
highlight! link SnacksPickerFile Fg
highlight! link SnacksPickerIcon IjIconGrey
highlight! link SnacksPickerTree SnacksIndent
highlight! link SnacksPickerRow Grey
highlight! link SnacksPickerCol Grey
highlight! link SnacksPickerIdx Grey
highlight! link SnacksPickerBufNr Grey
highlight! link SnacksPickerTime Grey
highlight! link SnacksPickerSelected Blue
highlight! link SnacksPickerSpinner Blue
highlight! link SnacksPickerGitCommit Grey
highlight! link SnacksPickerGitDate Grey
highlight! link SnacksPickerGitAuthor Fg
highlight! link SnacksPickerGitBranch Purple
highlight! link SnacksPickerGitBranchCurrent Green
highlight! link SnacksPickerGitStatus IjFsModified
highlight! link SnacksPickerGitStatusAdded IjFsAdded
highlight! link SnacksPickerGitStatusStaged IjFsAdded
highlight! link SnacksPickerGitStatusModified IjFsModified
highlight! link SnacksPickerGitStatusRenamed IjFsModified
highlight! link SnacksPickerGitStatusCopied IjFsAdded
highlight! link SnacksPickerGitStatusDeleted IjFsDeleted
highlight! link SnacksPickerGitStatusUntracked IjFsUntracked
highlight! link SnacksPickerGitStatusIgnored IjFsIgnored
highlight! link SnacksPickerGitStatusUnmerged IjFsConflict
highlight! link SnacksPickerPathIgnored IjFsIgnored
highlight! link SnacksPickerPathHidden Grey
highlight! link SnacksPickerUndoAdded IjFsAdded
highlight! link SnacksPickerUndoRemoved Red
highlight! link SnacksPickerLink IjLink
for kind in g:intellij_dark_lsp_kind_color
  execute "highlight! link SnacksPickerIcon" . kind[0] . " " . kind[1]
endfor
highlight! link SnacksInputNormal NormalFloat
highlight! link SnacksInputBorder FloatBorder
highlight! link SnacksInputTitle FloatTitle
highlight! link SnacksInputIcon Blue
highlight! link SnacksDashboardHeader Blue
highlight! link SnacksDashboardIcon Blue
highlight! link SnacksDashboardKey Orange
highlight! link SnacksDashboardDesc Fg
highlight! link SnacksDashboardFile Fg
highlight! link SnacksDashboardDir Grey
highlight! link SnacksDashboardFooter Grey
highlight! link SnacksDashboardSpecial Purple
highlight! link SnacksDashboardTitle Title
highlight! link SnacksNotifierHistoryDateTime Grey
highlight! link SnacksStatusColumnMark Blue
highlight! link SnacksImageMath Fg
" }}}
" folke/trouble.nvim {{{
highlight! link TroubleNormal Normal
highlight! link TroubleNormalNC Normal
highlight! link TroubleDirectory Fg
highlight! link TroubleFilename Fg
highlight! link TroubleCount Grey
highlight! link TroublePos Grey
highlight! link TroubleIndent SnacksIndent
highlight! link TroubleIndentFoldClosed Grey
highlight! link TroubleIconDirectory IjIconFolder
highlight! link TroubleIconFile IjIconGrey
highlight! link TroublePreview Selection
for kind in g:intellij_dark_lsp_kind_color
  execute "highlight! link TroubleIcon" . kind[0] . " " . kind[1]
endfor
" }}}
" folke/which-key.nvim {{{
highlight! link WhichKey Orange
highlight! link WhichKeyGroup Blue
highlight! link WhichKeyDesc Fg
highlight! link WhichKeySeparator Grey
highlight! link WhichKeyValue Grey
highlight! link WhichKeyNormal NormalFloat
highlight! link WhichKeyBorder FloatBorder
highlight! link WhichKeyTitle FloatTitle
highlight! link WhichKeyIcon Blue
" }}}
" folke/noice.nvim {{{
highlight! link NoiceCmdline Fg
highlight! link NoiceCmdlinePopup NormalFloat
highlight! link NoiceCmdlinePopupBorder FloatBorder
highlight! link NoiceCmdlinePopupTitle FloatTitle
highlight! link NoiceCmdlineIcon Blue
highlight! link NoiceCmdlineIconSearch Yellow
highlight! link NoiceCmdlinePopupBorderSearch FloatBorder
highlight! link NoiceConfirm NormalFloat
highlight! link NoiceConfirmBorder FloatBorder
highlight! link NoicePopup NormalFloat
highlight! link NoicePopupBorder FloatBorder
highlight! link NoicePopupmenu NormalFloat
highlight! link NoicePopupmenuBorder FloatBorder
highlight! link NoicePopupmenuSelected PmenuSel
highlight! link NoicePopupmenuMatch Blue
highlight! link NoiceMini NormalFloat
highlight! link NoiceFormatProgressDone Selection
highlight! link NoiceFormatProgressTodo CursorLine
highlight! link NoiceLspProgressTitle Grey
highlight! link NoiceLspProgressClient Blue
highlight! link NoiceLspProgressSpinner Blue
highlight! link NoiceVirtualText Grey
for kind in g:intellij_dark_lsp_kind_color
  execute "highlight! link NoiceCompletionItemKind" . kind[0] . " " . kind[1]
endfor
" }}}
" folke/todo-comments.nvim {{{
" Keyword colours come from these groups (todo-comments reads Diagnostic* and Identifier by default); TODO is
" IntelliJ's own TODO colour.
call intellij_dark#highlight('TodoFgTODO', s:palette.todo, s:palette.none)
call intellij_dark#highlight('TodoSignTODO', s:palette.todo, s:palette.none)
call intellij_dark#highlight('TodoBgTODO', s:palette.bg0, s:palette.todo, 'bold')
" }}}
" folke/lazy.nvim {{{
highlight! link LazyNormal NormalFloat
highlight! link LazyH1 Selection
highlight! link LazyH2 Title
highlight! link LazyButton CursorLine
highlight! link LazyButtonActive Selection
highlight! link LazySpecial Blue
highlight! link LazyProp Grey
highlight! link LazyDimmed Grey
highlight! link LazyComment Grey
highlight! link LazyCommit Grey
highlight! link LazyDir Fg
highlight! link LazyUrl IjLink
highlight! link LazyReasonPlugin Purple
highlight! link LazyReasonEvent Yellow
highlight! link LazyReasonKeys Orange
highlight! link LazyReasonStart Green
highlight! link LazyReasonCmd Blue
highlight! link LazyReasonFt Aqua
" }}}
" sindrets/diffview.nvim {{{
highlight! link DiffviewNormal NeoTreeNormal
highlight! link DiffviewFilePanelTitle Title
highlight! link DiffviewFilePanelCounter Grey
highlight! link DiffviewFilePanelFileName Fg
highlight! link DiffviewFilePanelPath Grey
highlight! link DiffviewFilePanelSelected Blue
highlight! link DiffviewFilePanelInsertions IjFsAdded
highlight! link DiffviewFilePanelDeletions Red
highlight! link DiffviewFilePanelConflicts IjFsConflict
highlight! link DiffviewFolderName Fg
highlight! link DiffviewFolderSign IjIconFolder
highlight! link DiffviewHash Grey
highlight! link DiffviewReference Purple
highlight! link DiffviewPrimary Blue
highlight! link DiffviewSecondary Green
highlight! link DiffviewDim1 Grey
highlight! link DiffviewStatusAdded IjFsAdded
highlight! link DiffviewStatusUntracked IjFsUntracked
highlight! link DiffviewStatusModified IjFsModified
highlight! link DiffviewStatusRenamed IjFsModified
highlight! link DiffviewStatusCopied IjFsAdded
highlight! link DiffviewStatusTypeChange IjFsModified
highlight! link DiffviewStatusUnmerged IjFsConflict
highlight! link DiffviewStatusUnknown IjFsUntracked
highlight! link DiffviewStatusDeleted IjFsDeleted
highlight! link DiffviewStatusBroken IjFsConflict
highlight! link DiffviewStatusIgnored IjFsIgnored
" }}}
" stevearc/overseer.nvim {{{
highlight! link OverseerTask Fg
highlight! link OverseerTaskBorder FloatBorder
highlight! link OverseerComponent Grey
highlight! link OverseerField Purple
highlight! link OverseerOutput Fg
highlight! link OverseerPENDING Grey
highlight! link OverseerRUNNING Blue
highlight! link OverseerSUCCESS Green
highlight! link OverseerCANCELED Yellow
highlight! link OverseerFAILURE Red
highlight! link OverseerDISPOSED Grey
" }}}
" mfussenegger/nvim-dap, theHamsta/nvim-dap-virtual-text {{{
" Execution point and breakpoint lines (EXECUTIONPOINT_ATTRIBUTES / BREAKPOINT_ATTRIBUTES)
highlight! link DapStoppedLine debugPC
highlight! link DapBreakpointLine debugBreakpoint
highlight! link DapBreakpoint Red
highlight! link DapBreakpointCondition Yellow
highlight! link DapBreakpointRejected Grey
highlight! link DapLogPoint Blue
highlight! link DapStopped Yellow
call intellij_dark#highlight('NvimDapVirtualText', s:palette.grey1, s:palette.none, 'italic')
call intellij_dark#highlight('NvimDapVirtualTextChanged', s:palette.annotation, s:palette.none, 'italic')
highlight! link NvimDapVirtualTextError Red
highlight! link NvimDapVirtualTextInfo Blue
highlight! link DapUIPlayPause Green
highlight! link DapUIPlayPauseNC Green
highlight! link DapUIRestart Green
highlight! link DapUIRestartNC Green
highlight! link DapUIStop Red
highlight! link DapUIStopNC Red
highlight! link DapUIStepOver Blue
highlight! link DapUIStepOverNC Blue
highlight! link DapUIStepInto Blue
highlight! link DapUIStepIntoNC Blue
highlight! link DapUIStepOut Blue
highlight! link DapUIStepOutNC Blue
highlight! link DapUIStepBack Blue
highlight! link DapUIStepBackNC Blue
highlight! link DapUIUnavailable Grey
highlight! link DapUIUnavailableNC Grey
highlight! link DapUIWinSelect Blue
" }}}
" hedyhli/outline.nvim {{{
call intellij_dark#highlight('OutlineCurrent', s:palette.blue, s:palette.none, 'bold')
highlight! link OutlineGuides SnacksIndent
highlight! link OutlineFoldMarker Grey
highlight! link OutlineDetails Grey
highlight! link OutlineLineno LineNr
highlight! link OutlineJumpHighlight Selection
" }}}
" MagicDuck/grug-far.nvim {{{
highlight! link GrugFarResultsMatch Search
highlight! link GrugFarCurrentMatch IncSearch
highlight! link GrugFarResultsMatchAdded DiffAdd
highlight! link GrugFarResultsMatchRemoved DiffDelete
highlight! link GrugFarResultsPath Blue
highlight! link GrugFarResultsLineNr LineNr
highlight! link GrugFarResultsHeader Grey
highlight! link GrugFarResultsStats Grey
highlight! link GrugFarInputLabel Orange
highlight! link GrugFarInputPlaceholder Grey
highlight! link GrugFarHelpHeader Grey
highlight! link GrugFarHelpHeaderKey Orange
highlight! link GrugFarHelpWinActionKey Orange
highlight! link GrugFarResultsAddIndicator AddedSign
highlight! link GrugFarResultsChangeIndicator ChangedSign
highlight! link GrugFarResultsRemoveIndicator RemovedSign
" }}}
" MeanderingProgrammer/render-markdown.nvim {{{
" Code blocks and inline code on MARKDOWN_CODE_BLOCK / MARKDOWN_CODE_SPAN (#2B2D30)
call intellij_dark#highlight('RenderMarkdownCode', s:palette.none, s:palette.bg_code)
highlight! link RenderMarkdownCodeInline IjCode
highlight! link RenderMarkdownCodeBorder RenderMarkdownCode
call intellij_dark#highlight('RenderMarkdownH1Bg', s:palette.none, s:palette.bg_visual_blue)
call intellij_dark#highlight('RenderMarkdownH2Bg', s:palette.none, s:palette.bg_visual_green)
call intellij_dark#highlight('RenderMarkdownH3Bg', s:palette.none, s:palette.bg_visual_yellow)
call intellij_dark#highlight('RenderMarkdownH4Bg', s:palette.none, s:palette.bg_visual_purple)
call intellij_dark#highlight('RenderMarkdownH5Bg', s:palette.none, s:palette.bg_visual_red)
call intellij_dark#highlight('RenderMarkdownH6Bg', s:palette.none, s:palette.bg1)
highlight! link RenderMarkdownBullet Orange
highlight! link RenderMarkdownQuote Grey
highlight! link RenderMarkdownDash WinSeparator
highlight! link RenderMarkdownLink IjLink
highlight! link RenderMarkdownTableHead Orange
highlight! link RenderMarkdownTableRow Grey
highlight! link RenderMarkdownChecked Green
highlight! link RenderMarkdownUnchecked Grey
" }}}
" jake-stewart/multicursor.nvim {{{
call intellij_dark#highlight('MultiCursorCursor', s:palette.bg0, s:palette.fg1)
call intellij_dark#highlight('MultiCursorVisual', s:palette.none, s:palette.bg_selection)
call intellij_dark#highlight('MultiCursorDisabledCursor', s:palette.bg0, s:palette.grey0)
call intellij_dark#highlight('MultiCursorDisabledVisual', s:palette.none, s:palette.bg4)
highlight! link MultiCursorMatchPreview Search
" }}}
" A7Lavinraj/fyler.nvim {{{
highlight! link FylerNormal NeoTreeNormal
highlight! link FylerDirectoryIcon IjIconFolder
highlight! link FylerDirectoryName Fg
highlight! link FylerIndentGuide SnacksIndent
highlight! link FylerFloat NormalFloat
highlight! link FylerFloatBorder FloatBorder
highlight! link FylerFloatTitle FloatTitle
" }}}
" ThePrimeagen/harpoon, rmagatti/goto-preview, aznhe21/actions-preview.nvim, Fildo7525/pretty_hover {{{
" These draw plain floats: NormalFloat, FloatBorder and FloatTitle above are all they use.
highlight! link HarpoonWindow NormalFloat
highlight! link HarpoonBorder FloatBorder
highlight! link HarpoonTitle FloatTitle
highlight! link PHerror Red
highlight! link PHwarning Yellow
highlight! link PHinfo Blue
" }}}
" nvim-treesitter/nvim-treesitter-context (bottom line and separator) {{{
highlight! link TreesitterContextSeparator WinSeparator
" }}}
" saecki/crates.nvim {{{
highlight! link CratesNvimPopupEnabled Green
highlight! link CratesNvimPopupTransitive Grey
highlight! link CratesNvimPopupPillText Fg
highlight! link CratesNvimPopupPillBorder FloatBorder
" }}}
" lewis6991/gitsigns.nvim {{{
highlight! link GitSignsAdd AddedSign
highlight! link GitSignsChange ChangedSign
highlight! link GitSignsDelete RemovedSign
highlight! link GitSignsAddNr Green
highlight! link GitSignsChangeNr Blue
highlight! link GitSignsDeleteNr Red
highlight! link GitSignsAddLn DiffAdd
highlight! link GitSignsChangeLn DiffChange
highlight! link GitSignsDeleteLn DiffDelete
highlight! link GitSignsCurrentLineBlame Grey
" }}}
" phaazon/hop.nvim {{{
call intellij_dark#highlight('HopNextKey', s:palette.orange, s:palette.none, 'bold')
call intellij_dark#highlight('HopNextKey1', s:palette.green, s:palette.none, 'bold')
highlight! link HopNextKey2 Green
highlight! link HopUnmatched Grey
" }}}
" lukas-reineke/indent-blankline.nvim {{{
call intellij_dark#highlight('IblScope', s:palette.bg5, s:palette.none, 'nocombine')
call intellij_dark#highlight('IblIndent', s:palette.bg_indent, s:palette.none, 'nocombine')
highlight! link IndentBlanklineContextChar IblScope
highlight! link IndentBlanklineChar IblIndent
highlight! link IndentBlanklineSpaceChar IndentBlanklineChar
highlight! link IndentBlanklineSpaceCharBlankline IndentBlanklineChar
" }}}
" HiPhish/rainbow-delimiters.nvim {{{
highlight! link RainbowDelimiterRed Red
highlight! link RainbowDelimiterOrange Orange
highlight! link RainbowDelimiterYellow Yellow
highlight! link RainbowDelimiterGreen Green
highlight! link RainbowDelimiterCyan Aqua
highlight! link RainbowDelimiterBlue Blue
highlight! link RainbowDelimiterViolet Purple
" }}}
" romgrk/barbar.nvim {{{
call intellij_dark#highlight('BufferCurrent', s:palette.fg1, s:palette.bg0)
call intellij_dark#highlight('BufferCurrentIndex', s:palette.fg1, s:palette.bg0)
call intellij_dark#highlight('BufferCurrentMod', s:palette.blue, s:palette.bg0)
call intellij_dark#highlight('BufferCurrentTarget', s:palette.red, s:palette.bg0, 'bold')
call intellij_dark#highlight('BufferCurrentSign', s:palette.grey2, s:palette.bg0)
call intellij_dark#highlight('BufferCurrentADDED', s:palette.green, s:palette.bg0)
call intellij_dark#highlight('BufferCurrentDELETED', s:palette.red, s:palette.bg0)
call intellij_dark#highlight('BufferCurrentCHANGED', s:palette.blue, s:palette.bg0)
call intellij_dark#highlight('BufferVisible', s:palette.fg1, s:palette.bg_dim)
call intellij_dark#highlight('BufferVisibleIndex', s:palette.fg1, s:palette.bg_dim)
call intellij_dark#highlight('BufferVisibleMod', s:palette.blue, s:palette.bg_dim)
call intellij_dark#highlight('BufferVisibleSign', s:palette.grey2, s:palette.bg_dim)
call intellij_dark#highlight('BufferVisibleTarget', s:palette.yellow, s:palette.bg_dim, 'bold')
call intellij_dark#highlight('BufferInactive', s:palette.grey1, s:palette.bg_dim)
call intellij_dark#highlight('BufferInactiveIndex', s:palette.grey1, s:palette.bg_dim)
call intellij_dark#highlight('BufferInactiveMod', s:palette.grey1, s:palette.bg_dim)
call intellij_dark#highlight('BufferInactiveTarget', s:palette.yellow, s:palette.bg_dim, 'bold')
call intellij_dark#highlight('BufferInactiveSign', s:palette.grey0, s:palette.bg_dim)
highlight! link BufferInactiveADDED BufferInactiveSign
highlight! link BufferInactiveDELETED BufferInactiveSign
highlight! link BufferInactiveCHANGED BufferInactiveSign
call intellij_dark#highlight('BufferTabpages', s:palette.grey1, s:palette.bg_dim, 'bold')
call intellij_dark#highlight('BufferTabpagesSep', s:palette.grey0, s:palette.bg_dim, 'bold')
call intellij_dark#highlight('BufferTabpageFill', s:palette.bg_dim, s:palette.bg_dim)
" }}}
" rcarriga/nvim-notify {{{
call intellij_dark#highlight('NotifyBackground', s:palette.none, s:palette.bg0)
highlight! link NotifyERRORBorder Red
highlight! link NotifyWARNBorder Yellow
highlight! link NotifyINFOBorder Green
highlight! link NotifyDEBUGBorder Grey
highlight! link NotifyTRACEBorder Purple
highlight! link NotifyERRORIcon Red
highlight! link NotifyWARNIcon Yellow
highlight! link NotifyINFOIcon Green
highlight! link NotifyDEBUGIcon Grey
highlight! link NotifyTRACEIcon Purple
highlight! link NotifyERRORTitle Red
highlight! link NotifyWARNTitle Yellow
highlight! link NotifyINFOTitle Green
highlight! link NotifyDEBUGTitle Grey
highlight! link NotifyTRACETitle Purple
" }}}
" rcarriga/nvim-dap-ui {{{
call intellij_dark#highlight('DapUIModifiedValue', s:palette.blue, s:palette.none, 'bold')
call intellij_dark#highlight('DapUIBreakpointsCurrentLine', s:palette.blue, s:palette.none, 'bold')
highlight! link DapUIScope Blue
highlight! link DapUIType Purple
highlight! link DapUIDecoration Blue
highlight! link DapUIThread Green
highlight! link DapUIStoppedThread Blue
highlight! link DapUISource Purple
highlight! link DapUILineNumber Blue
highlight! link DapUIFloatBorder Blue
highlight! link DapUIWatchesEmpty Red
highlight! link DapUIWatchesValue Green
highlight! link DapUIWatchesError Red
highlight! link DapUIBreakpointsPath Blue
highlight! link DapUIBreakpointsInfo Green
" }}}
" glepnir/lspsaga.nvim {{{
call intellij_dark#highlight('LspFloatWinBorder', s:palette.bg0, s:palette.bg0)
call intellij_dark#highlight('LspSagaDiagnosticHeader', s:palette.orange, s:palette.none, 'bold')
call intellij_dark#highlight('LspSagaCodeActionTitle', s:palette.purple, s:palette.none, 'bold')
call intellij_dark#highlight('DefinitionPreviewTitle', s:palette.blue, s:palette.none, 'bold')
highlight! link LspSagaDiagnosticError Red
highlight! link LspSagaDiagnosticWarn Yellow
highlight! link LspSagaDiagnosticInfo Blue
highlight! link LspSagaDiagnosticHint Purple
highlight! link LspSagaErrorTrunCateLine LspSagaDiagnosticError
highlight! link LspSagaWarnTrunCateLine LspSagaDiagnosticWarn
highlight! link LspSagaInfoTrunCateLine LspSagaDiagnosticInfo
highlight! link LspSagaHintTrunCateLine LspSagaDiagnosticHint
highlight! link LspSagaDiagnosticSource Orange
highlight! link LspSagaDiagnosticBorder Orange
highlight! link LspSagaRenameBorder Purple
highlight! link LspSagaRenamePromptPrefix Blue
highlight! link LspSagaCodeActionBorder Purple
highlight! link LspSagaCodeActionTruncateLine Purple
highlight! link LspSagaCodeActionContent Green
highlight! link LspSagaHoverBorder Green
highlight! link LspSagaDocTruncateLine Green
highlight! link LspSagaSignatureHelpBorder Green
highlight! link LspSagaShTruncateLine Green
highlight! link LspSagaDefPreviewBorder Blue
highlight! link DefinitionIcon Blue
highlight! link LspLinesDiagBorder Yellow
highlight! link LineDiagTuncateLine Yellow
highlight! link LspSagaAutoPreview Green
highlight! link LspSagaFinderSelection Fg
highlight! link DiagnosticWarning DiagnosticWarn
highlight! link DiagnosticInformation DiagnosticInfo
highlight! link ReferencesCount Grey
highlight! link DefinitionCount Grey
highlight! link TargetFileName Grey
" }}}
" b0o/incline.nvim {{{
call intellij_dark#highlight('InclineNormalNC', s:palette.grey1, s:palette.bg3)
" }}}
" echasnovski/mini.nvim {{{
call intellij_dark#highlight('MiniAnimateCursor', s:palette.none, s:palette.none, 'reverse,nocombine')
if s:configuration.float_style ==# 'dim'
  call intellij_dark#highlight('MiniFilesTitle', s:palette.grey0, s:palette.bg0)
elseif s:configuration.float_style ==# 'blend'
  if s:configuration.transparent_background
    highlight! link MiniFilesTitle Grey
  else
    call intellij_dark#highlight('MiniFilesTitle', s:palette.grey1, s:palette.bg1)
  endif
else
  call intellij_dark#highlight('MiniFilesTitle', s:palette.grey2, s:palette.bg5)
endif
call intellij_dark#highlight('MiniHipatternsFixme', s:palette.bg0, s:palette.red, 'bold')
call intellij_dark#highlight('MiniHipatternsHack', s:palette.bg0, s:palette.yellow, 'bold')
call intellij_dark#highlight('MiniHipatternsNote', s:palette.bg0, s:palette.blue, 'bold')
call intellij_dark#highlight('MiniHipatternsTodo', s:palette.bg0, s:palette.green, 'bold')
highlight! link MiniIconsAzure IjIconBlue
highlight! link MiniIconsBlue IjIconBlue
call intellij_dark#highlight('MiniIconsCyan', s:palette.aqua, s:palette.none)
highlight! link MiniIconsGreen IjIconGreen
highlight! link MiniIconsGrey IjIconGrey
highlight! link MiniIconsOrange IjIconOrange
highlight! link MiniIconsPurple IjIconPurple
highlight! link MiniIconsRed IjIconRed
highlight! link MiniIconsYellow IjIconYellow
call intellij_dark#highlight('MiniIndentscopePrefix', s:palette.none, s:palette.none, 'nocombine')
call intellij_dark#highlight('MiniJump2dSpot', s:palette.orange, s:palette.none, 'bold,nocombine')
call intellij_dark#highlight('MiniJump2dSpotAhead', s:palette.aqua, s:palette.none, 'nocombine')
call intellij_dark#highlight('MiniJump2dSpotUnique', s:palette.yellow, s:palette.none, 'bold,nocombine')
highlight! link MiniPickPrompt NormalFloat
if s:configuration.float_style ==# 'dim'
  call intellij_dark#highlight('MiniPickPromptPrefix', s:palette.orange, s:palette.bg_dim)
  call intellij_dark#highlight('MiniPickPromptCaret', s:palette.blue, s:palette.bg_dim)
elseif s:configuration.float_style ==# 'blend'
  if s:configuration.transparent_background
    highlight! link MiniPickPromptPrefix Orange
    highlight! link MiniPickPromptCaret Blue
  else
    call intellij_dark#highlight('MiniPickPromptPrefix', s:palette.orange, s:palette.bg0)
    call intellij_dark#highlight('MiniPickPromptCaret', s:palette.blue, s:palette.bg0)
  endif
else
  call intellij_dark#highlight('MiniPickPromptPrefix', s:palette.orange, s:palette.bg3)
  call intellij_dark#highlight('MiniPickPromptCaret', s:palette.blue, s:palette.bg3)
endif
call intellij_dark#highlight('MiniStarterCurrent', s:palette.none, s:palette.none, 'nocombine')
call intellij_dark#highlight('MiniStatuslineDevinfo', s:palette.grey2, s:palette.bg_statusline2)
call intellij_dark#highlight('MiniStatuslineFileinfo', s:palette.grey2, s:palette.bg_statusline2)
call intellij_dark#highlight('MiniStatuslineFilename', s:palette.grey2, s:palette.bg_statusline1)
call intellij_dark#highlight('MiniStatuslineInactive', s:palette.grey2, s:palette.bg_statusline1)
call intellij_dark#highlight('MiniStatuslineModeCommand', s:palette.bg0, s:palette.blue, 'bold')
call intellij_dark#highlight('MiniStatuslineModeInsert', s:palette.bg0, s:palette.bg_green, 'bold')
call intellij_dark#highlight('MiniStatuslineModeNormal', s:palette.bg0, s:palette.grey2, 'bold')
call intellij_dark#highlight('MiniStatuslineModeOther', s:palette.bg0, s:palette.purple, 'bold')
call intellij_dark#highlight('MiniStatuslineModeReplace', s:palette.bg0, s:palette.bg_yellow, 'bold')
call intellij_dark#highlight('MiniStatuslineModeVisual', s:palette.bg0, s:palette.bg_red, 'bold')
call intellij_dark#highlight('MiniTablineCurrent', s:palette.fg1, s:palette.bg5)
call intellij_dark#highlight('MiniTablineHidden', s:palette.grey1, s:palette.bg3)
call intellij_dark#highlight('MiniTablineModifiedCurrent', s:palette.blue, s:palette.bg5)
call intellij_dark#highlight('MiniTablineModifiedHidden', s:palette.grey1, s:palette.bg3)
call intellij_dark#highlight('MiniTablineModifiedVisible', s:palette.blue, s:palette.bg3)
call intellij_dark#highlight('MiniTablineTabpagesection', s:palette.bg0, s:palette.grey2, 'bold')
call intellij_dark#highlight('MiniTablineVisible', s:palette.fg1, s:palette.bg3)
call intellij_dark#highlight('MiniTestEmphasis', s:palette.none, s:palette.none, 'bold')
call intellij_dark#highlight('MiniTestFail', s:palette.red, s:palette.none, 'bold')
call intellij_dark#highlight('MiniTestPass', s:palette.green, s:palette.none, 'bold')
call intellij_dark#highlight('MiniTrailspace', s:palette.none, s:palette.red)
highlight! link MiniAnimateNormalFloat NormalFloat
highlight! link MiniClueBorder FloatBorder
highlight! link MiniClueDescGroup DiagnosticFloatingWarn
highlight! link MiniClueDescSingle NormalFloat
highlight! link MiniClueNextKey DiagnosticFloatingHint
highlight! link MiniClueNextKeyWithPostkeys DiagnosticFloatingError
highlight! link MiniClueSeparator DiagnosticFloatingInfo
highlight! link MiniClueTitle FloatTitle
highlight! link MiniCompletionActiveParameter LspSignatureActiveParameter
highlight! link MiniCursorword CurrentWord
highlight! link MiniCursorwordCurrent CurrentWord
highlight! link MiniDepsChangeAdded Added
highlight! link MiniDepsChangeRemoved Removed
highlight! link MiniDepsHint DiagnosticHint
highlight! link MiniDepsInfo DiagnosticInfo
highlight! link MiniDepsMsgBreaking DiagnosticWarn
highlight! link MiniDepsPlaceholder Comment
highlight! link MiniDepsTitle Title
highlight! link MiniDepsTitleError DiffDelete
highlight! link MiniDepsTitleSame DiffChange
highlight! link MiniDepsTitleUpdate DiffAdd
highlight! link MiniDiffOverAdd DiffAdd
highlight! link MiniDiffOverChange DiffText
highlight! link MiniDiffOverContext DiffChange
highlight! link MiniDiffOverDelete DiffDelete
highlight! link MiniDiffSignAdd GreenSign
highlight! link MiniDiffSignChange BlueSign
highlight! link MiniDiffSignDelete RedSign
highlight! link MiniIndentscopeSymbol Grey
highlight! link MiniJump Search
highlight! link MiniJump2dDim Comment
highlight! link MiniMapNormal NormalFloat
highlight! link MiniMapSymbolCount Special
highlight! link MiniMapSymbolLine Title
highlight! link MiniMapSymbolView Delimiter
highlight! link MiniNotifyBorder FloatBorder
highlight! link MiniNotifyNormal NormalFloat
highlight! link MiniNotifyTitle FloatTitle
highlight! link MiniOperatorsExchangeFrom IncSearch
highlight! link MiniPickMatchMarked DiffChange
highlight! link MiniStarterFooter Orange
highlight! link MiniStarterHeader Yellow
highlight! link MiniStarterInactive Comment
highlight! link MiniStarterItem Normal
highlight! link MiniStarterItemBullet Grey
highlight! link MiniStarterItemPrefix Yellow
highlight! link MiniStarterQuery Blue
highlight! link MiniStarterSection Title
highlight! link MiniSurround IncSearch
highlight! link MiniTablineFill TabLineFill
" }}}
" ggandor/lightspeed.nvim {{{
call intellij_dark#highlight('LightspeedLabel', s:palette.red, s:palette.none, 'bold,underline')
call intellij_dark#highlight('LightspeedLabelDistant', s:palette.blue, s:palette.none, 'bold,underline')
call intellij_dark#highlight('LightspeedShortcut', s:palette.bg0, s:palette.red, 'bold')
call intellij_dark#highlight('LightspeedUnlabeledMatch', s:palette.fg0, s:palette.none, 'bold')
call intellij_dark#highlight('LightspeedPendingOpArea', s:palette.bg0, s:palette.green)
highlight! link LightspeedMaskedChar Purple
highlight! link LightspeedGreyWash Grey
" }}}
" nvim-neotest/neotest {{{
highlight! link NeotestPassed GreenSign
highlight! link NeotestFailed RedSign
highlight! link NeotestRunning YellowSign
highlight! link NeotestSkipped BlueSign
" }}}
endif
" }}}
" Extended File Types: {{{
" Whitelist: {{{ File type optimizations that will always be loaded.
" diff {{{
highlight! link diffAdded Added
highlight! link diffRemoved Removed
highlight! link diffChanged Changed
highlight! link diffOldFile Yellow
highlight! link diffNewFile Orange
highlight! link diffFile Aqua
highlight! link diffLine Grey
highlight! link diffIndexLine Purple
" }}}
" }}}
" Generate the `after/syntax` directory based on the comment tags in this file.
" For example, the content between `syn_begin: sh/zsh` and `syn_end` will be placed in `after/syntax/sh/intellij_dark.vim` and `after/syntax/zsh/intellij_dark.vim`.
if intellij_dark#syn_exists(s:path) " If the syntax files exist.
  if s:configuration.better_performance
    if !intellij_dark#syn_newest(s:path, s:last_modified) " Regenerate if it's not up to date.
      call intellij_dark#syn_clean(s:path, 0)
      call intellij_dark#syn_gen(s:path, s:last_modified, 'update')
    endif
    finish
  else
    call intellij_dark#syn_clean(s:path, 1)
  endif
else
  if s:configuration.better_performance
    call intellij_dark#syn_gen(s:path, s:last_modified, 'generate')
    finish
  endif
endif
" syn_begin: vim-plug {{{
" https://github.com/junegunn/vim-plug
call intellij_dark#highlight('plug1', s:palette.orange, s:palette.none, 'bold')
call intellij_dark#highlight('plugNumber', s:palette.yellow, s:palette.none, 'bold')
highlight! link plug2 Green
highlight! link plugBracket Grey
highlight! link plugName Aqua
highlight! link plugDash Orange
highlight! link plugError Red
highlight! link plugNotLoaded Grey
highlight! link plugRelDate Grey
highlight! link plugH2 Orange
highlight! link plugMessage Orange
highlight! link plugStar Red
highlight! link plugUpdate Blue
highlight! link plugDeleted Grey
highlight! link plugEdge Yellow
highlight! link plugSha Green
" syn_end }}}
" syn_begin: packer {{{
" https://github.com/wbthomason/packer.nvim
highlight! link packerSuccess Aqua
highlight! link packerFail Red
highlight! link packerStatusSuccess Fg
highlight! link packerStatusFail Fg
highlight! link packerWorking Yellow
highlight! link packerString Yellow
highlight! link packerPackageNotLoaded Grey
highlight! link packerRelDate Grey
highlight! link packerPackageName Green
highlight! link packerOutput Orange
highlight! link packerHash Green
highlight! link packerTimeTrivial Blue
highlight! link packerTimeHigh Red
highlight! link packerTimeMedium Yellow
highlight! link packerTimeLow Green
" syn_end }}}
" syn_begin: coctree {{{
" https://github.com/neoclide/coc.nvim
highlight! link CocTreeOpenClose Aqua
highlight! link CocTreeDescription Grey
for kind in g:intellij_dark_lsp_kind_color
  execute "highlight! link CocSymbol" . kind[0] . " " . kind[1]
endfor
" syn_end }}}
" syn_begin: coc-explorer {{{
" https://github.com/weirongxu/coc-explorer
highlight! link CocExplorerBufferRoot Orange
highlight! link CocExplorerBufferExpandIcon Aqua
highlight! link CocExplorerBufferBufnr Purple
highlight! link CocExplorerBufferModified Yellow
highlight! link CocExplorerBufferReadonly Red
highlight! link CocExplorerBufferBufname Grey
highlight! link CocExplorerBufferFullpath Grey
highlight! link CocExplorerFileRoot Orange
highlight! link CocExplorerFileRootName Green
highlight! link CocExplorerFileExpandIcon Aqua
highlight! link CocExplorerFileFullpath Grey
highlight! link CocExplorerFileDirectory Green
highlight! link CocExplorerFileGitStaged Purple
highlight! link CocExplorerFileGitUnstaged Yellow
highlight! link CocExplorerFileGitRootStaged Purple
highlight! link CocExplorerFileGitRootUnstaged Yellow
highlight! link CocExplorerGitPathChange Fg
highlight! link CocExplorerGitContentChange Fg
highlight! link CocExplorerGitRenamed Purple
highlight! link CocExplorerGitCopied Fg
highlight! link CocExplorerGitAdded Green
highlight! link CocExplorerGitUntracked Blue
highlight! link CocExplorerGitUnmodified Fg
highlight! link CocExplorerGitUnmerged Orange
highlight! link CocExplorerGitMixed Aqua
highlight! link CocExplorerGitModified Yellow
highlight! link CocExplorerGitDeleted Red
highlight! link CocExplorerGitIgnored Grey
highlight! link CocExplorerFileSize Blue
highlight! link CocExplorerTimeAccessed Aqua
highlight! link CocExplorerTimeCreated Aqua
highlight! link CocExplorerTimeModified Aqua
highlight! link CocExplorerIndentLine Conceal
highlight! link CocExplorerHelpDescription Grey
highlight! link CocExplorerHelpHint Grey
highlight! link CocExplorerDiagnosticError Red
highlight! link CocExplorerDiagnosticWarning Yellow
highlight! link CocExplorerFileHidden Grey
" syn_end }}}
" syn_begin: tagbar {{{
" https://github.com/majutsushi/tagbar
highlight! link TagbarFoldIcon Green
highlight! link TagbarSignature Green
highlight! link TagbarKind Red
highlight! link TagbarScope Orange
highlight! link TagbarNestedKind Aqua
highlight! link TagbarVisibilityPrivate Red
highlight! link TagbarVisibilityPublic Blue
" syn_end }}}
" syn_begin: vista/vista_kind/vista_markdown {{{
" https://github.com/liuchengxu/vista.vim
highlight! link VistaBracket Grey
highlight! link VistaChildrenNr Orange
highlight! link VistaScope Red
highlight! link VistaTag Green
highlight! link VistaPrefix Grey
highlight! link VistaIcon Orange
highlight! link VistaScopeKind Yellow
highlight! link VistaColon Grey
highlight! link VistaLineNr Grey
highlight! link VistaHeadNr Fg
highlight! link VistaPublic Green
highlight! link VistaProtected Yellow
highlight! link VistaPrivate Red
" syn_end }}}
" syn_begin: Outline {{{
" https://github.com/simrat39/symbols-outline.nvim
highlight! link FocusedSymbol NormalFloat
" syn_end }}}
" syn_begin: aerial {{{
" https://github.com/stevearc/aerial.nvim
highlight! link AerialLine CursorLine
highlight! link AerialGuide LineNr
for kind in g:intellij_dark_lsp_kind_color
  execute "highlight! link Aerial" . kind[0] . "Icon " . kind[1]
endfor
" syn_end }}}
" syn_begin: nerdtree {{{
" https://github.com/preservim/nerdtree
highlight! link NERDTreeDir Green
highlight! link NERDTreeDirSlash Aqua
highlight! link NERDTreeOpenable Orange
highlight! link NERDTreeClosable Orange
highlight! link NERDTreeFile Fg
highlight! link NERDTreeExecFile Yellow
highlight! link NERDTreeUp Grey
highlight! link NERDTreeCWD Aqua
highlight! link NERDTreeHelp LightGrey
highlight! link NERDTreeToggleOn Green
highlight! link NERDTreeToggleOff Red
highlight! link NERDTreeFlags Orange
highlight! link NERDTreeLinkFile Grey
highlight! link NERDTreeLinkTarget Green
" syn_end }}}
" syn_begin: dirvish {{{
" https://github.com/justinmk/vim-dirvish
highlight! link DirvishPathTail Aqua
highlight! link DirvishArg Yellow
" syn_end }}}
" syn_begin: NvimTree {{{
" https://github.com/kyazdani42/nvim-tree.lua
if !s:configuration.transparent_background
  call intellij_dark#highlight('NvimTreeNormal', s:palette.fg0, s:palette.bg_dim)
  call intellij_dark#highlight('NvimTreeEndOfBuffer', s:palette.bg_dim, s:palette.bg_dim)
  call intellij_dark#highlight('NvimTreeVertSplit', s:palette.bg0, s:palette.bg0)
  call intellij_dark#highlight('NvimTreeCursorLine', s:palette.none, s:palette.bg0)
endif
highlight! link NvimTreeSymlink Fg
highlight! link NvimTreeFolderName Green
highlight! link NvimTreeRootFolder Grey
highlight! link NvimTreeFolderIcon IjIconFolder
highlight! link NvimTreeEmptyFolderName Green
highlight! link NvimTreeOpenedFolderName Green
highlight! link NvimTreeExecFile Fg
highlight! link NvimTreeOpenedHL Fg
highlight! link NvimTreeSpecialFile Fg
highlight! link NvimTreeImageFile Fg
highlight! link NvimTreeIndentMarker Grey
highlight! link NvimTreeGitDirtyIcon Yellow
highlight! link NvimTreeGitStagedIcon Blue
highlight! link NvimTreeGitMergeIcon Orange
highlight! link NvimTreeGitRenamedIcon Purple
highlight! link NvimTreeGitNewIcon Aqua
highlight! link NvimTreeGitDeletedIcon Red
highlight! link NvimTreeLspDiagnosticsError RedSign
highlight! link NvimTreeLspDiagnosticsWarning YellowSign
highlight! link NvimTreeLspDiagnosticsInformation BlueSign
highlight! link NvimTreeLspDiagnosticsHint PurpleSign
" syn_end }}}
" syn_begin: fern {{{
" https://github.com/lambdalisue/fern.vim
highlight! link FernMarkedLine Purple
highlight! link FernMarkedText Purple
highlight! link FernRootSymbol FernRootText
highlight! link FernRootText Orange
highlight! link FernLeafSymbol FernLeafText
highlight! link FernLeafText Fg
highlight! link FernBranchSymbol FernBranchText
highlight! link FernBranchText Green
highlight! link FernWindowSelectIndicator TabLineSel
highlight! link FernWindowSelectStatusLine TabLine
" syn_end }}}
" syn_begin: neo-tree {{{
" https://github.com/nvim-neo-tree/neo-tree.nvim
if !s:configuration.transparent_background
  call intellij_dark#highlight('NeoTreeNormal', s:palette.fg0, s:palette.bg_dim)
  call intellij_dark#highlight('NeoTreeEndOfBuffer', s:palette.bg_dim, s:palette.bg_dim)
  call intellij_dark#highlight('NeoTreeVertSplit', s:palette.bg0, s:palette.bg0)
endif
highlight! link NeoTreeDirectoryIcon IjIconFolder
highlight! link NeoTreeDirectoryName Fg
call intellij_dark#highlight('NeoTreeGitAdded', s:palette.fs_added, s:palette.none)
call intellij_dark#highlight('NeoTreeGitConflict', s:palette.fs_conflict, s:palette.none)
call intellij_dark#highlight('NeoTreeGitDeleted', s:palette.fs_deleted, s:palette.none)
call intellij_dark#highlight('NeoTreeGitIgnored', s:palette.fs_ignored, s:palette.none)
call intellij_dark#highlight('NeoTreeGitModified', s:palette.fs_modified, s:palette.none)
call intellij_dark#highlight('NeoTreeGitUnstaged', s:palette.fs_modified, s:palette.none)
call intellij_dark#highlight('NeoTreeGitUntracked', s:palette.fs_untracked, s:palette.none)
call intellij_dark#highlight('NeoTreeGitStaged', s:palette.fs_added, s:palette.none)
highlight! link NeoTreeDimText Grey
highlight! link NeoTreeIndentMarker NonText
highlight! link NeoTreeNormalNC NeoTreeNormal
highlight! link NeoTreeSignColumn NeoTreeNormal
highlight! link NeoTreeRootName Title
if &background ==# 'light'
  call intellij_dark#highlight('NeoTreeCursorLine', s:palette.none, s:palette.bg0)
endif
" syn_end }}}
" syn_begin: octo {{{
" https://github.com/pwntester/octo.nvim
call intellij_dark#highlight('OctoViewer', s:palette.bg0, s:palette.blue)
call intellij_dark#highlight('OctoGreenFloat', s:palette.green, s:palette.bg3)
call intellij_dark#highlight('OctoRedFloat', s:palette.red, s:palette.bg3)
call intellij_dark#highlight('OctoPurpleFloat', s:palette.purple, s:palette.bg3)
call intellij_dark#highlight('OctoYellowFloat', s:palette.yellow, s:palette.bg3)
call intellij_dark#highlight('OctoBlueFloat', s:palette.blue, s:palette.bg3)
call intellij_dark#highlight('OctoGreyFloat', s:palette.grey1, s:palette.bg3)
call intellij_dark#highlight('OctoBubbleGreen', s:palette.bg0, s:palette.green)
call intellij_dark#highlight('OctoBubbleRed', s:palette.bg0, s:palette.red)
call intellij_dark#highlight('OctoBubblePurple', s:palette.bg0, s:palette.purple)
call intellij_dark#highlight('OctoBubbleYellow', s:palette.bg0, s:palette.yellow)
call intellij_dark#highlight('OctoBubbleBlue', s:palette.bg0, s:palette.blue)
call intellij_dark#highlight('OctoBubbleGrey', s:palette.bg0, s:palette.grey1)
highlight! link OctoGreen Green
highlight! link OctoRed Red
highlight! link OctoPurple Purple
highlight! link OctoYellow Yellow
highlight! link OctoBlue Blue
highlight! link OctoGrey Grey
highlight! link OctoBubbleDelimiterGreen Green
highlight! link OctoBubbleDelimiterRed Red
highlight! link OctoBubbleDelimiterPurple Purple
highlight! link OctoBubbleDelimiterYellow Yellow
highlight! link OctoBubbleDelimiterBlue Blue
highlight! link OctoBubbleDelimiterGrey Grey
" syn_end }}}
" syn_begin: netrw {{{
" https://www.vim.org/scripts/script.php?script_id=1075
highlight! link netrwDir Green
highlight! link netrwClassify Green
highlight! link netrwLink Grey
highlight! link netrwSymLink Fg
highlight! link netrwExe Yellow
highlight! link netrwComment Grey
highlight! link netrwList Aqua
highlight! link netrwHelpCmd Blue
highlight! link netrwCmdSep Grey
highlight! link netrwVersion Orange
" syn_end }}}
" syn_begin: startify/quickmenu {{{
" https://github.com/mhinz/vim-startify
" https://github.com/skywind3000/quickmenu.vim
highlight! link StartifyBracket Grey
highlight! link StartifyFile Fg
highlight! link StartifyNumber Red
highlight! link StartifyPath Green
highlight! link StartifySlash Green
highlight! link StartifySection Yellow
highlight! link StartifyHeader Orange
highlight! link StartifySpecial Grey
highlight! link StartifyFooter Grey
" syn_end }}}
" syn_begin: quickmenu {{{
" https://github.com/skywind3000/quickmenu.vim
highlight! link QuickmenuOption Green
highlight! link QuickmenuNumber Red
highlight! link QuickmenuBracket Grey
highlight! link QuickmenuHelp Green
highlight! link QuickmenuSpecial Purple
highlight! link QuickmenuHeader Orange
" syn_end }}}
" syn_begin: undotree {{{
" https://github.com/mbbill/undotree
call intellij_dark#highlight('UndotreeSavedBig', s:palette.purple, s:palette.none, 'bold')
highlight! link UndotreeNode Orange
highlight! link UndotreeNodeCurrent Red
highlight! link UndotreeSeq Green
highlight! link UndotreeNext Blue
highlight! link UndotreeTimeStamp Grey
highlight! link UndotreeHead Yellow
highlight! link UndotreeBranch Yellow
highlight! link UndotreeCurrent Aqua
highlight! link UndotreeSavedSmall Purple
" syn_end }}}
" syn_begin: NeogitStatus/NeogitCommitView {{{
" https://github.com/TimUntersberger/neogit
highlight! link NeogitNotificationInfo Blue
highlight! link NeogitNotificationWarning Yellow
highlight! link NeogitNotificationError Red
highlight! link NeogitDiffAdd Green
highlight! link NeogitDiffDelete Red
highlight! link NeogitDiffContextHighlight CursorLine
highlight! link NeogitHunkHeaderHighlight TabLine
highlight! link NeogitHunkHeader TabLineFill
highlight! link NeogitCommandCodeNormal Green
highlight! link NeogitCommandCodeError Red
highlight! link NeogitCommitViewHeader diffIndexLine
highlight! link NeogitFilePath diffFile
" syn_end }}}
" syn_begin: dashboard {{{
" https://github.com/glepnir/dashboard-nvim
highlight! link DashboardHeader Yellow
highlight! link DashboardCenter Green
highlight! link DashboardShortcut Red
highlight! link DashboardFooter Orange
" syn_end }}}
" syn_begin: markdown {{{
" builtin: {{{
call intellij_dark#highlight('markdownH1', s:palette.red, s:palette.none, 'bold')
call intellij_dark#highlight('markdownH2', s:palette.orange, s:palette.none, 'bold')
call intellij_dark#highlight('markdownH3', s:palette.yellow, s:palette.none, 'bold')
call intellij_dark#highlight('markdownH4', s:palette.green, s:palette.none, 'bold')
call intellij_dark#highlight('markdownH5', s:palette.blue, s:palette.none, 'bold')
call intellij_dark#highlight('markdownH6', s:palette.purple, s:palette.none, 'bold')
call intellij_dark#highlight('markdownItalic', s:palette.none, s:palette.none, 'italic')
call intellij_dark#highlight('markdownBold', s:palette.none, s:palette.none, 'bold')
call intellij_dark#highlight('markdownItalicDelimiter', s:palette.grey1, s:palette.none, 'italic')
highlight! link markdownUrl TSURI
highlight! link markdownCode Green
highlight! link markdownCodeBlock Aqua
highlight! link markdownCodeDelimiter Aqua
highlight! link markdownBlockquote Grey
highlight! link markdownListMarker Red
highlight! link markdownOrderedListMarker Red
highlight! link markdownRule Purple
highlight! link markdownHeadingRule Grey
highlight! link markdownUrlDelimiter Grey
highlight! link markdownLinkDelimiter Grey
highlight! link markdownLinkTextDelimiter Grey
highlight! link markdownHeadingDelimiter Grey
highlight! link markdownLinkText Purple
highlight! link markdownUrlTitleDelimiter Green
highlight! link markdownIdDeclaration markdownLinkText
highlight! link markdownBoldDelimiter Grey
highlight! link markdownId Yellow
" }}}
" vim-markdown: https://github.com/gabrielelana/vim-markdown {{{
call intellij_dark#highlight('mkdURL', s:palette.blue, s:palette.none, 'underline')
call intellij_dark#highlight('mkdInlineURL', s:palette.purple, s:palette.none, 'underline')
call intellij_dark#highlight('mkdItalic', s:palette.grey1, s:palette.none, 'italic')
highlight! link mkdCodeDelimiter Aqua
highlight! link mkdBold Grey
highlight! link mkdLink Purple
highlight! link mkdHeading Grey
highlight! link mkdListItem Red
highlight! link mkdRule Purple
highlight! link mkdDelimiter Grey
highlight! link mkdId Yellow
" }}}
" nvim-treesitter/nvim-treesitter {{{
if has('nvim-0.8')
  highlight! link @markup.heading.1.markdown markdownH1
  highlight! link @markup.heading.2.markdown markdownH2
  highlight! link @markup.heading.3.markdown markdownH3
  highlight! link @markup.heading.4.markdown markdownH4
  highlight! link @markup.heading.5.markdown markdownH5
  highlight! link @markup.heading.6.markdown markdownH6
  highlight! link @markup.heading.1.marker.markdown @conceal
  highlight! link @markup.heading.2.marker.markdown @conceal
  highlight! link @markup.heading.3.marker.markdown @conceal
  highlight! link @markup.heading.4.marker.markdown @conceal
  highlight! link @markup.heading.5.marker.markdown @conceal
  highlight! link @markup.heading.6.marker.markdown @conceal
  if !has('nvim-0.10')
    call intellij_dark#highlight('@markup.italic', s:palette.none, s:palette.none, 'italic')
    call intellij_dark#highlight('@markup.strikethrough', s:palette.none, s:palette.none, 'strikethrough')
  endif
endif
" }}}
" syn_end }}}
" syn_begin: vimwiki {{{
call intellij_dark#highlight('VimwikiHeader1', s:palette.red, s:palette.none, 'bold')
call intellij_dark#highlight('VimwikiHeader2', s:palette.orange, s:palette.none, 'bold')
call intellij_dark#highlight('VimwikiHeader3', s:palette.yellow, s:palette.none, 'bold')
call intellij_dark#highlight('VimwikiHeader4', s:palette.green, s:palette.none, 'bold')
call intellij_dark#highlight('VimwikiHeader5', s:palette.blue, s:palette.none, 'bold')
call intellij_dark#highlight('VimwikiHeader6', s:palette.purple, s:palette.none, 'bold')
call intellij_dark#highlight('VimwikiLink', s:palette.blue, s:palette.none, 'underline')
call intellij_dark#highlight('VimwikiItalic', s:palette.none, s:palette.none, 'italic')
call intellij_dark#highlight('VimwikiBold', s:palette.none, s:palette.none, 'bold')
call intellij_dark#highlight('VimwikiUnderline', s:palette.none, s:palette.none, 'underline')
highlight! link VimwikiList Red
highlight! link VimwikiTag Aqua
highlight! link VimwikiCode Green
highlight! link VimwikiHR Yellow
highlight! link VimwikiHeaderChar Grey
highlight! link VimwikiMarkers Grey
highlight! link VimwikiPre Green
highlight! link VimwikiPreDelim Green
highlight! link VimwikiNoExistsLink Red
" syn_end }}}
" syn_begin: rst {{{
" builtin: https://github.com/marshallward/vim-restructuredtext {{{
call intellij_dark#highlight('rstStandaloneHyperlink', s:palette.purple, s:palette.none, 'underline')
highlight! link rstSubstitutionReference Blue
highlight! link rstInterpretedTextOrHyperlinkReference Aqua
highlight! link rstTableLines Grey
" }}}
" syn_end }}}
" syn_begin: tex {{{
" builtin: http://www.drchip.org/astronaut/vim/index.html#SYNTAX_TEX {{{
highlight! link texStatement Green
highlight! link texOnlyMath Grey
highlight! link texDefName Yellow
highlight! link texNewCmd Orange
highlight! link texCmdName Blue
highlight! link texBeginEnd Red
highlight! link texBeginEndName Blue
highlight! link texDocType Purple
highlight! link texDocTypeArgs Orange
highlight! link texDelimiter Conceal
" }}}
" vimtex: https://github.com/lervag/vimtex {{{
highlight! link texCmd Green
highlight! link texCmdClass Purple
highlight! link texCmdTitle Purple
highlight! link texCmdAuthor Purple
highlight! link texCmdPart Purple
highlight! link texCmdBib Purple
highlight! link texCmdPackage Yellow
highlight! link texCmdNew Yellow
highlight! link texArgNew Orange
highlight! link texPartArgTitle BlueItalic
highlight! link texFileArg BlueItalic
highlight! link texEnvArgName BlueItalic
highlight! link texMathEnvArgName BlueItalic
highlight! link texTitleArg BlueItalic
highlight! link texAuthorArg BlueItalic
" }}}
" syn_end }}}
" syn_begin: html/markdown/javascriptreact/typescriptreact {{{
" builtin: https://notabug.org/jorgesumle/vim-html-syntax {{{
call intellij_dark#highlight('htmlH1', s:palette.red, s:palette.none, 'bold')
call intellij_dark#highlight('htmlH2', s:palette.orange, s:palette.none, 'bold')
call intellij_dark#highlight('htmlH3', s:palette.yellow, s:palette.none, 'bold')
call intellij_dark#highlight('htmlH4', s:palette.green, s:palette.none, 'bold')
call intellij_dark#highlight('htmlH5', s:palette.blue, s:palette.none, 'bold')
call intellij_dark#highlight('htmlH6', s:palette.purple, s:palette.none, 'bold')
call intellij_dark#highlight('htmlLink', s:palette.none, s:palette.none, 'underline')
call intellij_dark#highlight('htmlBold', s:palette.none, s:palette.none, 'bold')
call intellij_dark#highlight('htmlBoldUnderline', s:palette.none, s:palette.none, 'bold,underline')
call intellij_dark#highlight('htmlBoldItalic', s:palette.none, s:palette.none, 'bold,italic')
call intellij_dark#highlight('htmlBoldUnderlineItalic', s:palette.none, s:palette.none, 'bold,underline,italic')
call intellij_dark#highlight('htmlUnderline', s:palette.none, s:palette.none, 'underline')
call intellij_dark#highlight('htmlUnderlineItalic', s:palette.none, s:palette.none, 'underline,italic')
call intellij_dark#highlight('htmlItalic', s:palette.none, s:palette.none, 'italic')
highlight! link htmlTag Blue
highlight! link htmlEndTag Fg
highlight! link htmlTagN OrangeItalic
highlight! link htmlTagName OrangeItalic
highlight! link htmlArg Green
highlight! link htmlScriptTag Aqua
highlight! link htmlSpecialTagName OrangeItalic
" }}}
" nvim-treesitter/nvim-treesitter {{{
highlight! link htmlTSText TSNone
if has('nvim-0.8')
  highlight! link @text.html htmlTSText
endif
" }}}
" syn_end }}}
" syn_begin: xml {{{
" builtin: https://github.com/chrisbra/vim-xml-ftplugin {{{
highlight! link xmlTag Blue
highlight! link xmlEndTag Fg
highlight! link xmlTagName OrangeItalic
highlight! link xmlEqual Orange
highlight! link xmlAttrib Green
highlight! link xmlEntity Orange
highlight! link xmlEntityPunct Orange
highlight! link xmlDocTypeDecl Grey
highlight! link xmlDocTypeKeyword AquaItalic
highlight! link xmlCdataStart Grey
highlight! link xmlCdataCdata Aqua
" }}}
" syn_end }}}
" syn_begin: css/scss/sass/less {{{
" builtin: https://github.com/JulesWang/css.vim {{{
highlight! link cssAttrComma Fg
highlight! link cssBraces Fg
highlight! link cssTagName AquaItalic
highlight! link cssClassNameDot Orange
highlight! link cssClassName OrangeItalic
highlight! link cssFunctionName Fg
highlight! link cssAttr Orange
highlight! link cssProp Green
highlight! link cssCommonAttr Fg
highlight! link cssPseudoClassId Fg
highlight! link cssPseudoClassFn Blue
highlight! link cssPseudoClass Aqua
highlight! link cssImportant OrangeItalic
highlight! link cssSelectorOp Orange
highlight! link cssSelectorOp2 Orange
highlight! link cssColor Blue
highlight! link cssAttributeSelector Green
highlight! link cssUnitDecorators Orange
highlight! link cssValueLength Blue
highlight! link cssValueInteger Blue
highlight! link cssValueNumber Blue
highlight! link cssValueAngle Blue
highlight! link cssValueTime Blue
highlight! link cssValueFrequency Blue
highlight! link cssVendor Grey
highlight! link cssNoise Grey
" }}}
" syn_end }}}
" syn_begin: scss {{{
" scss-syntax: https://github.com/cakebaker/scss-syntax.vim {{{
highlight! link scssMixinName Fg
highlight! link scssSelectorChar Orange
highlight! link scssSelectorName OrangeItalic
highlight! link scssInterpolationDelimiter Blue
highlight! link scssVariableValue Blue
highlight! link scssNull Aqua
highlight! link scssBoolean Aqua
highlight! link scssVariableAssignment Grey
highlight! link scssForKeyword AquaItalic
highlight! link scssAttribute Orange
highlight! link scssFunctionName Fg
" }}}
" syn_end }}}
" syn_begin: sass {{{
" builtin: {{{
highlight! link sassProperty Green
highlight! link sassAmpersand Orange
highlight! link sassClass OrangeItalic
highlight! link sassClassChar Orange
highlight! link sassMixing AquaItalic
highlight! link sassMixinName Orange
highlight! link sassCssAttribute Fg
highlight! link sassInterpolationDelimiter Blue
highlight! link sassFunction Fg
highlight! link sassControl OrangeItalic
highlight! link sassFor OrangeItalic
highlight! link sassFunctionName BlueBold
" }}}
" syn_end }}}
" syn_begin: less {{{
" vim-less: https://github.com/groenewege/vim-less {{{
highlight! link lessMixinChar Grey
highlight! link lessClass OrangeItalic
highlight! link lessVariable Fg
highlight! link lessAmpersandChar Orange
highlight! link lessFunction Fg
" }}}
" syn_end }}}
" syn_begin: javascript/javascriptreact {{{
" builtin: http://www.fleiner.com/vim/syntax/javascript.vim {{{
highlight! link javaScriptNull Green
highlight! link javaScriptIdentifier Orange
highlight! link javaScriptParens Fg
highlight! link javaScriptBraces Fg
highlight! link javaScriptGlobal Aqua
highlight! link javaScriptMessage Fg
highlight! link javaScriptFunction OrangeItalic
highlight! link javaScriptOperator Orange
highlight! link javaScriptMember Green
" }}}
" vim-javascript: https://github.com/pangloss/vim-javascript {{{
highlight! link jsThis Aqua
highlight! link jsUndefined Green
highlight! link jsNull Green
highlight! link jsNan Green
highlight! link jsSuper Aqua
highlight! link jsPrototype Aqua
highlight! link jsFunction OrangeItalic
highlight! link jsGlobalNodeObjects AquaItalic
highlight! link jsGlobalObjects Fg
highlight! link jsArrowFunction Aqua
highlight! link jsArrowFuncArgs Fg
highlight! link jsFuncArgs Fg
highlight! link jsObjectProp Green
highlight! link jsVariableDef Fg
highlight! link jsObjectKey Green
highlight! link jsParen Fg
highlight! link jsParenIfElse Fg
highlight! link jsParenRepeat Fg
highlight! link jsParenSwitch Fg
highlight! link jsParenCatch Fg
highlight! link jsBracket Fg
highlight! link jsBlockLabel Green
highlight! link jsFunctionKey BlueBold
highlight! link jsClassDefinition Fg
highlight! link jsDot Grey
highlight! link jsDestructuringBlock Fg
highlight! link jsSpreadExpression Aqua
highlight! link jsSpreadOperator Blue
highlight! link jsModuleKeyword Fg
highlight! link jsObjectValue Fg
highlight! link jsTemplateExpression Fg
highlight! link jsTemplateBraces Fg
highlight! link jsClassMethodType Orange
" }}}
" nvim-treesitter/nvim-treesitter {{{
if has('nvim-0.9')
  highlight! link @lsp.typemod.variable.defaultLibrary.javascript TSConstBuiltin
  highlight! link @lsp.typemod.variable.defaultLibrary.javascriptreact TSConstBuiltin
endif
" }}}
" yajs: https://github.com/othree/yajs.vim {{{
highlight! link javascriptEndColons Fg
highlight! link javascriptOpSymbol Orange
highlight! link javascriptOpSymbols Orange
highlight! link javascriptIdentifierName Fg
highlight! link javascriptVariable Orange
highlight! link javascriptObjectLabel Green
highlight! link javascriptObjectLabelColon Grey
highlight! link javascriptPropertyNameString Green
highlight! link javascriptFuncArg Fg
highlight! link javascriptIdentifier Aqua
highlight! link javascriptArrowFunc Aqua
highlight! link javascriptTemplate Fg
highlight! link javascriptTemplateSubstitution Fg
highlight! link javascriptTemplateSB Fg
highlight! link javascriptNodeGlobal AquaItalic
highlight! link javascriptDocTags AquaItalic
highlight! link javascriptDocNotation Aqua
highlight! link javascriptClassSuper Aqua
highlight! link javascriptClassName Fg
highlight! link javascriptClassSuperName Fg
highlight! link javascriptBrackets Fg
highlight! link javascriptBraces Fg
highlight! link javascriptLabel Aqua
highlight! link javascriptDotNotation Grey
highlight! link javascriptGlobalArrayDot Grey
highlight! link javascriptGlobalBigIntDot Grey
highlight! link javascriptGlobalDateDot Grey
highlight! link javascriptGlobalJSONDot Grey
highlight! link javascriptGlobalMathDot Grey
highlight! link javascriptGlobalNumberDot Grey
highlight! link javascriptGlobalObjectDot Grey
highlight! link javascriptGlobalPromiseDot Grey
highlight! link javascriptGlobalRegExpDot Grey
highlight! link javascriptGlobalStringDot Grey
highlight! link javascriptGlobalSymbolDot Grey
highlight! link javascriptGlobalURLDot Grey
highlight! link javascriptMethod BlueBold
highlight! link javascriptMethodName BlueBold
highlight! link javascriptObjectMethodName BlueBold
highlight! link javascriptGlobalMethod BlueBold
highlight! link javascriptDOMStorageMethod BlueBold
highlight! link javascriptFileMethod BlueBold
highlight! link javascriptFileReaderMethod BlueBold
highlight! link javascriptFileListMethod BlueBold
highlight! link javascriptBlobMethod BlueBold
highlight! link javascriptURLStaticMethod BlueBold
highlight! link javascriptNumberStaticMethod BlueBold
highlight! link javascriptNumberMethod BlueBold
highlight! link javascriptDOMNodeMethod BlueBold
highlight! link javascriptES6BigIntStaticMethod BlueBold
highlight! link javascriptBOMWindowMethod BlueBold
highlight! link javascriptHeadersMethod BlueBold
highlight! link javascriptRequestMethod BlueBold
highlight! link javascriptResponseMethod BlueBold
highlight! link javascriptES6SetMethod BlueBold
highlight! link javascriptReflectMethod BlueBold
highlight! link javascriptPaymentMethod BlueBold
highlight! link javascriptPaymentResponseMethod BlueBold
highlight! link javascriptTypedArrayStaticMethod BlueBold
highlight! link javascriptGeolocationMethod BlueBold
highlight! link javascriptES6MapMethod BlueBold
highlight! link javascriptServiceWorkerMethod BlueBold
highlight! link javascriptCacheMethod BlueBold
highlight! link javascriptFunctionMethod BlueBold
highlight! link javascriptXHRMethod BlueBold
highlight! link javascriptBOMNavigatorMethod BlueBold
highlight! link javascriptServiceWorkerMethod BlueBold
highlight! link javascriptDOMEventTargetMethod BlueBold
highlight! link javascriptDOMEventMethod BlueBold
highlight! link javascriptIntlMethod BlueBold
highlight! link javascriptDOMDocMethod BlueBold
highlight! link javascriptStringStaticMethod BlueBold
highlight! link javascriptStringMethod BlueBold
highlight! link javascriptSymbolStaticMethod BlueBold
highlight! link javascriptRegExpMethod BlueBold
highlight! link javascriptObjectStaticMethod BlueBold
highlight! link javascriptObjectMethod BlueBold
highlight! link javascriptBOMLocationMethod BlueBold
highlight! link javascriptJSONStaticMethod BlueBold
highlight! link javascriptGeneratorMethod BlueBold
highlight! link javascriptEncodingMethod BlueBold
highlight! link javascriptPromiseStaticMethod BlueBold
highlight! link javascriptPromiseMethod BlueBold
highlight! link javascriptBOMHistoryMethod BlueBold
highlight! link javascriptDOMFormMethod BlueBold
highlight! link javascriptClipboardMethod BlueBold
highlight! link javascriptTypedArrayStaticMethod BlueBold
highlight! link javascriptBroadcastMethod BlueBold
highlight! link javascriptDateStaticMethod BlueBold
highlight! link javascriptDateMethod BlueBold
highlight! link javascriptConsoleMethod BlueBold
highlight! link javascriptArrayStaticMethod BlueBold
highlight! link javascriptArrayMethod BlueBold
highlight! link javascriptMathStaticMethod BlueBold
highlight! link javascriptSubtleCryptoMethod BlueBold
highlight! link javascriptCryptoMethod BlueBold
highlight! link javascriptProp Green
highlight! link javascriptBOMWindowProp Green
highlight! link javascriptDOMStorageProp Green
highlight! link javascriptFileReaderProp Green
highlight! link javascriptURLUtilsProp Green
highlight! link javascriptNumberStaticProp Green
highlight! link javascriptDOMNodeProp Green
highlight! link javascriptRequestProp Green
highlight! link javascriptResponseProp Green
highlight! link javascriptES6SetProp Green
highlight! link javascriptPaymentProp Green
highlight! link javascriptPaymentResponseProp Green
highlight! link javascriptPaymentAddressProp Green
highlight! link javascriptPaymentShippingOptionProp Green
highlight! link javascriptTypedArrayStaticProp Green
highlight! link javascriptServiceWorkerProp Green
highlight! link javascriptES6MapProp Green
highlight! link javascriptRegExpStaticProp Green
highlight! link javascriptRegExpProp Green
highlight! link javascriptXHRProp Green
highlight! link javascriptBOMNavigatorProp BlueBold
highlight! link javascriptDOMEventProp Green
highlight! link javascriptBOMNetworkProp Green
highlight! link javascriptDOMDocProp Green
highlight! link javascriptSymbolStaticProp Green
highlight! link javascriptSymbolProp Green
highlight! link javascriptBOMLocationProp Green
highlight! link javascriptEncodingProp Green
highlight! link javascriptCryptoProp Green
highlight! link javascriptBOMHistoryProp Green
highlight! link javascriptDOMFormProp Green
highlight! link javascriptDataViewProp Green
highlight! link javascriptBroadcastProp Green
highlight! link javascriptMathStaticProp Green
" }}}
" vim-jsx-pretty: https://github.com/maxmellon/vim-jsx-pretty {{{
highlight! link jsxTagName OrangeItalic
highlight! link jsxOpenPunct Blue
highlight! link jsxClosePunct Fg
highlight! link jsxEscapeJs Fg
highlight! link jsxAttrib Green
" }}}
" syn_end }}}
" syn_begin: typescript/typescriptreact {{{
" vim-typescript: https://github.com/leafgarland/typescript-vim {{{
highlight! link typescriptSource AquaItalic
highlight! link typescriptMessage Fg
highlight! link typescriptGlobalObjects Green
highlight! link typescriptInterpolation Fg
highlight! link typescriptInterpolationDelimiter Fg
highlight! link typescriptBraces Fg
highlight! link typescriptParens Fg
" }}}
" yats: https:github.com/HerringtonDarkholme/yats.vim {{{
highlight! link typescriptMethodAccessor OrangeItalic
highlight! link typescriptVariable Orange
highlight! link typescriptVariableDeclaration Fg
highlight! link typescriptTypeReference Fg
highlight! link typescriptBraces Fg
highlight! link typescriptEnumKeyword OrangeItalic
highlight! link typescriptEnum Fg
highlight! link typescriptIdentifierName Green
highlight! link typescriptProp Green
highlight! link typescriptCall Fg
highlight! link typescriptInterfaceName Fg
highlight! link typescriptEndColons Fg
highlight! link typescriptMember Green
highlight! link typescriptMemberOptionality Orange
highlight! link typescriptObjectLabel Green
highlight! link typescriptArrowFunc Aqua
highlight! link typescriptAbstract Orange
highlight! link typescriptObjectColon Grey
highlight! link typescriptTypeAnnotation Grey
highlight! link typescriptAssign Orange
highlight! link typescriptBinaryOp Orange
highlight! link typescriptUnaryOp Orange
highlight! link typescriptFuncComma Fg
highlight! link typescriptClassName Fg
highlight! link typescriptClassHeritage Fg
highlight! link typescriptInterfaceHeritage Fg
highlight! link typescriptIdentifier Aqua
highlight! link typescriptGlobal Aqua
highlight! link typescriptOperator OrangeItalic
highlight! link typescriptNodeGlobal AquaItalic
highlight! link typescriptExport AquaItalic
highlight! link typescriptDefaultParam Orange
highlight! link typescriptImport AquaItalic
highlight! link typescriptTypeParameter Fg
highlight! link typescriptReadonlyModifier Orange
highlight! link typescriptAccessibilityModifier Orange
highlight! link typescriptAmbientDeclaration OrangeItalic
highlight! link typescriptTemplateSubstitution Fg
highlight! link typescriptTemplateSB Fg
highlight! link typescriptExceptions OrangeItalic
highlight! link typescriptCastKeyword OrangeItalic
highlight! link typescriptOptionalMark Orange
highlight! link typescriptNull Green
highlight! link typescriptMappedIn OrangeItalic
highlight! link typescriptFuncTypeArrow Aqua
highlight! link typescriptTernaryOp Orange
highlight! link typescriptParenExp Fg
highlight! link typescriptIndexExpr Fg
highlight! link typescriptDotNotation Grey
highlight! link typescriptGlobalNumberDot Grey
highlight! link typescriptGlobalStringDot Grey
highlight! link typescriptGlobalArrayDot Grey
highlight! link typescriptGlobalObjectDot Grey
highlight! link typescriptGlobalSymbolDot Grey
highlight! link typescriptGlobalMathDot Grey
highlight! link typescriptGlobalDateDot Grey
highlight! link typescriptGlobalJSONDot Grey
highlight! link typescriptGlobalRegExpDot Grey
highlight! link typescriptGlobalPromiseDot Grey
highlight! link typescriptGlobalURLDot Grey
highlight! link typescriptGlobalMethod BlueBold
highlight! link typescriptDOMStorageMethod BlueBold
highlight! link typescriptFileMethod BlueBold
highlight! link typescriptFileReaderMethod BlueBold
highlight! link typescriptFileListMethod BlueBold
highlight! link typescriptBlobMethod BlueBold
highlight! link typescriptURLStaticMethod BlueBold
highlight! link typescriptNumberStaticMethod BlueBold
highlight! link typescriptNumberMethod BlueBold
highlight! link typescriptDOMNodeMethod BlueBold
highlight! link typescriptPaymentMethod BlueBold
highlight! link typescriptPaymentResponseMethod BlueBold
highlight! link typescriptHeadersMethod BlueBold
highlight! link typescriptRequestMethod BlueBold
highlight! link typescriptResponseMethod BlueBold
highlight! link typescriptES6SetMethod BlueBold
highlight! link typescriptReflectMethod BlueBold
highlight! link typescriptBOMWindowMethod BlueBold
highlight! link typescriptGeolocationMethod BlueBold
highlight! link typescriptServiceWorkerMethod BlueBold
highlight! link typescriptCacheMethod BlueBold
highlight! link typescriptES6MapMethod BlueBold
highlight! link typescriptFunctionMethod BlueBold
highlight! link typescriptRegExpMethod BlueBold
highlight! link typescriptXHRMethod BlueBold
highlight! link typescriptBOMNavigatorMethod BlueBold
highlight! link typescriptServiceWorkerMethod BlueBold
highlight! link typescriptIntlMethod BlueBold
highlight! link typescriptDOMEventTargetMethod BlueBold
highlight! link typescriptDOMEventMethod BlueBold
highlight! link typescriptDOMDocMethod BlueBold
highlight! link typescriptStringStaticMethod BlueBold
highlight! link typescriptStringMethod BlueBold
highlight! link typescriptSymbolStaticMethod BlueBold
highlight! link typescriptObjectStaticMethod BlueBold
highlight! link typescriptObjectMethod BlueBold
highlight! link typescriptJSONStaticMethod BlueBold
highlight! link typescriptEncodingMethod BlueBold
highlight! link typescriptBOMLocationMethod BlueBold
highlight! link typescriptPromiseStaticMethod BlueBold
highlight! link typescriptPromiseMethod BlueBold
highlight! link typescriptSubtleCryptoMethod BlueBold
highlight! link typescriptCryptoMethod BlueBold
highlight! link typescriptBOMHistoryMethod BlueBold
highlight! link typescriptDOMFormMethod BlueBold
highlight! link typescriptConsoleMethod BlueBold
highlight! link typescriptDateStaticMethod BlueBold
highlight! link typescriptDateMethod BlueBold
highlight! link typescriptArrayStaticMethod BlueBold
highlight! link typescriptArrayMethod BlueBold
highlight! link typescriptMathStaticMethod BlueBold
highlight! link typescriptStringProperty Green
highlight! link typescriptDOMStorageProp Green
highlight! link typescriptFileReaderProp Green
highlight! link typescriptURLUtilsProp Green
highlight! link typescriptNumberStaticProp Green
highlight! link typescriptDOMNodeProp Green
highlight! link typescriptBOMWindowProp Green
highlight! link typescriptRequestProp Green
highlight! link typescriptResponseProp Green
highlight! link typescriptPaymentProp Green
highlight! link typescriptPaymentResponseProp Green
highlight! link typescriptPaymentAddressProp Green
highlight! link typescriptPaymentShippingOptionProp Green
highlight! link typescriptES6SetProp Green
highlight! link typescriptServiceWorkerProp Green
highlight! link typescriptES6MapProp Green
highlight! link typescriptRegExpStaticProp Green
highlight! link typescriptRegExpProp Green
highlight! link typescriptBOMNavigatorProp BlueBold
highlight! link typescriptXHRProp Green
highlight! link typescriptDOMEventProp Green
highlight! link typescriptDOMDocProp Green
highlight! link typescriptBOMNetworkProp Green
highlight! link typescriptSymbolStaticProp Green
highlight! link typescriptEncodingProp Green
highlight! link typescriptBOMLocationProp Green
highlight! link typescriptCryptoProp Green
highlight! link typescriptDOMFormProp Green
highlight! link typescriptBOMHistoryProp Green
highlight! link typescriptMathStaticProp Green
" }}}
" nvim-treesitter/nvim-treesitter {{{
highlight! link tsxTSConstructor TSType
if has('nvim-0.8')
  highlight! link @constructor.tsx tsxTSConstructor
  highlight! link @punctuation.special.typescript TSOperator
  highlight! link @punctuation.special.tsx TSOperator
endif
if has('nvim-0.9')
  highlight! link @lsp.typemod.variable.defaultLibrary.typescript TSConstBuiltin
  highlight! link @lsp.typemod.variable.defaultLibrary.typescriptreact TSConstBuiltin
endif
" }}}
" syn_end }}}
" syn_begin: dart {{{
" dart-lang: https://github.com/dart-lang/dart-vim-plugin {{{
highlight! link dartCoreClasses Green
highlight! link dartTypeName Green
highlight! link dartInterpolation Fg
highlight! link dartTypeDef OrangeItalic
highlight! link dartClassDecl OrangeItalic
highlight! link dartLibrary AquaItalic
highlight! link dartMetadata Fg
" }}}
" syn_end }}}
" syn_begin: coffee {{{
" vim-coffee-script: https://github.com/kchmck/vim-coffee-script {{{
highlight! link coffeeExtendedOp Orange
highlight! link coffeeSpecialOp Fg
highlight! link coffeeDotAccess Grey
highlight! link coffeeCurly Fg
highlight! link coffeeParen Fg
highlight! link coffeeBracket Fg
highlight! link coffeeParens Fg
highlight! link coffeeBrackets Fg
highlight! link coffeeCurlies Fg
highlight! link coffeeOperator OrangeItalic
highlight! link coffeeStatement Orange
highlight! link coffeeSpecialIdent Aqua
highlight! link coffeeObject Aqua
highlight! link coffeeObjAssign Green
" }}}
" syn_end }}}
" syn_begin: purescript {{{
" purescript-vim: https://github.com/purescript-contrib/purescript-vim {{{
highlight! link purescriptModuleKeyword AquaItalic
highlight! link purescriptModule Green
highlight! link purescriptModuleParams Fg
highlight! link purescriptAsKeyword OrangeItalic
highlight! link purescriptHidingKeyword OrangeItalic
highlight! link purescriptWhere OrangeItalic
highlight! link purescriptIdentifier Fg
highlight! link purescriptFunction Fg
highlight! link purescriptType Green
" }}}
" syn_end }}}
" syn_begin: c/cpp/objc/objcpp {{{
" vim-cpp-enhanced-highlight: https://github.com/octol/vim-cpp-enhanced-highlight {{{
highlight! link cppSTLnamespace Aqua
highlight! link cppSTLtype Fg
highlight! link cppAccess AquaItalic
highlight! link cppStructure OrangeItalic
highlight! link cppSTLios Green
highlight! link cppSTLiterator AquaItalic
highlight! link cppSTLexception Aqua
" }}}
" vim-cpp-modern: https://github.com/bfrg/vim-cpp-modern {{{
highlight! link cppSTLVariable Green
" }}}
" chromatica: https://github.com/arakashic/chromatica.nvim {{{
highlight! link Member TSVariable
highlight! link Variable TSVariable
highlight! link Namespace TSNamespace
highlight! link EnumConstant TSNumber
highlight! link chromaticaException TSException
highlight! link chromaticaCast TSLabel
highlight! link OperatorOverload TSOperator
highlight! link AccessQual TSOperator
highlight! link Linkage TSOperator
highlight! link AutoType TSType
" }}}
" vim-lsp-cxx-highlight https://github.com/jackguo380/vim-lsp-cxx-highlight {{{
highlight! link LspCxxHlSkippedRegion Grey
highlight! link LspCxxHlSkippedRegionBeginEnd TSKeyword
highlight! link LspCxxHlGroupEnumConstant Fg
highlight! link LspCxxHlGroupNamespace TSNamespace
highlight! link LspCxxHlGroupMemberVariable TSVariable
" }}}
" syn_end }}}
" syn_begin: objc {{{
" builtin: {{{
highlight! link objcModuleImport AquaItalic
highlight! link objcException OrangeItalic
highlight! link objcProtocolList Green
highlight! link objcObjDef AquaItalic
highlight! link objcDirective OrangeItalic
highlight! link objcPropertyAttribute Orange
highlight! link objcHiddenArgument Green
" }}}
" syn_end }}}
" syn_begin: cs {{{
" builtin: https://github.com/nickspoons/vim-cs {{{
highlight! link csUnspecifiedStatement AquaItalic
highlight! link csStorage OrangeItalic
highlight! link csClass OrangeItalic
highlight! link csNewType Green
highlight! link csContextualStatement AquaItalic
highlight! link csInterpolationDelimiter Fg
highlight! link csInterpolation Fg
highlight! link csEndColon Fg
" }}}
" syn_end }}}
" syn_begin: python {{{
" builtin: {{{
highlight! link pythonBuiltin Fg
highlight! link pythonExceptions Aqua
highlight! link pythonDecoratorName Fg
" }}}
" python-syntax: https://github.com/vim-python/python-syntax {{{
highlight! link pythonExClass Aqua
highlight! link pythonBuiltinType Fg
highlight! link pythonBuiltinObj Fg
highlight! link pythonDottedName AquaItalic
highlight! link pythonBuiltinFunc BlueBold
highlight! link pythonFunction GreenBold
highlight! link pythonDecorator Orange
highlight! link pythonInclude Include
highlight! link pythonImport PreProc
highlight! link pythonRun Fg
highlight! link pythonCoding Grey
highlight! link pythonOperator Orange
highlight! link pythonConditional OrangeItalic
highlight! link pythonRepeat OrangeItalic
highlight! link pythonException OrangeItalic
highlight! link pythonNone Green
highlight! link pythonDot Grey
" }}}
" semshi: https://github.com/numirias/semshi {{{
call intellij_dark#highlight('semshiUnresolved', s:palette.yellow, s:palette.none, 'undercurl')
highlight! link semshiImported TSInclude
highlight! link semshiParameter TSParameter
highlight! link semshiParameterUnused Grey
highlight! link semshiSelf TSVariableBuiltin
highlight! link semshiGlobal TSType
highlight! link semshiBuiltin TSTypeBuiltin
highlight! link semshiAttribute TSAttribute
highlight! link semshiLocal TSKeyword
highlight! link semshiFree TSKeyword
highlight! link semshiSelected CurrentWord
highlight! link semshiErrorSign RedSign
highlight! link semshiErrorChar RedSign
" }}}
" syn_end }}}
" syn_begin: lua {{{
" builtin: {{{
highlight! link luaFunc BlueBold
highlight! link luaFunction Green
highlight! link luaTable Fg
highlight! link luaIn OrangeItalic
" }}}
" vim-lua: https://github.com/tbastos/vim-lua {{{
highlight! link luaFuncCall BlueBold
highlight! link luaLocal Orange
highlight! link luaSpecialValue BlueBold
highlight! link luaBraces Fg
highlight! link luaBuiltIn Aqua
highlight! link luaNoise Grey
highlight! link luaLabel Aqua
highlight! link luaFuncTable Fg
highlight! link luaFuncArgName Fg
highlight! link luaEllipsis Orange
highlight! link luaDocTag Blue
" }}}
" nvim-treesitter/nvim-treesitter {{{
highlight! link luaTSConstructor luaBraces
if has('nvim-0.8')
  highlight! link @constructor.lua luaTSConstructor
endif
" }}}
" syn_end }}}
" syn_begin: moon {{{
" moonscript-vim: https://github.com/leafo/moonscript-vim {{{
highlight! link moonInterpDelim Fg
highlight! link moonInterp Fg
highlight! link moonFunction Blue
highlight! link moonLuaFunc GreenBold
highlight! link moonSpecialVar Aqua
highlight! link moonObject Fg
highlight! link moonDotAccess Grey
" }}}
" syn_end }}}
" syn_begin: java {{{
" builtin: {{{
highlight! link javaClassDecl Orange
highlight! link javaMethodDecl Orange
highlight! link javaVarArg Fg
highlight! link javaAnnotation IjAnnotation
highlight! link javaUserLabel Aqua
highlight! link javaTypedef Orange
highlight! link javaDocComment IjDocComment
highlight! link javaCommentTitle IjDocComment
highlight! link javaDocTags IjDocTag
highlight! link javaDocParam Fg
highlight! link javaParen Fg
highlight! link javaParen1 Fg
highlight! link javaParen2 Fg
highlight! link javaParen3 Fg
highlight! link javaParen4 Fg
highlight! link javaParen5 Fg
" }}}
" syn_end }}}
" syn_begin: kotlin {{{
" kotlin-vim: https://github.com/udalov/kotlin-vim {{{
highlight! link ktSimpleInterpolation Fg
highlight! link ktComplexInterpolation Fg
highlight! link ktComplexInterpolationBrace Fg
highlight! link ktStructure OrangeItalic
highlight! link ktKeyword Green
" }}}
" syn_end }}}
" syn_begin: scala {{{
" builtin: https://github.com/derekwyatt/vim-scala {{{
highlight! link scalaNameDefinition Green
highlight! link scalaInterpolationBoundary Fg
highlight! link scalaInterpolation Fg
highlight! link scalaTypeOperator Orange
highlight! link scalaOperator Orange
highlight! link scalaKeywordModifier Orange
" }}}
" syn_end }}}
" syn_begin: go {{{
" builtin: https://github.com/fatih/vim-go {{{
highlight! link goPackage Define
highlight! link goImport Include
highlight! link goVar OrangeItalic
highlight! link goConst goVar
highlight! link goType Fg
highlight! link goSignedInts goType
highlight! link goUnsignedInts goType
highlight! link goFloats goType
highlight! link goComplexes goType
highlight! link goVarDefs Green
highlight! link goDeclType OrangeItalic
highlight! link goFunctionCall Function
highlight! link goPredefinedIdentifiers Green
highlight! link goBuiltins BlueBold
highlight! link goVarArgs Grey
" }}}
" nvim-treesitter/nvim-treesitter {{{
highlight! link goTSInclude Aqua
highlight! link goTSNamespace Fg
highlight! link goTSConstBuiltin GreenItalic
if has('nvim-0.8')
  highlight! link @include.go goTSInclude
  highlight! link @namespace.go goTSNamespace
  highlight! link @module.go goTSNamespace
  highlight! link @constant.builtin.go goTSConstBuiltin
endif
if has('nvim-0.9')
  highlight! link @lsp.typemod.variable.defaultLibrary.go goTSConstBuiltin
  highlight! link @lsp.type.namespace.go goTSNamespace
endif
" }}}
" syn_end }}}
" syn_begin: rust {{{
" builtin: https://github.com/rust-lang/rust.vim {{{
highlight! link rustStructure Orange
highlight! link rustIdentifier Aqua
highlight! link rustModPath Orange
highlight! link rustModPathSep Grey
highlight! link rustSelf Fg
highlight! link rustSuper Fg
highlight! link rustDeriveTrait AquaItalic
highlight! link rustEnumVariant Aqua
highlight! link rustMacroVariable Fg
highlight! link rustAssert Green
highlight! link rustPanic Green
highlight! link rustPubScopeCrate AquaItalic
" }}}
" coc-rust-analyzer: https://github.com/fannheyward/coc-rust-analyzer {{{
highlight! link CocRustChainingHint Grey
highlight! link CocRustTypeHint Grey
" }}}
" syn_end }}}
" syn_begin: swift {{{
" swift.vim: https://github.com/keith/swift.vim {{{
highlight! link swiftInterpolatedWrapper Fg
highlight! link swiftInterpolatedString Fg
highlight! link swiftProperty Green
highlight! link swiftTypeDeclaration Orange
highlight! link swiftClosureArgument Aqua
" }}}
" syn_end }}}
" syn_begin: php {{{
" builtin: https://jasonwoof.com/gitweb/?p=vim-syntax.git;a=blob;f=php.vim;hb=HEAD {{{
highlight! link phpVarSelector Fg
highlight! link phpDefine OrangeItalic
highlight! link phpStructure OrangeItalic
highlight! link phpSpecialFunction BlueBold
highlight! link phpInterpSimpleCurly Fg
highlight! link phpComparison Orange
highlight! link phpMethodsVar Green
highlight! link phpMemberSelector Blue
" }}}
" php.vim: https://github.com/StanAngeloff/php.vim {{{
highlight! link phpParent Fg
highlight! link phpNowDoc Blue
highlight! link phpFunction BlueBold
highlight! link phpMethod BlueBold
highlight! link phpClass Orange
highlight! link phpSuperglobals Aqua
" }}}
" syn_end }}}
" syn_begin: ruby {{{
" builtin: https://github.com/vim-ruby/vim-ruby {{{
highlight! link rubyKeywordAsMethod BlueBold
highlight! link rubyInterpolation Fg
highlight! link rubyInterpolationDelimiter Fg
highlight! link rubyStringDelimiter Blue
highlight! link rubyBlockParameterList Fg
highlight! link rubyDefine OrangeItalic
highlight! link rubyModuleName Aqua
highlight! link rubyAccess Orange
highlight! link rubyAttribute Fg
highlight! link rubyMacro OrangeItalic
" }}}
" syn_end }}}
" syn_begin: haskell {{{
" haskell-vim: https://github.com/neovimhaskell/haskell-vim {{{
highlight! link haskellBrackets Fg
highlight! link haskellIdentifier Fg
highlight! link haskellAssocType Green
highlight! link haskellQuotedType Green
highlight! link haskellType Green
highlight! link haskellDeclKeyword OrangeItalic
highlight! link haskellWhere OrangeItalic
highlight! link haskellDeriving AquaItalic
highlight! link haskellForeignKeywords AquaItalic
" }}}
" syn_end }}}
" syn_begin: perl/pod {{{
" builtin: https://github.com/vim-perl/vim-perl {{{
highlight! link perlStatementPackage AquaItalic
highlight! link perlStatementInclude AquaItalic
highlight! link perlStatementStorage Orange
highlight! link perlStatementList Orange
highlight! link perlMatchStartEnd Orange
highlight! link perlVarSimpleMemberName Green
highlight! link perlVarSimpleMember Fg
highlight! link perlMethod BlueBold
highlight! link podVerbatimLine Blue
highlight! link podCmdText Fg
" }}}
" syn_end }}}
" syn_begin: ocaml {{{
" builtin: https://github.com/rgrinberg/vim-ocaml {{{
highlight! link ocamlArrow Orange
highlight! link ocamlEqual Orange
highlight! link ocamlOperator Orange
highlight! link ocamlKeyChar Orange
highlight! link ocamlModPath Blue
highlight! link ocamlFullMod Blue
highlight! link ocamlModule Aqua
highlight! link ocamlConstructor Green
highlight! link ocamlFuncWith Fg
highlight! link ocamlWith Fg
highlight! link ocamlModParam Fg
highlight! link ocamlModParam1 Fg
highlight! link ocamlAnyVar Fg
highlight! link ocamlPpxEncl Orange
highlight! link ocamlPpxIdentifier Fg
highlight! link ocamlSigEncl Orange
highlight! link ocamlStructEncl Green
highlight! link ocamlModParam1 Fg
" }}}
" syn_end }}}
" syn_begin: erlang {{{
" builtin: https://github.com/vim-erlang/vim-erlang-runtime {{{
highlight! link erlangAtom Green
highlight! link erlangLocalFuncRef BlueBold
highlight! link erlangLocalFuncCall BlueBold
highlight! link erlangGlobalFuncRef BlueBold
highlight! link erlangGlobalFuncCall BlueBold
highlight! link erlangAttribute AquaItalic
highlight! link erlangPipe Orange
" }}}
" syn_end }}}
" syn_begin: elixir {{{
" vim-elixir: https://github.com/elixir-editors/vim-elixir {{{
highlight! link elixirStringDelimiter Blue
highlight! link elixirKeyword Orange
highlight! link elixirInterpolation Fg
highlight! link elixirInterpolationDelimiter Fg
highlight! link elixirSelf Aqua
highlight! link elixirPseudoVariable Aqua
highlight! link elixirModuleDefine AquaItalic
highlight! link elixirBlockDefinition OrangeItalic
highlight! link elixirDefine OrangeItalic
highlight! link elixirPrivateDefine OrangeItalic
highlight! link elixirGuard OrangeItalic
highlight! link elixirPrivateGuard OrangeItalic
highlight! link elixirProtocolDefine OrangeItalic
highlight! link elixirImplDefine OrangeItalic
highlight! link elixirRecordDefine OrangeItalic
highlight! link elixirPrivateRecordDefine OrangeItalic
highlight! link elixirMacroDefine OrangeItalic
highlight! link elixirPrivateMacroDefine OrangeItalic
highlight! link elixirDelegateDefine OrangeItalic
highlight! link elixirOverridableDefine OrangeItalic
highlight! link elixirExceptionDefine OrangeItalic
highlight! link elixirCallbackDefine OrangeItalic
highlight! link elixirStructDefine OrangeItalic
highlight! link elixirExUnitMacro OrangeItalic
" }}}
" syn_end }}}
" syn_begin: lisp {{{
" builtin: http://www.drchip.org/astronaut/vim/index.html#SYNTAX_LISP {{{
highlight! link lispAtomMark Blue
highlight! link lispKey Green
highlight! link lispFunc OrangeItalic
" }}}
" syn_end }}}
" syn_begin: clojure {{{
" builtin: https://github.com/guns/vim-clojure-static {{{
highlight! link clojureMacro AquaItalic
highlight! link clojureFunc GreenBold
highlight! link clojureConstant Fg
highlight! link clojureSpecial OrangeItalic
highlight! link clojureDefine OrangeItalic
highlight! link clojureKeyword Orange
highlight! link clojureVariable Fg
highlight! link clojureMeta Fg
highlight! link clojureDeref Fg
" }}}
" syn_end }}}
" syn_begin: matlab {{{
" builtin: {{{
highlight! link matlabSemicolon Fg
highlight! link matlabFunction OrangeItalic
highlight! link matlabImplicit BlueBold
highlight! link matlabDelimiter Fg
highlight! link matlabOperator BlueBold
highlight! link matlabArithmeticOperator Orange
highlight! link matlabArithmeticOperator Orange
highlight! link matlabRelationalOperator Orange
highlight! link matlabRelationalOperator Orange
highlight! link matlabLogicalOperator Orange
" }}}
" syn_end }}}
" syn_begin: octave {{{
" vim-octave: https://github.com/McSinyx/vim-octave{{{
highlight! link octaveDelimiter Fg
highlight! link octaveSemicolon Grey
highlight! link octaveOperator Orange
highlight! link octaveVariable Fg
highlight! link octaveVarKeyword Fg
" }}}
" syn_end }}}
" syn_begin: sh/zsh {{{
" builtin: http://www.drchip.org/astronaut/vim/index.html#SYNTAX_SH {{{
highlight! link shRange Fg
highlight! link shTestOpr Orange
highlight! link shOption Green
highlight! link bashStatement Orange
highlight! link shOperator Orange
highlight! link shQuote Blue
highlight! link shSet Orange
highlight! link shSetList Fg
highlight! link shSnglCase Orange
highlight! link shVariable Fg
highlight! link shVarAssign Orange
highlight! link shCmdSubRegion Blue
highlight! link shCommandSub Orange
highlight! link shFunction BlueBold
highlight! link shFunctionKey OrangeItalic
" }}}
" syn_end }}}
" syn_begin: zsh {{{
" builtin: https://github.com/chrisbra/vim-zsh {{{
highlight! link zshOptStart AquaItalic
highlight! link zshOption Fg
highlight! link zshSubst Fg
highlight! link zshFunction BlueBold
highlight! link zshDeref Fg
highlight! link zshTypes Orange
highlight! link zshVariableDef Fg
" }}}
" syn_end }}}
" syn_begin: fish {{{
" vim-fish: https://github.com/georgewitteman/vim-fish {{{
highlight! link fishStatement Orange
highlight! link fishLabel OrangeItalic
highlight! link fishCommandSub Fg
" }}}
" syn_end }}}
" syn_begin: ps1 {{{
" vim-ps1: https://github.com/PProvost/vim-ps1 {{{
highlight! link ps1FunctionInvocation GreenBold
highlight! link ps1FunctionDeclaration GreenBold
highlight! link ps1InterpolationDelimiter Fg
highlight! link ps1BuiltIn Fg
" }}}
" syn_end }}}
" syn_begin: vim {{{
call intellij_dark#highlight('vimCommentTitle', s:palette.grey1, s:palette.none, 'bold')
highlight! link vimLet Orange
highlight! link vimFunction BlueBold
highlight! link vimIsCommand Fg
highlight! link vimUserFunc BlueBold
highlight! link vimFuncName BlueBold
highlight! link vimMap AquaItalic
highlight! link vimNotation Green
highlight! link vimMapLhs Blue
highlight! link vimMapRhs Blue
highlight! link vimSetEqual Fg
highlight! link vimSetSep Fg
highlight! link vimOption Green
highlight! link vimUserAttrbKey Fg
highlight! link vimUserAttrb Blue
highlight! link vimAutoCmdSfxList Green
highlight! link vimSynType Orange
highlight! link vimHiBang Orange
highlight! link vimSet Fg
highlight! link vimSetSep Grey
highlight! link vimContinue Grey
" syn_end }}}
" syn_begin: make {{{
highlight! link makeIdent Green
highlight! link makeSpecTarget Fg
highlight! link makeTarget Fg
highlight! link makeCommands Orange
" syn_end }}}
" syn_begin: cmake {{{
highlight! link cmakeCommand Orange
highlight! link cmakeKWconfigure_package_config_file Fg
highlight! link cmakeKWwrite_basic_package_version_file Fg
highlight! link cmakeKWExternalProject Green
highlight! link cmakeKWadd_compile_definitions Green
highlight! link cmakeKWadd_compile_options Green
highlight! link cmakeKWadd_custom_command Green
highlight! link cmakeKWadd_custom_target Green
highlight! link cmakeKWadd_definitions Green
highlight! link cmakeKWadd_dependencies Green
highlight! link cmakeKWadd_executable Green
highlight! link cmakeKWadd_library Green
highlight! link cmakeKWadd_link_options Green
highlight! link cmakeKWadd_subdirectory Green
highlight! link cmakeKWadd_test Green
highlight! link cmakeKWbuild_command Green
highlight! link cmakeKWcmake_host_system_information Green
highlight! link cmakeKWcmake_minimum_required Green
highlight! link cmakeKWcmake_parse_arguments Green
highlight! link cmakeKWcmake_policy Green
highlight! link cmakeKWconfigure_file Green
highlight! link cmakeKWcreate_test_sourcelist Green
highlight! link cmakeKWctest_build Green
highlight! link cmakeKWctest_configure Green
highlight! link cmakeKWctest_coverage Green
highlight! link cmakeKWctest_memcheck Green
highlight! link cmakeKWctest_run_script Green
highlight! link cmakeKWctest_start Green
highlight! link cmakeKWctest_submit Green
highlight! link cmakeKWctest_test Green
highlight! link cmakeKWctest_update Green
highlight! link cmakeKWctest_upload Green
highlight! link cmakeKWdefine_property Green
highlight! link cmakeKWdoxygen_add_docs Green
highlight! link cmakeKWenable_language Green
highlight! link cmakeKWenable_testing Green
highlight! link cmakeKWexec_program Green
highlight! link cmakeKWexecute_process Green
highlight! link cmakeKWexport Green
highlight! link cmakeKWexport_library_dependencies Green
highlight! link cmakeKWfile Green
highlight! link cmakeKWfind_file Green
highlight! link cmakeKWfind_library Green
highlight! link cmakeKWfind_package Green
highlight! link cmakeKWfind_path Green
highlight! link cmakeKWfind_program Green
highlight! link cmakeKWfltk_wrap_ui Green
highlight! link cmakeKWforeach Green
highlight! link cmakeKWfunction Green
highlight! link cmakeKWget_cmake_property Green
highlight! link cmakeKWget_directory_property Green
highlight! link cmakeKWget_filename_component Green
highlight! link cmakeKWget_property Green
highlight! link cmakeKWget_source_file_property Green
highlight! link cmakeKWget_target_property Green
highlight! link cmakeKWget_test_property Green
highlight! link cmakeKWif Green
highlight! link cmakeKWinclude Green
highlight! link cmakeKWinclude_directories Green
highlight! link cmakeKWinclude_external_msproject Green
highlight! link cmakeKWinclude_guard Green
highlight! link cmakeKWinstall Green
highlight! link cmakeKWinstall_files Green
highlight! link cmakeKWinstall_programs Green
highlight! link cmakeKWinstall_targets Green
highlight! link cmakeKWlink_directories Green
highlight! link cmakeKWlist Green
highlight! link cmakeKWload_cache Green
highlight! link cmakeKWload_command Green
highlight! link cmakeKWmacro Green
highlight! link cmakeKWmark_as_advanced Green
highlight! link cmakeKWmath Green
highlight! link cmakeKWmessage Green
highlight! link cmakeKWoption Green
highlight! link cmakeKWproject Green
highlight! link cmakeKWqt_wrap_cpp Green
highlight! link cmakeKWqt_wrap_ui Green
highlight! link cmakeKWremove Green
highlight! link cmakeKWseparate_arguments Green
highlight! link cmakeKWset Green
highlight! link cmakeKWset_directory_properties Green
highlight! link cmakeKWset_property Green
highlight! link cmakeKWset_source_files_properties Green
highlight! link cmakeKWset_target_properties Green
highlight! link cmakeKWset_tests_properties Green
highlight! link cmakeKWsource_group Green
highlight! link cmakeKWstring Green
highlight! link cmakeKWsubdirs Green
highlight! link cmakeKWtarget_compile_definitions Green
highlight! link cmakeKWtarget_compile_features Green
highlight! link cmakeKWtarget_compile_options Green
highlight! link cmakeKWtarget_include_directories Green
highlight! link cmakeKWtarget_link_directories Green
highlight! link cmakeKWtarget_link_libraries Green
highlight! link cmakeKWtarget_link_options Green
highlight! link cmakeKWtarget_precompile_headers Green
highlight! link cmakeKWtarget_sources Green
highlight! link cmakeKWtry_compile Green
highlight! link cmakeKWtry_run Green
highlight! link cmakeKWunset Green
highlight! link cmakeKWuse_mangled_mesa Green
highlight! link cmakeKWvariable_requires Green
highlight! link cmakeKWvariable_watch Green
highlight! link cmakeKWwrite_file Green
" syn_end }}}
" syn_begin: json {{{
highlight! link jsonKeyword Orange
highlight! link jsonQuote Grey
highlight! link jsonBraces Fg
" syn_end }}}
" syn_begin: yaml {{{
highlight! link yamlKey Orange
highlight! link yamlConstant Aqua
" syn_end }}}
" syn_begin: toml {{{
call intellij_dark#highlight('tomlTable', s:palette.purple, s:palette.none, 'bold')
highlight! link tomlKey Orange
highlight! link tomlBoolean Green
highlight! link tomlTableArray tomlTable
" syn_end }}}
" syn_begin: gitcommit {{{
" builtin {{{
highlight! link gitcommitSummary Red
highlight! link gitcommitUntracked Grey
highlight! link gitcommitDiscarded Grey
highlight! link gitcommitSelected Grey
highlight! link gitcommitUnmerged Grey
highlight! link gitcommitOnBranch Grey
highlight! link gitcommitArrow Grey
highlight! link gitcommitFile Green
" }}}
" nvim-treesitter/nvim-treesitter {{{
if has('nvim-0.8')
  highlight! link @text.gitcommit TSNone
endif
" }}}
" syn_end }}}
" syn_begin: dosini {{{
call intellij_dark#highlight('dosiniHeader', s:palette.red, s:palette.none, 'bold')
highlight! link dosiniLabel Yellow
highlight! link dosiniValue Green
highlight! link dosiniNumber Green
" syn_end }}}
" syn_begin: help {{{
call intellij_dark#highlight('helpNote', s:palette.purple, s:palette.none, 'bold')
call intellij_dark#highlight('helpHeadline', s:palette.red, s:palette.none, 'bold')
call intellij_dark#highlight('helpHeader', s:palette.orange, s:palette.none, 'bold')
call intellij_dark#highlight('helpURL', s:palette.green, s:palette.none, 'underline')
call intellij_dark#highlight('helpHyperTextEntry', s:palette.yellow, s:palette.none, 'bold')
highlight! link helpHyperTextJump Yellow
highlight! link helpCommand Aqua
highlight! link helpExample Green
highlight! link helpSpecial Blue
highlight! link helpSectionDelim Grey
" syn_end }}}
" syn_begin: neotest-summary {{{
" https://github.com/nvim-neotest/neotest
if has('nvim')
highlight! link NeotestNamespace Purple
highlight! link NeotestFile Blue
highlight! link NeotestDir Directory
highlight! link NeotestIndent NonText
call intellij_dark#highlight('NeotestExpandMarker', s:palette.bg5, s:palette.none)
highlight! link NeotestAdapterName Red
highlight! link NeotestMarked Orange
highlight! link NeotestTarget Red
endif
" syn_end }}}
" syn_begin: mason {{{
" https://github.com/williamboman/mason.nvim
call intellij_dark#highlight('MasonHeader', s:palette.bg0, s:palette.red, 'bold')
call intellij_dark#highlight('MasonHeaderSecondary', s:palette.bg0, s:palette.orange, 'bold')
highlight! link MasonHighlight Green
highlight! link MasonHighlightSecondary Yellow
call intellij_dark#highlight('MasonHighlightBlock', s:palette.bg0, s:palette.orange)
call intellij_dark#highlight('MasonHighlightBlockBold', s:palette.bg0, s:palette.orange, 'bold')
call intellij_dark#highlight('MasonHighlightBlockSecondary', s:palette.bg0, s:palette.red)
call intellij_dark#highlight('MasonHighlightBlockBoldSecondary', s:palette.bg0, s:palette.red, 'bold')
call intellij_dark#highlight('MasonMuted', s:palette.grey0, s:palette.none)
call intellij_dark#highlight('MasonMutedBlock', s:palette.bg0, s:palette.grey0)
" syn_end }}}
" }}}

" vim: set sw=2 ts=2 sts=2 et tw=80 ft=vim fdm=marker fmr={{{,}}}:
