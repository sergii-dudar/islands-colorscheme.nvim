" -----------------------------------------------------------------------------
" Name:           Islands Dark
" Description:    IntelliJ IDEA Islands Dark
" URL:            https://github.com/sergii-dudar/islands-colorscheme.nvim
" Colours:        IntelliJ IDEA `Islands Dark` theme and editor scheme
" License:        Apache-2.0
" -----------------------------------------------------------------------------

" Initialization: {{{
" Dark only: there is no light palette.
if &background !=# 'dark'
  set background=dark
endif
let s:configuration = islands_dark#get_configuration()
let s:palette = islands_dark#get_palette(s:configuration.background, s:configuration.foreground, s:configuration.colors_override)
let s:path = expand('<sfile>:p') " the path of this script
let s:last_modified = 'Tue Dec 15 16:08:22 UTC 2026'
let g:islands_dark_loaded_file_types = []

if !(exists('g:colors_name') && g:colors_name ==# 'islands-dark' && s:configuration.better_performance)
  highlight clear
  if exists('syntax_on')
    syntax reset
  endif
endif

let g:colors_name = 'islands-dark'

if !(has('termguicolors') && &termguicolors) && !has('gui_running') && &t_Co < 256
  finish
endif
" }}}
" Common Highlight Groups: {{{
" UI: {{{
if s:configuration.transparent_background
  call islands_dark#highlight('Normal', s:palette.fg0, s:palette.none)
  call islands_dark#highlight('NormalNC', s:palette.fg0, s:palette.none)
  call islands_dark#highlight('Terminal', s:palette.fg0, s:palette.none)
  if s:configuration.show_eob
    call islands_dark#highlight('EndOfBuffer', s:palette.bg5, s:palette.none)
  else
    call islands_dark#highlight('EndOfBuffer', s:palette.bg0, s:palette.none)
  endif
  if s:configuration.ui_contrast ==# 'low'
    call islands_dark#highlight('FoldColumn', s:palette.bg5, s:palette.none)
  else
    call islands_dark#highlight('FoldColumn', s:palette.grey0, s:palette.none)
  endif
  call islands_dark#highlight('Folded', s:palette.grey1, s:palette.none)
  call islands_dark#highlight('SignColumn', s:palette.fg0, s:palette.none)
  call islands_dark#highlight('ToolbarLine', s:palette.fg0, s:palette.none)
else
  call islands_dark#highlight('Normal', s:palette.fg0, s:palette.bg0)
  if s:configuration.dim_inactive_windows
    call islands_dark#highlight('NormalNC', s:palette.fg0, s:palette.bg_dim)
  else
    call islands_dark#highlight('NormalNC', s:palette.fg0, s:palette.bg0)
  endif
  call islands_dark#highlight('Terminal', s:palette.fg0, s:palette.bg0)
  if s:configuration.show_eob
    call islands_dark#highlight('EndOfBuffer', s:palette.bg5, s:palette.none)
  else
    call islands_dark#highlight('EndOfBuffer', s:palette.bg0, s:palette.none)
  endif
  call islands_dark#highlight('Folded', s:palette.grey1, s:palette.bg2)
  call islands_dark#highlight('ToolbarLine', s:palette.fg1, s:palette.bg3)
  if s:configuration.sign_column_background ==# 'grey' || s:configuration.sign_column_background ==# 'linenr'
    call islands_dark#highlight('SignColumn', s:palette.fg0, s:palette.bg2)
    call islands_dark#highlight('FoldColumn', s:palette.grey1, s:palette.bg2)
  else
    call islands_dark#highlight('SignColumn', s:palette.fg0, s:palette.none)
    if s:configuration.ui_contrast ==# 'low'
      call islands_dark#highlight('FoldColumn', s:palette.bg5, s:palette.none)
    else
      call islands_dark#highlight('FoldColumn', s:palette.grey0, s:palette.none)
    endif
  endif
endif
call islands_dark#highlight('IncSearch', s:palette.bg0, s:palette.bg_incsearch)
call islands_dark#highlight('Search', s:palette.none, s:palette.bg_search)
highlight! link CurSearch IncSearch
call islands_dark#highlight('ColorColumn', s:palette.none, s:palette.bg2)
if s:configuration.ui_contrast ==# 'low'
  call islands_dark#highlight('Conceal', s:palette.bg5, s:palette.none)
else
  call islands_dark#highlight('Conceal', s:palette.grey0, s:palette.none)
endif
if s:configuration.cursor ==# 'auto'
  call islands_dark#highlight('Cursor', s:palette.none, s:palette.none, 'reverse')
elseif s:configuration.cursor != ''
  call islands_dark#highlight('Cursor', s:palette.bg0, s:palette[s:configuration.cursor])
endif
highlight! link vCursor Cursor
highlight! link iCursor Cursor
highlight! link lCursor Cursor
highlight! link CursorIM Cursor
if &diff
  call islands_dark#highlight('CursorLine', s:palette.none, s:palette.none, 'underline')
  call islands_dark#highlight('CursorColumn', s:palette.none, s:palette.none, 'bold')
else
  call islands_dark#highlight('CursorLine', s:palette.none, s:palette.bg1)
  call islands_dark#highlight('CursorColumn', s:palette.none, s:palette.bg1)
endif
if s:configuration.ui_contrast ==# 'low'
  if s:configuration.sign_column_background ==# 'linenr' && !s:configuration.transparent_background
    call islands_dark#highlight('LineNr', s:palette.line_nr, s:palette.bg1)
    if &diff
      call islands_dark#highlight('CursorLineNr', s:palette.grey2, s:palette.bg1, 'underline')
    elseif (&relativenumber == 1 && &cursorline == 0)
      call islands_dark#highlight('CursorLineNr', s:palette.grey2, s:palette.none)
    else
      call islands_dark#highlight('CursorLineNr', s:palette.grey2, s:palette.bg1)
    endif
  else
    call islands_dark#highlight('LineNr', s:palette.line_nr, s:palette.none)
    if &diff
      call islands_dark#highlight('CursorLineNr', s:palette.grey2, s:palette.none, 'underline')
    elseif (&relativenumber == 1 && &cursorline == 0) || s:configuration.sign_column_background ==# 'none'
      call islands_dark#highlight('CursorLineNr', s:palette.grey2, s:palette.none)
    else
      call islands_dark#highlight('CursorLineNr', s:palette.grey2, s:palette.bg1)
    endif
  endif
else
  if s:configuration.sign_column_background ==# 'linenr' && !s:configuration.transparent_background
    call islands_dark#highlight('LineNr', s:palette.grey0, s:palette.bg1)
    if &diff
      call islands_dark#highlight('CursorLineNr', s:palette.grey2, s:palette.none, 'underline')
    elseif (&relativenumber == 1 && &cursorline == 0)
      call islands_dark#highlight('CursorLineNr', s:palette.grey2, s:palette.none)
    else
      call islands_dark#highlight('CursorLineNr', s:palette.grey2, s:palette.bg1)
    endif
  else
    call islands_dark#highlight('LineNr', s:palette.grey0, s:palette.none)
    if &diff
      call islands_dark#highlight('CursorLineNr', s:palette.grey2, s:palette.none, 'underline')
    elseif (&relativenumber == 1 && &cursorline == 0) || s:configuration.sign_column_background ==# 'none'
      call islands_dark#highlight('CursorLineNr', s:palette.grey2, s:palette.none)
    else
      call islands_dark#highlight('CursorLineNr', s:palette.grey2, s:palette.bg1)
    endif
  endif
endif
call islands_dark#highlight('DiffAdd', s:palette.none, s:palette.bg_diff_green)
call islands_dark#highlight('DiffChange', s:palette.none, s:palette.bg_diff_blue)
call islands_dark#highlight('DiffDelete', s:palette.none, s:palette.bg_diff_red)
call islands_dark#highlight('DiffText', s:palette.none, s:palette.bg_diff_text)
call islands_dark#highlight('Directory', s:palette.blue, s:palette.none)
call islands_dark#highlight('ErrorMsg', s:palette.red, s:palette.none, 'bold,underline')
call islands_dark#highlight('WarningMsg', s:palette.yellow, s:palette.none, 'bold')
call islands_dark#highlight('ModeMsg', s:palette.fg0, s:palette.none, 'bold')
call islands_dark#highlight('MoreMsg', s:palette.yellow, s:palette.none, 'bold')
call islands_dark#highlight('OkMsg', s:palette.green, s:palette.none)
if has('nvim')
  execute 'highlight FloatShadow guifg=NONE guibg=' . s:palette.bg_dim[0] . ' blend=80'
  execute 'highlight FloatShadowThrough guifg=NONE guibg=' . s:palette.bg_dim[0] . ' blend=100'
endif
call islands_dark#highlight('MatchParen', s:palette.fg1, s:palette.bg_matchparen, 'bold')
call islands_dark#highlight('NonText', s:palette.bg5, s:palette.none)
if has('nvim')
  call islands_dark#highlight('Whitespace', s:palette.bg5, s:palette.none)
  call islands_dark#highlight('SpecialKey', s:palette.orange, s:palette.none)
else
  call islands_dark#highlight('SpecialKey', s:palette.bg5, s:palette.none)
endif
call islands_dark#highlight('Pmenu', s:palette.fg1, s:palette.bg3)
call islands_dark#highlight('PmenuSbar', s:palette.none, s:palette.bg3)
if s:configuration.menu_selection_background ==# 'islands'
  call islands_dark#highlight('PmenuSel', s:palette.none, s:palette.bg_menu_sel)
elseif s:configuration.menu_selection_background ==# 'grey'
  call islands_dark#highlight('PmenuSel', s:palette.bg3, s:palette.grey2)
elseif s:configuration.menu_selection_background ==# 'green'
  call islands_dark#highlight('PmenuSel', s:palette.bg3, s:palette.bg_green)
elseif s:configuration.menu_selection_background ==# 'red'
  call islands_dark#highlight('PmenuSel', s:palette.bg3, s:palette.bg_red)
else
  call islands_dark#highlight('PmenuSel', s:palette.bg3, s:palette[s:configuration.menu_selection_background])
endif
call islands_dark#highlight('PmenuKind', s:palette.blue, s:palette.bg3)
call islands_dark#highlight('PmenuExtra', s:palette.grey2, s:palette.bg3)
highlight! link WildMenu PmenuSel
call islands_dark#highlight('PmenuThumb', s:palette.none, s:palette.grey0)
if s:configuration.float_style ==# 'dim'
  call islands_dark#highlight('NormalFloat', s:palette.fg1, s:palette.bg_dim)
  call islands_dark#highlight('FloatBorder', s:palette.grey1, s:palette.bg_dim)
  call islands_dark#highlight('FloatTitle', s:palette.orange, s:palette.bg0, 'bold')
elseif s:configuration.float_style ==# 'blend'
  if s:configuration.transparent_background
    highlight! link NormalFloat Normal
    highlight! link FloatBorder Grey
    call islands_dark#highlight('FloatTitle', s:palette.orange, s:palette.none, 'bold')
  else
    call islands_dark#highlight('NormalFloat', s:palette.fg1, s:palette.bg0)
    call islands_dark#highlight('FloatBorder', s:palette.grey1, s:palette.bg0)
    call islands_dark#highlight('FloatTitle', s:palette.orange, s:palette.bg1, 'bold')
  endif
else
  call islands_dark#highlight('NormalFloat', s:palette.fg1, s:palette.bg3)
  call islands_dark#highlight('FloatBorder', s:palette.grey1, s:palette.bg3)
  call islands_dark#highlight('FloatTitle', s:palette.orange, s:palette.bg5, 'bold')
endif
call islands_dark#highlight('Question', s:palette.yellow, s:palette.none)
if s:configuration.spell_foreground ==# 'none'
  call islands_dark#highlight('SpellBad', s:palette.none, s:palette.none, 'undercurl', s:palette.red)
  call islands_dark#highlight('SpellCap', s:palette.none, s:palette.none, 'undercurl', s:palette.blue)
  call islands_dark#highlight('SpellLocal', s:palette.none, s:palette.none, 'undercurl', s:palette.aqua)
  call islands_dark#highlight('SpellRare', s:palette.none, s:palette.none, 'undercurl', s:palette.purple)
else
  call islands_dark#highlight('SpellBad', s:palette.red, s:palette.none, 'undercurl', s:palette.red)
  call islands_dark#highlight('SpellCap', s:palette.blue, s:palette.none, 'undercurl', s:palette.blue)
  call islands_dark#highlight('SpellLocal', s:palette.aqua, s:palette.none, 'undercurl', s:palette.aqua)
  call islands_dark#highlight('SpellRare', s:palette.purple, s:palette.none, 'undercurl', s:palette.purple)
endif
if s:configuration.transparent_background == 2
  if s:configuration.statusline_style ==# 'original'
    call islands_dark#highlight('StatusLine', s:palette.grey2, s:palette.none)
    call islands_dark#highlight('StatusLineTerm', s:palette.grey2, s:palette.none)
    call islands_dark#highlight('StatusLineNC', s:palette.grey1, s:palette.none)
    call islands_dark#highlight('StatusLineTermNC', s:palette.grey1, s:palette.none)
    call islands_dark#highlight('TabLine', s:palette.grey2, s:palette.bg_statusline2)
    call islands_dark#highlight('TabLineFill', s:palette.grey2, s:palette.none)
    call islands_dark#highlight('TabLineSel', s:palette.bg0, s:palette.grey2)
    if has('nvim')
      call islands_dark#highlight('WinBar', s:palette.grey2, s:palette.none, 'bold')
      call islands_dark#highlight('WinBarNC', s:palette.grey1, s:palette.none)
    endif
  elseif s:configuration.statusline_style ==# 'mix'
    call islands_dark#highlight('StatusLine', s:palette.grey2, s:palette.none)
    call islands_dark#highlight('StatusLineTerm', s:palette.grey2, s:palette.none)
    call islands_dark#highlight('StatusLineNC', s:palette.grey1, s:palette.none)
    call islands_dark#highlight('StatusLineTermNC', s:palette.grey1, s:palette.none)
    call islands_dark#highlight('TabLine', s:palette.grey2, s:palette.bg_statusline3)
    call islands_dark#highlight('TabLineFill', s:palette.grey2, s:palette.none)
    call islands_dark#highlight('TabLineSel', s:palette.bg0, s:palette.grey2)
    if has('nvim')
      call islands_dark#highlight('WinBar', s:palette.grey2, s:palette.none, 'bold')
      call islands_dark#highlight('WinBarNC', s:palette.grey1, s:palette.none)
    endif
  else
    call islands_dark#highlight('StatusLine', s:palette.fg1, s:palette.none)
    call islands_dark#highlight('StatusLineTerm', s:palette.fg1, s:palette.none)
    call islands_dark#highlight('StatusLineNC', s:palette.grey1, s:palette.none)
    call islands_dark#highlight('StatusLineTermNC', s:palette.grey1, s:palette.none)
    call islands_dark#highlight('TabLine', s:palette.fg1, s:palette.bg_statusline3)
    call islands_dark#highlight('TabLineFill', s:palette.fg1, s:palette.none)
    call islands_dark#highlight('TabLineSel', s:palette.bg0, s:palette.grey2)
    if has('nvim')
      call islands_dark#highlight('WinBar', s:palette.fg1, s:palette.none, 'bold')
      call islands_dark#highlight('WinBarNC', s:palette.grey1, s:palette.none)
    endif
  endif
else
  if s:configuration.statusline_style ==# 'original'
    call islands_dark#highlight('StatusLine', s:palette.grey2, s:palette.bg_statusline2)
    call islands_dark#highlight('StatusLineTerm', s:palette.grey2, s:palette.bg_statusline2)
    call islands_dark#highlight('StatusLineNC', s:palette.grey1, s:palette.bg_statusline1)
    call islands_dark#highlight('StatusLineTermNC', s:palette.grey1, s:palette.bg_statusline1)
    call islands_dark#highlight('TabLine', s:palette.grey2, s:palette.bg_statusline2)
    call islands_dark#highlight('TabLineFill', s:palette.grey2, s:palette.bg0)
    call islands_dark#highlight('TabLineSel', s:palette.bg0, s:palette.grey2)
    if has('nvim')
      call islands_dark#highlight('WinBar', s:palette.grey2, s:palette.bg_statusline2, 'bold')
      call islands_dark#highlight('WinBarNC', s:palette.grey1, s:palette.bg_statusline1)
    endif
  elseif s:configuration.statusline_style ==# 'mix'
    call islands_dark#highlight('StatusLine', s:palette.grey2, s:palette.bg_statusline2)
    call islands_dark#highlight('StatusLineTerm', s:palette.grey2, s:palette.bg_statusline2)
    call islands_dark#highlight('StatusLineNC', s:palette.grey1, s:palette.bg_statusline1)
    call islands_dark#highlight('StatusLineTermNC', s:palette.grey1, s:palette.bg_statusline1)
    call islands_dark#highlight('TabLine', s:palette.grey2, s:palette.bg_statusline3)
    call islands_dark#highlight('TabLineFill', s:palette.grey2, s:palette.bg_statusline2)
    call islands_dark#highlight('TabLineSel', s:palette.bg0, s:palette.grey2)
    if has('nvim')
      call islands_dark#highlight('WinBar', s:palette.grey2, s:palette.bg_statusline2, 'bold')
      call islands_dark#highlight('WinBarNC', s:palette.grey1, s:palette.bg_statusline1)
    endif
  else
    call islands_dark#highlight('StatusLine', s:palette.fg1, s:palette.bg_statusline1)
    call islands_dark#highlight('StatusLineTerm', s:palette.fg1, s:palette.bg_statusline1)
    call islands_dark#highlight('StatusLineNC', s:palette.grey1, s:palette.bg_statusline1)
    call islands_dark#highlight('StatusLineTermNC', s:palette.grey1, s:palette.bg_statusline1)
    call islands_dark#highlight('TabLine', s:palette.fg1, s:palette.bg_statusline3)
    call islands_dark#highlight('TabLineFill', s:palette.fg1, s:palette.bg_statusline1)
    call islands_dark#highlight('TabLineSel', s:palette.bg0, s:palette.grey2)
    if has('nvim')
      call islands_dark#highlight('WinBar', s:palette.fg1, s:palette.bg_statusline1, 'bold')
      call islands_dark#highlight('WinBarNC', s:palette.grey1, s:palette.bg_statusline1)
    endif
  endif
endif
if s:configuration.dim_inactive_windows
  call islands_dark#highlight('VertSplit', s:palette.bg4, s:palette.bg_dim)
else
  call islands_dark#highlight('VertSplit', s:palette.bg4, s:palette.none)
endif
highlight! link WinSeparator VertSplit
if s:configuration.visual ==# 'islands'
  call islands_dark#highlight('Visual', s:palette.none, s:palette.bg_selection)
  call islands_dark#highlight('VisualNOS', s:palette.none, s:palette.bg_selection)
elseif s:configuration.visual ==# 'grey background'
  call islands_dark#highlight('Visual', s:palette.none, s:palette.bg3)
  call islands_dark#highlight('VisualNOS', s:palette.none, s:palette.bg3)
elseif s:configuration.visual ==# 'green background'
  call islands_dark#highlight('Visual', s:palette.none, s:palette.bg_visual_green)
  call islands_dark#highlight('VisualNOS', s:palette.none, s:palette.bg_visual_green)
elseif s:configuration.visual ==# 'blue background'
  call islands_dark#highlight('Visual', s:palette.none, s:palette.bg_visual_blue)
  call islands_dark#highlight('VisualNOS', s:palette.none, s:palette.bg_visual_blue)
elseif s:configuration.visual ==# 'red background'
  call islands_dark#highlight('Visual', s:palette.none, s:palette.bg_visual_red)
  call islands_dark#highlight('VisualNOS', s:palette.none, s:palette.bg_visual_red)
elseif s:configuration.visual ==# 'reverse'
  call islands_dark#highlight('Visual', s:palette.none, s:palette.none, 'reverse')
  call islands_dark#highlight('VisualNOS', s:palette.none, s:palette.none, 'reverse')
endif
call islands_dark#highlight('QuickFixLine', s:palette.purple, s:palette.none, 'bold')
call islands_dark#highlight('Debug', s:palette.orange, s:palette.none)
call islands_dark#highlight('debugPC', s:palette.none, s:palette.bg_exec)
call islands_dark#highlight('debugBreakpoint', s:palette.none, s:palette.bg_breakpoint)
call islands_dark#highlight('ToolbarButton', s:palette.bg0, s:palette.grey2)
if has('nvim')
  call islands_dark#highlight('Substitute', s:palette.bg0, s:palette.yellow)
  if s:configuration.diagnostic_text_highlight
    call islands_dark#highlight('DiagnosticError', s:palette.red, s:palette.bg_visual_red)
    call islands_dark#highlight('DiagnosticUnderlineError', s:palette.none, s:palette.bg_visual_red, 'undercurl', s:palette.red)
    call islands_dark#highlight('DiagnosticWarn', s:palette.yellow, s:palette.bg_visual_yellow)
    call islands_dark#highlight('DiagnosticUnderlineWarn', s:palette.none, s:palette.bg_visual_yellow, 'undercurl', s:palette.yellow)
    call islands_dark#highlight('DiagnosticInfo', s:palette.blue, s:palette.bg_visual_blue)
    call islands_dark#highlight('DiagnosticUnderlineInfo', s:palette.none, s:palette.bg_visual_blue, 'undercurl', s:palette.blue)
    call islands_dark#highlight('DiagnosticHint', s:palette.purple, s:palette.bg_visual_purple)
    call islands_dark#highlight('DiagnosticUnderlineHint', s:palette.none, s:palette.bg_visual_purple, 'undercurl', s:palette.purple)
    call islands_dark#highlight('DiagnosticOk', s:palette.green, s:palette.bg_visual_green)
    call islands_dark#highlight('DiagnosticUnderlineOk', s:palette.none, s:palette.bg_visual_green, 'undercurl', s:palette.green)
  else
    call islands_dark#highlight('DiagnosticError', s:palette.red, s:palette.none)
    call islands_dark#highlight('DiagnosticUnderlineError', s:palette.none, s:palette.none, 'undercurl', s:palette.red)
    call islands_dark#highlight('DiagnosticWarn', s:palette.yellow, s:palette.none)
    call islands_dark#highlight('DiagnosticUnderlineWarn', s:palette.none, s:palette.none, 'undercurl', s:palette.yellow)
    call islands_dark#highlight('DiagnosticInfo', s:palette.blue, s:palette.none)
    call islands_dark#highlight('DiagnosticUnderlineInfo', s:palette.none, s:palette.none, 'undercurl', s:palette.blue)
    call islands_dark#highlight('DiagnosticHint', s:palette.purple, s:palette.none)
    call islands_dark#highlight('DiagnosticUnderlineHint', s:palette.none, s:palette.none, 'undercurl', s:palette.purple)
    call islands_dark#highlight('DiagnosticOk', s:palette.green, s:palette.none)
    call islands_dark#highlight('DiagnosticUnderlineOk', s:palette.none, s:palette.none, 'undercurl', s:palette.green)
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
" Colour roles (keywords red, functions light green, types yellow, strings green, numbers and
" constants purple, fields blue-green, operators orange) on the IntelliJ Islands Dark backgrounds.
call islands_dark#highlight('Boolean', s:palette.purple, s:palette.none)
call islands_dark#highlight('Number', s:palette.purple, s:palette.none)
call islands_dark#highlight('Float', s:palette.purple, s:palette.none)
if s:configuration.enable_italic
  call islands_dark#highlight('PreProc', s:palette.purple, s:palette.none, 'italic')
  call islands_dark#highlight('PreCondit', s:palette.purple, s:palette.none, 'italic')
  call islands_dark#highlight('Include', s:palette.purple, s:palette.none, 'italic')
  call islands_dark#highlight('Define', s:palette.purple, s:palette.none, 'italic')
  call islands_dark#highlight('Conditional', s:palette.keyword, s:palette.none, 'italic')
  call islands_dark#highlight('Repeat', s:palette.keyword, s:palette.none, 'italic')
  call islands_dark#highlight('Keyword', s:palette.keyword, s:palette.none, 'italic')
  call islands_dark#highlight('Typedef', s:palette.keyword, s:palette.none, 'italic')
  call islands_dark#highlight('Exception', s:palette.keyword, s:palette.none, 'italic')
  call islands_dark#highlight('Statement', s:palette.keyword, s:palette.none, 'italic')
else
  call islands_dark#highlight('PreProc', s:palette.purple, s:palette.none)
  call islands_dark#highlight('PreCondit', s:palette.purple, s:palette.none)
  call islands_dark#highlight('Include', s:palette.purple, s:palette.none)
  call islands_dark#highlight('Define', s:palette.purple, s:palette.none)
  call islands_dark#highlight('Conditional', s:palette.keyword, s:palette.none)
  call islands_dark#highlight('Repeat', s:palette.keyword, s:palette.none)
  call islands_dark#highlight('Keyword', s:palette.keyword, s:palette.none)
  call islands_dark#highlight('Typedef', s:palette.keyword, s:palette.none)
  call islands_dark#highlight('Exception', s:palette.keyword, s:palette.none)
  call islands_dark#highlight('Statement', s:palette.keyword, s:palette.none)
endif
call islands_dark#highlight('Error', s:palette.red, s:palette.none)
call islands_dark#highlight('StorageClass', s:palette.operator, s:palette.none)
call islands_dark#highlight('Tag', s:palette.orange, s:palette.none)
call islands_dark#highlight('Label', s:palette.operator, s:palette.none)
call islands_dark#highlight('Structure', s:palette.operator, s:palette.none)
call islands_dark#highlight('Operator', s:palette.operator, s:palette.none)
call islands_dark#highlight('Title', s:palette.orange, s:palette.none, 'bold')
call islands_dark#highlight('Special', s:palette.yellow, s:palette.none)
call islands_dark#highlight('SpecialChar', s:palette.yellow, s:palette.none)
call islands_dark#highlight('Type', s:palette.type, s:palette.none)
" Functions and methods: a warm light green (#a9b665), lighter than the string green
if s:configuration.enable_bold
  call islands_dark#highlight('Function', s:palette.func, s:palette.none, 'bold')
else
  call islands_dark#highlight('Function', s:palette.func, s:palette.none)
endif
call islands_dark#highlight('String', s:palette.green, s:palette.none)
call islands_dark#highlight('Character', s:palette.green, s:palette.none)
" Classic (non-Treesitter) syntax uses the same roles as Treesitter: constants purple, identifiers (keys of
" .properties files, tmux and shell variables) in the field colour. The palette blue and aqua are for the UI.
call islands_dark#highlight('Constant', s:palette.purple, s:palette.none)
call islands_dark#highlight('Macro', s:palette.purple, s:palette.none)
call islands_dark#highlight('Identifier', s:palette.field, s:palette.none)
call islands_dark#highlight('Todo', s:palette.todo, s:palette.none, 'bold,italic')
if s:configuration.disable_italic_comment
  call islands_dark#highlight('Comment', s:palette.grey1, s:palette.none)
  call islands_dark#highlight('SpecialComment', s:palette.grey1, s:palette.none)
else
  call islands_dark#highlight('Comment', s:palette.grey1, s:palette.none, 'italic')
  call islands_dark#highlight('SpecialComment', s:palette.grey1, s:palette.none, 'italic')
endif
call islands_dark#highlight('Delimiter', s:palette.fg0, s:palette.none)
call islands_dark#highlight('Ignore', s:palette.grey1, s:palette.none)
call islands_dark#highlight('Underlined', s:palette.none, s:palette.none, 'underline')
" }}}
" Predefined Highlight Groups: {{{
call islands_dark#highlight('Fg', s:palette.fg0, s:palette.none)
call islands_dark#highlight('Grey', s:palette.grey1, s:palette.none)
call islands_dark#highlight('Red', s:palette.red, s:palette.none)
call islands_dark#highlight('Orange', s:palette.orange, s:palette.none)
call islands_dark#highlight('Yellow', s:palette.yellow, s:palette.none)
call islands_dark#highlight('Green', s:palette.green, s:palette.none)
call islands_dark#highlight('Aqua', s:palette.aqua, s:palette.none)
call islands_dark#highlight('Blue', s:palette.blue, s:palette.none)
call islands_dark#highlight('Purple', s:palette.purple, s:palette.none)
if s:configuration.enable_italic
  call islands_dark#highlight('RedItalic', s:palette.red, s:palette.none, 'italic')
  call islands_dark#highlight('OrangeItalic', s:palette.orange, s:palette.none, 'italic')
  call islands_dark#highlight('YellowItalic', s:palette.yellow, s:palette.none, 'italic')
  call islands_dark#highlight('GreenItalic', s:palette.green, s:palette.none, 'italic')
  call islands_dark#highlight('AquaItalic', s:palette.aqua, s:palette.none, 'italic')
  call islands_dark#highlight('BlueItalic', s:palette.blue, s:palette.none, 'italic')
  call islands_dark#highlight('PurpleItalic', s:palette.purple, s:palette.none, 'italic')
else
  call islands_dark#highlight('RedItalic', s:palette.red, s:palette.none)
  call islands_dark#highlight('OrangeItalic', s:palette.orange, s:palette.none)
  call islands_dark#highlight('YellowItalic', s:palette.yellow, s:palette.none)
  call islands_dark#highlight('GreenItalic', s:palette.green, s:palette.none)
  call islands_dark#highlight('AquaItalic', s:palette.aqua, s:palette.none)
  call islands_dark#highlight('BlueItalic', s:palette.blue, s:palette.none)
  call islands_dark#highlight('PurpleItalic', s:palette.purple, s:palette.none)
endif
if s:configuration.enable_bold
  call islands_dark#highlight('RedBold', s:palette.red, s:palette.none, 'bold')
  call islands_dark#highlight('OrangeBold', s:palette.orange, s:palette.none, 'bold')
  call islands_dark#highlight('YellowBold', s:palette.yellow, s:palette.none, 'bold')
  call islands_dark#highlight('GreenBold', s:palette.green, s:palette.none, 'bold')
  call islands_dark#highlight('AquaBold', s:palette.aqua, s:palette.none, 'bold')
  call islands_dark#highlight('BlueBold', s:palette.blue, s:palette.none, 'bold')
  call islands_dark#highlight('PurpleBold', s:palette.purple, s:palette.none, 'bold')
else
  call islands_dark#highlight('RedBold', s:palette.red, s:palette.none)
  call islands_dark#highlight('OrangeBold', s:palette.orange, s:palette.none)
  call islands_dark#highlight('YellowBold', s:palette.yellow, s:palette.none)
  call islands_dark#highlight('GreenBold', s:palette.green, s:palette.none)
  call islands_dark#highlight('AquaBold', s:palette.aqua, s:palette.none)
  call islands_dark#highlight('BlueBold', s:palette.blue, s:palette.none)
  call islands_dark#highlight('PurpleBold', s:palette.purple, s:palette.none)
endif
" Roles of this theme's own. Doc comments and interfaces are always italic; they do not depend on
" `g:islands_dark_enable_italic`.
" nocombine: an annotation name that Treesitter sees as a type (in an import, or qualified as in @Outer.Inner)
" must not keep the italic of types under the server token
if s:configuration.enable_bold
  call islands_dark#highlight('IjAnnotation', s:palette.annotation, s:palette.none, 'bold,nocombine')
else
  call islands_dark#highlight('IjAnnotation', s:palette.annotation, s:palette.none, 'nocombine')
endif
" Keywords and modifiers/operators: a warm red and orange of their own; the palette red and orange are
" for diagnostics, git and the UI
call islands_dark#highlight('IjKeyword', s:palette.keyword, s:palette.none)
" The same keyword colour over a name that Treesitter or a language server sees as something italic first:
" `crate` and `super` in a Rust path (a module), `const` in TypeScript's `as const` (a type)
call islands_dark#highlight('IjKeywordExact', s:palette.keyword, s:palette.none, 'nocombine')
call islands_dark#highlight('IjOperator', s:palette.operator, s:palette.none)
call islands_dark#highlight('IjTag', s:palette.tag, s:palette.none)
call islands_dark#highlight('IjTypeParam', s:palette.type_param, s:palette.none)
" Classes, enums and annotations: a warm yellow (#d8a657, italic) and a soft purple (#d3869b)
if s:configuration.enable_italic
  call islands_dark#highlight('IjType', s:palette.type, s:palette.none, 'italic')
else
  call islands_dark#highlight('IjType', s:palette.type, s:palette.none)
endif
" The same type colour for a name that Treesitter sees as a function call first: the class in `new Foo()`, a
" tuple struct in Rust. nocombine: the bold of the function must not show through
if s:configuration.enable_italic
  call islands_dark#highlight('IjTypeExact', s:palette.type, s:palette.none, 'italic,nocombine')
else
  call islands_dark#highlight('IjTypeExact', s:palette.type, s:palette.none, 'nocombine')
endif
" The same function colour for the name of a getter or setter, which a language server reports as a property.
" nocombine: the italic of a static property must not show through
if s:configuration.enable_bold
  call islands_dark#highlight('IjFunctionExact', s:palette.func, s:palette.none, 'bold,nocombine')
else
  call islands_dark#highlight('IjFunctionExact', s:palette.func, s:palette.none, 'nocombine')
endif
call islands_dark#highlight('IjParameter', s:palette.parameter, s:palette.none)
call islands_dark#highlight('IjLocalVar', s:palette.local_var, s:palette.none)
call islands_dark#highlight('IjInterface', s:palette.interface, s:palette.none, 'italic')
" Packages and modules (Java packages, Rust modules): a warm grey (`namespace`), italic like types, so that the
" class name at the end of a path is the part that stands out.
" queries/java/highlights.scm marks Java package names for Treesitter, so they have it before jdtls attaches
if s:configuration.enable_italic
  call islands_dark#highlight('IjNamespace', s:palette.namespace, s:palette.none, 'italic')
else
  call islands_dark#highlight('IjNamespace', s:palette.namespace, s:palette.none)
endif
call islands_dark#highlight('IjLink', s:palette.link, s:palette.none, 'underline')
" Plain text of Markdown (paragraphs, list items, table cells, indented code blocks): the aqua of
" gruvbox-material instead of the general text colour. queries/markdown/highlights.scm marks that text for
" Treesitter (Neovim)
call islands_dark#highlight('IjMarkdownText', s:palette.markdown_text, s:palette.none)
call islands_dark#highlight('IjDocComment', s:palette.doc, s:palette.none, 'italic')
" Javadoc and Lua annotation tags (@param, @return, {@link}): a neutral grey, italic as the doc comment around
" them, so that the keyword red stays for code
call islands_dark#highlight('IjDocTag', s:palette.doc_tag, s:palette.none, 'italic')
" nocombine: several parsers mark a capitalised name as a type first, whose italic must not show through
call islands_dark#highlight('IjConstant', s:palette.purple, s:palette.none, 'nocombine')
" Static fields and constants: the calm violet of IntelliJ's classic Darcula (#9876aa) in italic, apart from
" numbers and from the colours that semantic highlighting gives to variables. nocombine: the semantic token
" lies over Treesitter's @constant (ALL_CAPS names), whose styles must not show through
if s:configuration.enable_italic
  call islands_dark#highlight('IjStaticField', s:palette.static_field, s:palette.none, 'nocombine,italic')
else
  call islands_dark#highlight('IjStaticField', s:palette.static_field, s:palette.none, 'nocombine')
endif
" Enum members: a soft periwinkle (#9ca3d4) in italic, so that they differ from static constants
if s:configuration.enable_italic
  call islands_dark#highlight('IjEnumMember', s:palette.enum_member, s:palette.none, 'nocombine,italic')
else
  call islands_dark#highlight('IjEnumMember', s:palette.enum_member, s:palette.none, 'nocombine')
endif
" Code inside Java strings (SpEL, JPQL/HQL, SQL, cron, property placeholders): own groups, so that each kind can
" get its own colour (palette keys embedded_*). By default the colours of Java code, which the Spring Boot
" language server's tokens had before; only the key of a placeholder has a colour of its own. The server's
" tokens get the groups from lua/islands-dark/semantic.lua, placeholders ${...} from
" lua/islands-dark/placeholders.lua (both Neovim). nocombine: the server's token also gets the ordinary group
" of its type (a method bold, a type italic), whose styles must not show through
call islands_dark#highlight('IjEmbeddedKeyword', s:palette.embedded_keyword, s:palette.none, 'nocombine')
call islands_dark#highlight('IjEmbeddedOperator', s:palette.embedded_operator, s:palette.none, 'nocombine')
call islands_dark#highlight('IjEmbeddedNumber', s:palette.embedded_number, s:palette.none, 'nocombine')
call islands_dark#highlight('IjEmbeddedString', s:palette.embedded_string, s:palette.none, 'nocombine')
call islands_dark#highlight('IjEmbeddedProperty', s:palette.embedded_property, s:palette.none, 'nocombine')
" The key of a property placeholder, ${spring.application.name}: a soft mauve grey, darker than the string
" around it
call islands_dark#highlight('IjEmbeddedPlaceholder', s:palette.embedded_placeholder, s:palette.none, 'nocombine')
call islands_dark#highlight('IjEmbeddedVariable', s:palette.embedded_variable, s:palette.none, 'nocombine')
call islands_dark#highlight('IjEmbeddedParameter', s:palette.embedded_parameter, s:palette.none, 'nocombine')
if s:configuration.enable_bold
  call islands_dark#highlight('IjEmbeddedFunction', s:palette.embedded_function, s:palette.none, 'nocombine,bold')
else
  call islands_dark#highlight('IjEmbeddedFunction', s:palette.embedded_function, s:palette.none, 'nocombine')
endif
if s:configuration.enable_italic
  call islands_dark#highlight('IjEmbeddedType', s:palette.embedded_type, s:palette.none, 'nocombine,italic')
  call islands_dark#highlight('IjEmbeddedNamespace', s:palette.embedded_namespace, s:palette.none, 'nocombine,italic')
  call islands_dark#highlight('IjEmbeddedConstant', s:palette.embedded_constant, s:palette.none, 'nocombine,italic')
else
  call islands_dark#highlight('IjEmbeddedType', s:palette.embedded_type, s:palette.none, 'nocombine')
  call islands_dark#highlight('IjEmbeddedNamespace', s:palette.embedded_namespace, s:palette.none, 'nocombine')
  call islands_dark#highlight('IjEmbeddedConstant', s:palette.embedded_constant, s:palette.none, 'nocombine')
endif
" Brackets by type, in four quiet tints: () neutral grey, [] sage, {} sand, <> mauve. The types come from the
" per-language queries in queries/; languages without one keep the plain bracket colour
call islands_dark#highlight('IjBracketRound', s:palette.bracket_round, s:palette.none)
call islands_dark#highlight('IjBracketSquare', s:palette.bracket_square, s:palette.none)
call islands_dark#highlight('IjBracketCurly', s:palette.bracket_curly, s:palette.none)
call islands_dark#highlight('IjBracketAngle', s:palette.bracket_angle, s:palette.none)
" Fields and properties: a muted blue-green of their own; the palette blue is for the UI
call islands_dark#highlight('IjField', s:palette.field, s:palette.none)
call islands_dark#highlight('IjCode', s:palette.fg1, s:palette.bg_code)
call islands_dark#highlight('IjDeprecated', s:palette.none, s:palette.none, 'strikethrough', s:palette.fg0)
" Icon colours of IntelliJ's own icon set (expui/fileTypes and expui/nodes, dark variants)
call islands_dark#highlight('IjIconGrey', s:palette.icon_grey, s:palette.none)
call islands_dark#highlight('IjIconFolder', s:palette.icon_folder, s:palette.none)
call islands_dark#highlight('IjIconBlue', s:palette.icon_blue, s:palette.none)
call islands_dark#highlight('IjIconGreen', s:palette.icon_green, s:palette.none)
call islands_dark#highlight('IjIconOrange', s:palette.icon_orange, s:palette.none)
call islands_dark#highlight('IjIconPurple', s:palette.icon_purple, s:palette.none)
call islands_dark#highlight('IjIconRed', s:palette.icon_red, s:palette.none)
call islands_dark#highlight('IjIconYellow', s:palette.icon_yellow, s:palette.none)
" File status colours of the project view and the commit tool window (FILESTATUS_*)
call islands_dark#highlight('IjFsAdded', s:palette.fs_added, s:palette.none)
call islands_dark#highlight('IjFsModified', s:palette.fs_modified, s:palette.none)
call islands_dark#highlight('IjFsDeleted', s:palette.fs_deleted, s:palette.none)
call islands_dark#highlight('IjFsUntracked', s:palette.fs_untracked, s:palette.none)
call islands_dark#highlight('IjFsIgnored', s:palette.fs_ignored, s:palette.none)
call islands_dark#highlight('IjFsConflict', s:palette.fs_conflict, s:palette.none)
" Selected row of lists, trees and pickers (`selection-bg-active`)
call islands_dark#highlight('Selection', s:palette.none, s:palette.bg_menu_sel)
if s:configuration.transparent_background || s:configuration.sign_column_background ==# 'none'
  call islands_dark#highlight('RedSign', s:palette.red, s:palette.none)
  call islands_dark#highlight('OrangeSign', s:palette.orange, s:palette.none)
  call islands_dark#highlight('YellowSign', s:palette.yellow, s:palette.none)
  call islands_dark#highlight('GreenSign', s:palette.green, s:palette.none)
  call islands_dark#highlight('AquaSign', s:palette.aqua, s:palette.none)
  call islands_dark#highlight('BlueSign', s:palette.blue, s:palette.none)
  call islands_dark#highlight('PurpleSign', s:palette.purple, s:palette.none)
else
  call islands_dark#highlight('RedSign', s:palette.red, s:palette.bg2)
  call islands_dark#highlight('OrangeSign', s:palette.orange, s:palette.bg2)
  call islands_dark#highlight('YellowSign', s:palette.yellow, s:palette.bg2)
  call islands_dark#highlight('GreenSign', s:palette.green, s:palette.bg2)
  call islands_dark#highlight('AquaSign', s:palette.aqua, s:palette.bg2)
  call islands_dark#highlight('BlueSign', s:palette.blue, s:palette.bg2)
  call islands_dark#highlight('PurpleSign', s:palette.purple, s:palette.bg2)
endif
" Gutter change markers (ADDED_LINES_COLOR / MODIFIED_LINES_COLOR / DELETED_LINES_COLOR)
if s:configuration.transparent_background || s:configuration.sign_column_background ==# 'none'
  call islands_dark#highlight('AddedSign', s:palette.vcs_added, s:palette.none)
  call islands_dark#highlight('ChangedSign', s:palette.vcs_modified, s:palette.none)
  call islands_dark#highlight('RemovedSign', s:palette.vcs_deleted, s:palette.none)
else
  call islands_dark#highlight('AddedSign', s:palette.vcs_added, s:palette.bg2)
  call islands_dark#highlight('ChangedSign', s:palette.vcs_modified, s:palette.bg2)
  call islands_dark#highlight('RemovedSign', s:palette.vcs_deleted, s:palette.bg2)
endif
highlight! link Added Green
highlight! link Removed Red
highlight! link Changed Blue
if s:configuration.diagnostic_text_highlight
  call islands_dark#highlight('ErrorText', s:palette.none, s:palette.bg_visual_red, 'undercurl', s:palette.red)
  call islands_dark#highlight('WarningText', s:palette.none, s:palette.bg_visual_yellow, 'undercurl', s:palette.yellow)
  call islands_dark#highlight('InfoText', s:palette.none, s:palette.bg_visual_blue, 'undercurl', s:palette.blue)
  call islands_dark#highlight('HintText', s:palette.none, s:palette.bg_visual_purple, 'undercurl', s:palette.purple)
else
  call islands_dark#highlight('ErrorText', s:palette.none, s:palette.none, 'undercurl', s:palette.red)
  call islands_dark#highlight('WarningText', s:palette.none, s:palette.none, 'undercurl', s:palette.yellow)
  call islands_dark#highlight('InfoText', s:palette.none, s:palette.none, 'undercurl', s:palette.blue)
  call islands_dark#highlight('HintText', s:palette.none, s:palette.none, 'undercurl', s:palette.purple)
endif
if s:configuration.diagnostic_line_highlight
  call islands_dark#highlight('ErrorLine', s:palette.none, s:palette.bg_visual_red)
  call islands_dark#highlight('WarningLine', s:palette.none, s:palette.bg_visual_yellow)
  call islands_dark#highlight('InfoLine', s:palette.none, s:palette.bg_visual_blue)
  call islands_dark#highlight('HintLine', s:palette.none, s:palette.bg_visual_purple)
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
  call islands_dark#highlight('VirtualTextWarning', s:palette.yellow, s:palette.bg_visual_yellow)
  call islands_dark#highlight('VirtualTextError', s:palette.red, s:palette.bg_visual_red)
  call islands_dark#highlight('VirtualTextInfo', s:palette.blue, s:palette.bg_visual_blue)
  call islands_dark#highlight('VirtualTextHint', s:palette.purple, s:palette.bg_visual_purple)
  call islands_dark#highlight('VirtualTextOk', s:palette.green, s:palette.bg_visual_green)
endif
call islands_dark#highlight('ErrorFloat', s:palette.red, s:palette.none)
call islands_dark#highlight('WarningFloat', s:palette.yellow, s:palette.none)
call islands_dark#highlight('InfoFloat', s:palette.blue, s:palette.none)
call islands_dark#highlight('HintFloat', s:palette.purple, s:palette.none)
call islands_dark#highlight('OkFloat', s:palette.green, s:palette.none)
if &diff
  call islands_dark#highlight('CurrentWord', s:palette.bg0, s:palette.bg_green)
elseif s:configuration.current_word ==# 'grey background'
  call islands_dark#highlight('CurrentWord', s:palette.none, s:palette.bg_current_word)
elseif s:configuration.current_word ==# 'high contrast background'
  call islands_dark#highlight('CurrentWord', s:palette.none, s:palette.bg4)
else
  call islands_dark#highlight('CurrentWord', s:palette.none, s:palette.none, s:configuration.current_word)
endif
if &diff || s:configuration.current_word !=# 'grey background'
  highlight! link CurrentWordWrite CurrentWord
else
  call islands_dark#highlight('CurrentWordWrite', s:palette.none, s:palette.bg_current_word_write)
endif
" Inlay hints are not code: much dimmer than comments and, with enable_italic, italic, so that a hint is not
" taken for a name coloured by semantic highlighting (some of its colours are greys)
let s:inlay_style = s:configuration.enable_italic ? 'italic' : 'NONE'
if s:configuration.inlay_hints_background ==# 'none'
  call islands_dark#highlight('InlayHints', s:palette.inlay, s:palette.none, s:inlay_style)
else
  if &background ==# 'dark'
    call islands_dark#highlight('InlayHints', s:palette.inlay, s:palette.bg_dim, s:inlay_style)
  else
    call islands_dark#highlight('InlayHints', s:palette.grey1, s:palette.bg_dim, s:inlay_style)
  endif
endif
" Define a color for each LSP item kind to create highlights for nvim-cmp, aerial.nvim, nvim-navic and coc.nvim
" LSP item kinds, in the colours of IntelliJ's node icons (class blue, interface green, method red, field orange)
let g:islands_dark_lsp_kind_color = [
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
  " Definition: the hues of IntelliJ's terminal palette (BLOCK_TERMINAL_* of the `Darcula` parent scheme) at
  " the saturation of the syntax colours, so that build output and diffs in a terminal buffer are as calm as
  " code. Bright black is a readable grey: tools print secondary text in it.
  let s:terminal = ['#1e1f22', '#da767b', '#72b474', '#d7bb70', '#77a2d2', '#bb8cd1', '#6cb7b6', '#ced0d6',
        \ '#6f737a', '#ed8a8e', '#8aca8b', '#e4cc84', '#8fb8e6', '#d0a4e4', '#87cccc', '#e3e5ea']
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
call islands_dark#highlight('TSStrong', s:palette.none, s:palette.none, 'bold')
call islands_dark#highlight('TSEmphasis', s:palette.none, s:palette.none, 'italic')
call islands_dark#highlight('TSUnderline', s:palette.none, s:palette.none, 'underline')
call islands_dark#highlight('TSNote', s:palette.bg0, s:palette.green, 'bold')
call islands_dark#highlight('TSWarning', s:palette.bg0, s:palette.yellow, 'bold')
call islands_dark#highlight('TSDanger', s:palette.bg0, s:palette.red, 'bold')
highlight! link TSAnnotation IjAnnotation
highlight! link TSAttribute IjAnnotation
highlight! link TSBoolean Purple
highlight! link TSCharacter Green
highlight! link TSCharacterSpecial SpecialChar
highlight! link TSComment Comment
highlight! link TSConditional IjKeyword
highlight! link TSConstBuiltin PurpleItalic
highlight! link TSConstMacro IjConstant
highlight! link TSConstant IjConstant
highlight! link TSConstructor Function
highlight! link TSDebug IjOperator
highlight! link TSDefine Define
highlight! link TSEnvironment Macro
highlight! link TSEnvironmentName Type
highlight! link TSError Error
highlight! link TSException IjKeyword
highlight! link TSField IjField
highlight! link TSFloat Purple
highlight! link TSFuncBuiltin Function
highlight! link TSFuncMacro IjAnnotation
highlight! link TSFunction Function
highlight! link TSFunctionCall Function
highlight! link TSInclude IjKeyword
highlight! link TSKeyword IjKeyword
highlight! link TSKeywordFunction IjKeyword
highlight! link TSKeywordOperator IjOperator
highlight! link TSKeywordReturn IjKeyword
highlight! link TSLabel IjTypeParam
highlight! link TSLiteral String
highlight! link TSMath Blue
highlight! link TSMethod Function
highlight! link TSMethodCall Function
highlight! link TSNamespace IjNamespace
highlight! link TSNone Fg
highlight! link TSNumber Purple
highlight! link TSOperator IjOperator
highlight! link TSParameter IjParameter
highlight! link TSParameterReference IjParameter
highlight! link TSPreProc PreProc
highlight! link TSProperty IjField
highlight! link TSPunctBracket Fg
highlight! link TSPunctDelimiter Grey
highlight! link TSPunctSpecial Blue
highlight! link TSRepeat IjKeyword
highlight! link TSStorageClass IjOperator
highlight! link TSStorageClassLifetime IjOperator
highlight! link TSStrike Grey
highlight! link TSString Green
highlight! link TSStringEscape Orange
highlight! link TSStringRegex IjTypeParam
highlight! link TSStringSpecial SpecialChar
highlight! link TSSymbol Purple
highlight! link TSTag IjTag
highlight! link TSTagAttribute Green
highlight! link TSTagDelimiter Grey
highlight! link TSText Fg
highlight! link TSTextReference IjLink
highlight! link TSTitle Title
highlight! link TSTodo Todo
highlight! link TSType IjType
highlight! link TSTypeBuiltin IjType
highlight! link TSTypeDefinition IjType
highlight! link TSTypeQualifier IjOperator
call islands_dark#highlight('TSURI', s:palette.link, s:palette.none, 'underline')
highlight! link TSVariable Fg
highlight! link TSVariableBuiltin PurpleItalic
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
  highlight! link @punctuation.bracket.round IjBracketRound
  highlight! link @punctuation.bracket.square IjBracketSquare
  highlight! link @punctuation.bracket.curly IjBracketCurly
  highlight! link @punctuation.bracket.angle IjBracketAngle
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
  highlight! link @prose.markdown IjMarkdownText
  highlight! link @markup.link.label IjLink
  highlight! link @string.special.url IjLink
  highlight! link @type.parameter IjTypeParam
  " new Foo(), String(value), Meters(2), and `crate`, `super`, `as const`: from the queries in queries/
  highlight! link @type.exact IjTypeExact
  highlight! link @keyword.exact IjKeywordExact
  " get size() { }, set size(v) { }: from the queries in queries/
  highlight! link @function.exact IjFunctionExact
  highlight! link @constructor.lua Fg
  highlight! link @constructor.java TSType
  highlight! link @constructor.c_sharp TSType
  " Builtin decorators (Python @property), builtin modules (__future__) and JSX intrinsic tags (<div>) look
  " like their ordinary kind; Neovim's default sends all three to the bright Special
  highlight! link @attribute.builtin TSAttribute
  highlight! link @module.builtin TSNamespace
  highlight! link @tag.builtin TSTag
  " The vararg `...` of Lua is a parameter; Neovim's default sends it to the bright Special as well
  highlight! link @variable.parameter.builtin TSParameter
  " Javadoc tags, where the javadoc parser is installed (jdtls reports them too, see below)
  highlight! link @keyword.javadoc IjDocTag
  highlight! link @keyword.jsdoc IjDocTag
  " Lua annotation tags and keywords (---@param, ---@return, `private`, `fun`): the same grey as Javadoc tags
  highlight! link @keyword.luadoc IjDocTag
  highlight! link @keyword.import.luadoc IjDocTag
  highlight! link @keyword.coroutine.luadoc IjDocTag
  highlight! link @keyword.return.luadoc IjDocTag
  highlight! link @keyword.modifier.luadoc IjDocTag
  highlight! link @keyword.function.luadoc IjDocTag
  " Lua: Treesitter guesses made equal to what lua_ls reports later, so that nothing changes colour when it
  " attaches. ALL_CAPS names and the module table `M` are plain variables for lua_ls: no constant colour.
  " The standard library tables (string, table, math, coroutine) are builtins for it
  call islands_dark#highlight('@constant.lua', s:palette.none, s:palette.none)
  highlight! link @module.builtin.lua TSVariableBuiltin
  highlight! link @keyword.coroutine.lua TSVariableBuiltin
  " Rust lifetimes ('a, 'static): the Rust queries use @attribute only for lifetime names. One colour, the
  " same as type parameters and labels, instead of a bold annotation pink and a bright yellow
  highlight! link @attribute.rust IjTypeParam
  highlight! link @attribute.builtin.rust IjTypeParam
  " Rust: the Rust queries use @constant for constants, statics and enum variants alike. queries/rust marks the
  " ALL_CAPS ones as @constant.static; what is left are enum variants (Status::Active, Some, None, Ok, Err).
  " Both have the colour rust-analyzer reports later, so nothing changes when it attaches
  highlight! link @constant.static IjStaticField
  highlight! link @constant.rust IjEnumMember
  highlight! link @constant.builtin.rust IjEnumMember
  " Java: Treesitter cannot tell a record component from a method parameter, so both stay plain until jdtls
  " reports which is which (@lsp.type.parameter is coloured, @lsp.type.recordComponent stays plain)
  highlight! link @variable.parameter.java Fg
  " Java: an ALL_CAPS name has the style jdtls reports for a static final field from the start (an enum
  " constant still gets its own colour when the server answers)
  highlight! link @constant.java IjStaticField
  " Java local variables (jdtls token type `variable`). Java only: other servers use this type far more broadly
  highlight! link @lsp.type.variable.java IjLocalVar
  highlight! link @function.builtin TSFuncBuiltin
  highlight! link @punctuation.special TSPunctSpecial
endif
if has('nvim-0.9')
  highlight! link @lsp.type.class TSType
  highlight! link @lsp.type.record TSType
  " Comments are left to Treesitter, which tells doc comments from plain ones: rust-analyzer and lua_ls send
  " every doc comment as a plain `comment` token, which would turn it grey once the server attaches.
  " clangd is the exception: it marks inactive preprocessor branches as comments.
  highlight! link @lsp.type.comment NONE
  highlight! link @lsp.type.comment.c TSComment
  highlight! link @lsp.type.comment.cpp TSComment
  highlight! link @lsp.type.comment.objc TSComment
  highlight! link @lsp.type.comment.objcpp TSComment
  highlight! link @lsp.type.annotation IjAnnotation
  highlight! link @lsp.type.decorator IjAnnotation
  highlight! link @lsp.type.enum TSType
  highlight! link @lsp.type.enumMember IjEnumMember
  highlight! link @lsp.type.events TSLabel
  " An event is a member, like a field or a property (Neovim's default would colour it as a type)
  highlight! link @lsp.type.event TSProperty
  " C# (OmniSharp): its own names for constants, fields and the tags of XML doc comments
  highlight! link @lsp.type.constantName IjStaticField
  highlight! link @lsp.type.fieldName TSProperty
  highlight! link @lsp.typemod.fieldName.static IjStaticField
  highlight! link @lsp.type.xmlDocCommentName IjDocTag
  " OmniSharp reports builtin types (string, int), `null`, `true`, `this` and `new` all as keywords, which
  " would turn them red; Treesitter already tells them apart
  call islands_dark#highlight('@lsp.type.keyword.cs', s:palette.none, s:palette.none)
  highlight! link @lsp.type.function TSFunction
  highlight! link @lsp.type.interface IjInterface
  highlight! link @lsp.type.keyword TSKeyword
  " Javadoc tags as jdtls reports them. Java only: other servers use this modifier for code in doc examples
  highlight! link @lsp.typemod.keyword.documentation.java IjDocTag
  highlight! link @lsp.typemod.keyword.documentation.lua IjDocTag
  " lua_ls: plain variables, the keywords inside annotations and diagnostic names are left to Treesitter.
  " As server tokens they would recolour `self`, the method colon and `disable-next-line` after the attach
  call islands_dark#highlight('@lsp.type.variable.lua', s:palette.none, s:palette.none)
  " The TypeScript servers report every `const` as a plain variable; left to Treesitter, so that ALL_CAPS
  " constants keep their colour
  for s:ft in ['javascript', 'javascriptreact', 'typescript', 'typescriptreact']
    call islands_dark#highlight('@lsp.type.variable.' . s:ft, s:palette.none, s:palette.none)
  endfor
  call islands_dark#highlight('@lsp.type.keyword.lua', s:palette.none, s:palette.none)
  call islands_dark#highlight('@lsp.type.event.lua', s:palette.none, s:palette.none)
  " Macros are left to Treesitter too (function-like macros as annotations, assert-like ones as keywords);
  " one server colour for all of them would recolour `println!` after the server attaches
  highlight! link @lsp.type.macro NONE
  highlight! link @lsp.type.method TSMethod
  " Modifiers (public, static, final) keep the keyword colour they have from Treesitter
  highlight! link @lsp.type.modifier TSKeyword
  highlight! link @lsp.type.namespace TSNamespace
  highlight! link @lsp.type.number TSNumber
  " Operators are left to Treesitter: rust-analyzer reports the dots and colons inside a macro call as
  " operators, which made them orange there and grey everywhere else
  highlight! link @lsp.type.operator NONE
  highlight! link @lsp.type.parameter TSParameter
  highlight! link @lsp.type.property TSProperty
  highlight! link @lsp.type.recordComponent TSVariable
  highlight! link @lsp.type.regexp TSStringRegex
  " Strings are left to Treesitter, which colours the escape sequences and placeholders inside them. gopls and
  " OmniSharp send one `string` token over the whole literal, which painted the escapes green after the attach
  highlight! link @lsp.type.string NONE
  highlight! link @lsp.type.struct TSType
  highlight! link @lsp.type.type TSType
  highlight! link @lsp.type.typeParameter IjTypeParam
  highlight! link @lsp.type.variable TSVariable
  " Rust: constants and statics as Java's static fields, lifetimes as type parameters
  highlight! link @lsp.type.const IjStaticField
  highlight! link @lsp.type.static IjStaticField
  highlight! link @lsp.type.lifetime IjTypeParam
  " #[cfg(test)]: rust-analyzer reports `cfg` as a keyword; it keeps the colour of the other attribute names
  highlight! link @lsp.typemod.keyword.attribute.rust IjAnnotation
  " Type aliases and associated types (Self::Item) are types
  highlight! link @lsp.type.typeAlias TSType
  " Modifiers add to the colour of the type: static members violet italic, deprecated struck out.
  highlight! link @lsp.typemod.property.static IjStaticField
  highlight! link @lsp.typemod.variable.static IjStaticField
  highlight! link @lsp.typemod.variable.defaultLibrary TSVariableBuiltin
  highlight! link @lsp.typemod.function.defaultLibrary TSFuncBuiltin
  highlight! link @lsp.mod.deprecated IjDeprecated
  call islands_dark#highlight('DiagnosticUnnecessary', s:palette.grey0, s:palette.none)
  call islands_dark#highlight('DiagnosticDeprecated', s:palette.none, s:palette.none, 'strikethrough', s:palette.fg0)
  " Semantic highlighting, as in IntelliJ: every parameter and local variable gets a colour picked by its name,
  " on top of the colours above (lua/islands-dark/semantic.lua). Called on every load, also to turn it off. The
  " same module gives code inside Java strings (Spring Boot language server) the IjEmbedded* groups
  call luaeval('require("islands-dark.semantic").setup(_A)', {
        \ 'enabled': s:configuration.semantic_highlighting ? v:true : v:false,
        \ 'colors': s:configuration.semantic_colors,
        \ })
  " Spring property placeholders in Java annotations, @Value("${key:default}"): the key in its own colour, the
  " signs and the default value in the colours of code in strings, from Treesitter
  " (lua/islands-dark/placeholders.lua)
  call luaeval('require("islands-dark.placeholders").setup()')
endif
highlight! link TSModuleInfoGood Green
highlight! link TSModuleInfoBad Red
" }}}
" nvim-treesitter/nvim-treesitter-context {{{
" A bar just a touch lighter than the editor background (bg_context). The line-number column gets the same
" background so the bar spans the window.
call islands_dark#highlight('TreesitterContext', s:palette.fg1, s:palette.bg_context)
call islands_dark#highlight('TreesitterContextLineNumber', s:palette.grey0, s:palette.bg_context)
if s:configuration.dim_inactive_windows && !s:configuration.transparent_background && s:configuration.sign_column_background !=# 'linenr'
  if s:configuration.ui_contrast ==# 'low'
    call islands_dark#highlight('TreesitterContextLineNumber', s:palette.bg5, s:palette.bg0)
  else
    call islands_dark#highlight('TreesitterContextLineNumber', s:palette.grey0, s:palette.bg0)
  endif
endif
" }}}
" github/copilot.vim {{{
highlight! link CopilotSuggestion Grey
" }}}
" neoclide/coc.nvim {{{
call islands_dark#highlight('CocHoverRange', s:palette.none, s:palette.none, 'bold,underline')
call islands_dark#highlight('CocSearch', s:palette.green, s:palette.none, 'bold')
call islands_dark#highlight('CocPumSearch', s:palette.green, s:palette.none, 'bold')
call islands_dark#highlight('CocMarkdownHeader', s:palette.orange, s:palette.none, 'bold')
call islands_dark#highlight('CocMarkdownLink', s:palette.green, s:palette.none, 'underline')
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
highlight! link CocSemEnumMember IjEnumMember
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
highlight! link LspSemanticEnumMember IjEnumMember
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
  let g:Lf_StlColorscheme = 'islands_dark'
endif
if !exists('g:Lf_PopupColorscheme')
  let g:Lf_PopupColorscheme = 'islands_dark'
endif
call islands_dark#highlight('Lf_hl_match', s:palette.green, s:palette.none, 'bold')
call islands_dark#highlight('Lf_hl_match0', s:palette.green, s:palette.none, 'bold')
call islands_dark#highlight('Lf_hl_match1', s:palette.aqua, s:palette.none, 'bold')
call islands_dark#highlight('Lf_hl_match2', s:palette.blue, s:palette.none, 'bold')
call islands_dark#highlight('Lf_hl_match3', s:palette.purple, s:palette.none, 'bold')
call islands_dark#highlight('Lf_hl_match4', s:palette.orange, s:palette.none, 'bold')
call islands_dark#highlight('Lf_hl_matchRefine', s:palette.red, s:palette.none, 'bold')
call islands_dark#highlight('Lf_hl_popup_normalMode', s:palette.bg0, s:palette.grey2, 'bold')
call islands_dark#highlight('Lf_hl_popup_inputMode', s:palette.bg0, s:palette.grey2, 'bold')
call islands_dark#highlight('Lf_hl_popup_category', s:palette.bg0, s:palette.grey1)
call islands_dark#highlight('Lf_hl_popup_nameOnlyMode', s:palette.fg1, s:palette.bg_statusline3)
call islands_dark#highlight('Lf_hl_popup_fullPathMode', s:palette.fg1, s:palette.bg_statusline3)
call islands_dark#highlight('Lf_hl_popup_fuzzyMode', s:palette.bg0, s:palette.grey0)
call islands_dark#highlight('Lf_hl_popup_regexMode', s:palette.fg1, s:palette.bg_statusline3)
call islands_dark#highlight('Lf_hl_popup_lineInfo', s:palette.bg0, s:palette.green)
call islands_dark#highlight('Lf_hl_popup_total', s:palette.bg0, s:palette.yellow)
call islands_dark#highlight('Lf_hl_popup_cursor', s:palette.bg0, s:palette.green)
call islands_dark#highlight('Lf_hl_popup_inputText', s:palette.green, s:palette.bg3)
call islands_dark#highlight('Lf_hl_cursorline', s:palette.fg1, s:palette.none)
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
call islands_dark#highlight('ClapSelected', s:palette.red, s:palette.none, 'bold')
call islands_dark#highlight('ClapCurrentSelection', s:palette.none, s:palette.bg1, 'bold')
call islands_dark#highlight('ClapSpinner', s:palette.orange, s:palette.bg3, 'bold')
call islands_dark#highlight('ClapBlines', s:palette.fg1, s:palette.none)
call islands_dark#highlight('ClapProviderId', s:palette.fg1, s:palette.none, 'bold')
call islands_dark#highlight('ClapMatches1', s:palette.red, s:palette.none, 'bold')
call islands_dark#highlight('ClapMatches2', s:palette.orange, s:palette.none, 'bold')
call islands_dark#highlight('ClapMatches3', s:palette.yellow, s:palette.none, 'bold')
call islands_dark#highlight('ClapMatches4', s:palette.aqua, s:palette.none, 'bold')
call islands_dark#highlight('ClapMatches5', s:palette.blue, s:palette.none, 'bold')
call islands_dark#highlight('ClapMatches6', s:palette.purple, s:palette.none, 'bold')
call islands_dark#highlight('ClapFuzzyMatches', s:palette.green, s:palette.none, 'bold')
call islands_dark#highlight('ClapNoMatchesFound', s:palette.red, s:palette.none, 'bold')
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
call islands_dark#highlight('deniteMatchedChar', s:palette.green, s:palette.none, 'bold')
call islands_dark#highlight('deniteMatchedRange', s:palette.green, s:palette.none, 'bold,underline')
call islands_dark#highlight('deniteInput', s:palette.green, s:palette.bg4, 'bold')
call islands_dark#highlight('deniteStatusLineNumber', s:palette.purple, s:palette.bg4)
call islands_dark#highlight('deniteStatusLinePath', s:palette.fg0, s:palette.bg4)
highlight! link deniteSelectedLin Green
" }}}
" kien/ctrlp.vim {{{
call islands_dark#highlight('CtrlPMatch', s:palette.green, s:palette.none, 'bold')
call islands_dark#highlight('CtrlPPrtBase', s:palette.bg4, s:palette.none)
call islands_dark#highlight('CtrlPLinePre', s:palette.bg4, s:palette.none)
call islands_dark#highlight('CtrlPMode1', s:palette.blue, s:palette.bg4, 'bold')
call islands_dark#highlight('CtrlPMode2', s:palette.bg0, s:palette.blue, 'bold')
call islands_dark#highlight('CtrlPStats', s:palette.grey2, s:palette.bg4, 'bold')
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
call islands_dark#highlight('MatchParenCur', s:palette.none, s:palette.none, 'bold')
call islands_dark#highlight('MatchWord', s:palette.none, s:palette.none, 'underline')
call islands_dark#highlight('MatchWordCur', s:palette.none, s:palette.none, 'underline')
" }}}
" easymotion/vim-easymotion {{{
highlight! link EasyMotionTarget Search
highlight! link EasyMotionShade Grey
" }}}
" justinmk/vim-sneak {{{
call islands_dark#highlight('SneakLabelMask', s:palette.bg_green, s:palette.bg_green)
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
call islands_dark#highlight('VMCursor', s:palette.blue, s:palette.bg5)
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
  call islands_dark#highlight('IndentGuidesOdd', s:palette.bg0, s:palette.bg2)
  call islands_dark#highlight('IndentGuidesEven', s:palette.bg0, s:palette.bg3)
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
call islands_dark#highlight('QuickScopePrimary', s:palette.aqua, s:palette.none, 'underline')
call islands_dark#highlight('QuickScopeSecondary', s:palette.blue, s:palette.none, 'underline')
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
call islands_dark#highlight('CmpItemAbbrMatch', s:palette.blue, s:palette.none, 'bold')
call islands_dark#highlight('CmpItemAbbrMatchFuzzy', s:palette.green, s:palette.none, 'bold')
highlight! link CmpItemAbbr Fg
highlight! link CmpItemAbbrDeprecated Grey
highlight! link CmpItemMenu Fg
highlight! link CmpItemKind Yellow
for kind in g:islands_dark_lsp_kind_color
  execute "highlight! link CmpItemKind" . kind[0] . " " . kind[1]
endfor
" }}}
" Saghen/blink.cmp {{{
call islands_dark#highlight('BlinkCmpLabelMatch', s:palette.blue, s:palette.none, 'bold')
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
call islands_dark#highlight('BlinkCmpLabelDeprecated', s:palette.grey1, s:palette.none, 'strikethrough')
for kind in g:islands_dark_lsp_kind_color
  execute "highlight! link BlinkCmpKind" . kind[0] . " " . kind[1]
endfor
" }}}
" SmiteshP/nvim-navic {{{
highlight! link NavicText Fg
highlight! link NavicSeparator Grey
for kind in g:islands_dark_lsp_kind_color
  execute "highlight! link NavicIcons" . kind[0] . " " . kind[1]
endfor
" }}}
" folke/trouble.nvim {{{
highlight! link TroubleText Fg
highlight! link TroubleSource Grey
highlight! link TroubleCode Grey
" }}}
" nvim-telescope/telescope.nvim {{{
call islands_dark#highlight('TelescopeMatching', s:palette.blue, s:palette.none, 'bold')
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
call islands_dark#highlight('SnacksIndent', s:palette.bg_indent, s:palette.none, 'nocombine')
call islands_dark#highlight('SnacksIndentScope', s:palette.bg5, s:palette.none, 'nocombine')
call islands_dark#highlight('SnacksPickerMatch', s:palette.blue, s:palette.none, 'bold')
highlight! link SnacksPickerToggle CursorLine
highlight! link SnacksPickerDir Comment
highlight! link SnacksPickerBufFlags Blue
highlight! link SnacksPickerKeymapRhs Normal
" }}}
" folke/flash.nvim {{{
call islands_dark#highlight('FlashBackdrop', s:palette.grey0, s:palette.none)
call islands_dark#highlight('FlashMatch', s:palette.fg1, s:palette.bg4)
call islands_dark#highlight('FlashCurrent', s:palette.bg0, s:palette.aqua)
call islands_dark#highlight('FlashLabel', s:palette.bg0, s:palette.yellow, 'bold,underline,italic')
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
for kind in g:islands_dark_lsp_kind_color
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
for kind in g:islands_dark_lsp_kind_color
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
for kind in g:islands_dark_lsp_kind_color
  execute "highlight! link NoiceCompletionItemKind" . kind[0] . " " . kind[1]
endfor
" }}}
" folke/todo-comments.nvim {{{
" Keyword colours come from these groups (todo-comments reads Diagnostic* and Identifier by default); TODO is
" IntelliJ's own TODO colour.
call islands_dark#highlight('TodoFgTODO', s:palette.todo, s:palette.none)
call islands_dark#highlight('TodoSignTODO', s:palette.todo, s:palette.none)
call islands_dark#highlight('TodoBgTODO', s:palette.bg0, s:palette.todo, 'bold')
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
call islands_dark#highlight('NvimDapVirtualText', s:palette.grey1, s:palette.none, 'italic')
call islands_dark#highlight('NvimDapVirtualTextChanged', s:palette.yellow, s:palette.none, 'italic')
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
call islands_dark#highlight('OutlineCurrent', s:palette.blue, s:palette.none, 'bold')
highlight! link OutlineGuides SnacksIndent
highlight! link OutlineFoldMarker Grey
highlight! link OutlineDetails Grey
highlight! link OutlineLineno LineNr
highlight! link OutlineJumpHighlight Selection
" }}}
" MagicDuck/grug-far.nvim {{{
" The replace preview shows every changed line twice: as it is now (- sign) and after the replace (+ sign). As in
" a diff, the replaced words get a strong background (red-ish for the old text, green for the new one), and
" lua/islands-dark/grug-far.lua puts a fainter one under the whole line (IjGrugFarLine*; one step lighter on the
" cursor row, so that the cursor line stays visible). The - and + signs are the same glyph: their colour is what
" tells them apart
highlight! link GrugFarResultsMatch Search
highlight! link GrugFarCurrentMatch IncSearch
call islands_dark#highlight('GrugFarResultsMatchAdded', s:palette.none, s:palette.bg_replace_added)
call islands_dark#highlight('GrugFarResultsMatchRemoved', s:palette.none, s:palette.bg_replace_removed)
call islands_dark#highlight('IjGrugFarLineRemoved', s:palette.none, s:palette.bg_replace_removed_line)
call islands_dark#highlight('IjGrugFarLineAdded', s:palette.none, s:palette.bg_replace_added_line)
call islands_dark#highlight('IjGrugFarLineRemovedCursor', s:palette.none, s:palette.bg_replace_removed_cursor)
call islands_dark#highlight('IjGrugFarLineAddedCursor', s:palette.none, s:palette.bg_replace_added_cursor)
highlight! link GrugFarResultsPath Blue
highlight! link GrugFarResultsLineNr LineNr
highlight! link GrugFarResultsHeader Grey
highlight! link GrugFarResultsStats Grey
highlight! link GrugFarInputLabel Orange
highlight! link GrugFarInputPlaceholder Grey
highlight! link GrugFarHelpHeader Grey
highlight! link GrugFarHelpHeaderKey Orange
highlight! link GrugFarHelpWinActionKey Orange
call islands_dark#highlight('GrugFarResultsAddIndicator', s:palette.green, s:palette.none)
highlight! link GrugFarResultsChangeIndicator ChangedSign
call islands_dark#highlight('GrugFarResultsRemoveIndicator', s:palette.tree_deleted, s:palette.none)
if has('nvim-0.10')
  call luaeval('require("islands-dark.grug-far").setup()')
endif
" }}}
" dont-be-evil-company/kulala.nvim {{{
" The summary above a response (Request, Code, Duration, Time / URL, Env, Status, Assert / Buffer, Name). kulala
" paints its three lines in one colour and has no groups for the parts, so lua/islands-dark/kulala.lua reads the
" fields and gives each part one of the groups below: field names grey, plain values in the text colour, the
" method as in a request file, the URL in the link colour without the underline, the HTTP status by its class
" (2xx Success, 1xx and 3xx Info, 4xx Warning, 5xx Error). Error is also a failed assert and a curl exit code
" other than 0; Success a passed assert. nocombine: in the views that kulala parses as Markdown the summary is
" a paragraph, whose italic, bold or underline must not show through
call islands_dark#highlight('IjKulalaLabel', s:palette.grey1, s:palette.none, 'nocombine')
call islands_dark#highlight('IjKulalaValue', s:palette.fg0, s:palette.none, 'nocombine')
call islands_dark#highlight('IjKulalaUrl', s:palette.link, s:palette.none, 'nocombine')
call islands_dark#highlight('IjKulalaEnv', s:palette.orange, s:palette.none, 'nocombine')
call islands_dark#highlight('IjKulalaDuration', s:palette.purple, s:palette.none, 'nocombine')
call islands_dark#highlight('IjKulalaPath', s:palette.grey2, s:palette.none, 'nocombine')
call islands_dark#highlight('IjKulalaName', s:palette.fg0, s:palette.none, 'nocombine')
if s:configuration.enable_bold
  call islands_dark#highlight('IjKulalaMethod', s:palette.func, s:palette.none, 'nocombine,bold')
  call islands_dark#highlight('IjKulalaSuccess', s:palette.green, s:palette.none, 'nocombine,bold')
  call islands_dark#highlight('IjKulalaInfo', s:palette.blue, s:palette.none, 'nocombine,bold')
  call islands_dark#highlight('IjKulalaWarning', s:palette.yellow, s:palette.none, 'nocombine,bold')
  call islands_dark#highlight('IjKulalaError', s:palette.red, s:palette.none, 'nocombine,bold')
else
  call islands_dark#highlight('IjKulalaMethod', s:palette.func, s:palette.none, 'nocombine')
  call islands_dark#highlight('IjKulalaSuccess', s:palette.green, s:palette.none, 'nocombine')
  call islands_dark#highlight('IjKulalaInfo', s:palette.blue, s:palette.none, 'nocombine')
  call islands_dark#highlight('IjKulalaWarning', s:palette.yellow, s:palette.none, 'nocombine')
  call islands_dark#highlight('IjKulalaError', s:palette.red, s:palette.none, 'nocombine')
endif
if has('nvim-0.10')
  call luaeval('require("islands-dark.kulala").setup()')
endif
" }}}
" MeanderingProgrammer/render-markdown.nvim {{{
" Code blocks and inline code on bg_code: one step lighter than the editor background (IntelliJ's
" MARKDOWN_CODE_BLOCK #2B2D30 on its `Dark` background), so that code stays readable in them
call islands_dark#highlight('RenderMarkdownCode', s:palette.none, s:palette.bg_code)
highlight! link RenderMarkdownCodeInline IjCode
highlight! link RenderMarkdownCodeBorder RenderMarkdownCode
call islands_dark#highlight('RenderMarkdownH1Bg', s:palette.none, s:palette.bg_visual_blue)
call islands_dark#highlight('RenderMarkdownH2Bg', s:palette.none, s:palette.bg_visual_green)
call islands_dark#highlight('RenderMarkdownH3Bg', s:palette.none, s:palette.bg_visual_yellow)
call islands_dark#highlight('RenderMarkdownH4Bg', s:palette.none, s:palette.bg_visual_purple)
call islands_dark#highlight('RenderMarkdownH5Bg', s:palette.none, s:palette.bg_visual_red)
call islands_dark#highlight('RenderMarkdownH6Bg', s:palette.none, s:palette.bg1)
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
call islands_dark#highlight('MultiCursorCursor', s:palette.bg0, s:palette.fg1)
call islands_dark#highlight('MultiCursorVisual', s:palette.none, s:palette.bg_selection)
call islands_dark#highlight('MultiCursorDisabledCursor', s:palette.bg0, s:palette.grey0)
call islands_dark#highlight('MultiCursorDisabledVisual', s:palette.none, s:palette.bg4)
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
call islands_dark#highlight('HopNextKey', s:palette.orange, s:palette.none, 'bold')
call islands_dark#highlight('HopNextKey1', s:palette.green, s:palette.none, 'bold')
highlight! link HopNextKey2 Green
highlight! link HopUnmatched Grey
" }}}
" lukas-reineke/indent-blankline.nvim {{{
call islands_dark#highlight('IblScope', s:palette.bg5, s:palette.none, 'nocombine')
call islands_dark#highlight('IblIndent', s:palette.bg_indent, s:palette.none, 'nocombine')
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
call islands_dark#highlight('BufferCurrent', s:palette.fg1, s:palette.bg0)
call islands_dark#highlight('BufferCurrentIndex', s:palette.fg1, s:palette.bg0)
call islands_dark#highlight('BufferCurrentMod', s:palette.blue, s:palette.bg0)
call islands_dark#highlight('BufferCurrentTarget', s:palette.red, s:palette.bg0, 'bold')
call islands_dark#highlight('BufferCurrentSign', s:palette.grey2, s:palette.bg0)
call islands_dark#highlight('BufferCurrentADDED', s:palette.green, s:palette.bg0)
call islands_dark#highlight('BufferCurrentDELETED', s:palette.red, s:palette.bg0)
call islands_dark#highlight('BufferCurrentCHANGED', s:palette.blue, s:palette.bg0)
call islands_dark#highlight('BufferVisible', s:palette.fg1, s:palette.bg_dim)
call islands_dark#highlight('BufferVisibleIndex', s:palette.fg1, s:palette.bg_dim)
call islands_dark#highlight('BufferVisibleMod', s:palette.blue, s:palette.bg_dim)
call islands_dark#highlight('BufferVisibleSign', s:palette.grey2, s:palette.bg_dim)
call islands_dark#highlight('BufferVisibleTarget', s:palette.yellow, s:palette.bg_dim, 'bold')
call islands_dark#highlight('BufferInactive', s:palette.grey1, s:palette.bg_dim)
call islands_dark#highlight('BufferInactiveIndex', s:palette.grey1, s:palette.bg_dim)
call islands_dark#highlight('BufferInactiveMod', s:palette.grey1, s:palette.bg_dim)
call islands_dark#highlight('BufferInactiveTarget', s:palette.yellow, s:palette.bg_dim, 'bold')
call islands_dark#highlight('BufferInactiveSign', s:palette.grey0, s:palette.bg_dim)
highlight! link BufferInactiveADDED BufferInactiveSign
highlight! link BufferInactiveDELETED BufferInactiveSign
highlight! link BufferInactiveCHANGED BufferInactiveSign
call islands_dark#highlight('BufferTabpages', s:palette.grey1, s:palette.bg_dim, 'bold')
call islands_dark#highlight('BufferTabpagesSep', s:palette.grey0, s:palette.bg_dim, 'bold')
call islands_dark#highlight('BufferTabpageFill', s:palette.bg_dim, s:palette.bg_dim)
" }}}
" rcarriga/nvim-notify {{{
call islands_dark#highlight('NotifyBackground', s:palette.none, s:palette.bg0)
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
call islands_dark#highlight('DapUIModifiedValue', s:palette.blue, s:palette.none, 'bold')
call islands_dark#highlight('DapUIBreakpointsCurrentLine', s:palette.blue, s:palette.none, 'bold')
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
call islands_dark#highlight('LspFloatWinBorder', s:palette.bg0, s:palette.bg0)
call islands_dark#highlight('LspSagaDiagnosticHeader', s:palette.orange, s:palette.none, 'bold')
call islands_dark#highlight('LspSagaCodeActionTitle', s:palette.purple, s:palette.none, 'bold')
call islands_dark#highlight('DefinitionPreviewTitle', s:palette.blue, s:palette.none, 'bold')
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
call islands_dark#highlight('InclineNormalNC', s:palette.grey1, s:palette.bg3)
" }}}
" echasnovski/mini.nvim {{{
call islands_dark#highlight('MiniAnimateCursor', s:palette.none, s:palette.none, 'reverse,nocombine')
if s:configuration.float_style ==# 'dim'
  call islands_dark#highlight('MiniFilesTitle', s:palette.grey0, s:palette.bg0)
elseif s:configuration.float_style ==# 'blend'
  if s:configuration.transparent_background
    highlight! link MiniFilesTitle Grey
  else
    call islands_dark#highlight('MiniFilesTitle', s:palette.grey1, s:palette.bg1)
  endif
else
  call islands_dark#highlight('MiniFilesTitle', s:palette.grey2, s:palette.bg5)
endif
call islands_dark#highlight('MiniHipatternsFixme', s:palette.bg0, s:palette.red, 'bold')
call islands_dark#highlight('MiniHipatternsHack', s:palette.bg0, s:palette.yellow, 'bold')
call islands_dark#highlight('MiniHipatternsNote', s:palette.bg0, s:palette.blue, 'bold')
call islands_dark#highlight('MiniHipatternsTodo', s:palette.bg0, s:palette.green, 'bold')
highlight! link MiniIconsAzure IjIconBlue
highlight! link MiniIconsBlue IjIconBlue
call islands_dark#highlight('MiniIconsCyan', s:palette.aqua, s:palette.none)
highlight! link MiniIconsGreen IjIconGreen
highlight! link MiniIconsGrey IjIconGrey
highlight! link MiniIconsOrange IjIconOrange
highlight! link MiniIconsPurple IjIconPurple
highlight! link MiniIconsRed IjIconRed
highlight! link MiniIconsYellow IjIconYellow
call islands_dark#highlight('MiniIndentscopePrefix', s:palette.none, s:palette.none, 'nocombine')
call islands_dark#highlight('MiniJump2dSpot', s:palette.orange, s:palette.none, 'bold,nocombine')
call islands_dark#highlight('MiniJump2dSpotAhead', s:palette.aqua, s:palette.none, 'nocombine')
call islands_dark#highlight('MiniJump2dSpotUnique', s:palette.yellow, s:palette.none, 'bold,nocombine')
highlight! link MiniPickPrompt NormalFloat
if s:configuration.float_style ==# 'dim'
  call islands_dark#highlight('MiniPickPromptPrefix', s:palette.orange, s:palette.bg_dim)
  call islands_dark#highlight('MiniPickPromptCaret', s:palette.blue, s:palette.bg_dim)
elseif s:configuration.float_style ==# 'blend'
  if s:configuration.transparent_background
    highlight! link MiniPickPromptPrefix Orange
    highlight! link MiniPickPromptCaret Blue
  else
    call islands_dark#highlight('MiniPickPromptPrefix', s:palette.orange, s:palette.bg0)
    call islands_dark#highlight('MiniPickPromptCaret', s:palette.blue, s:palette.bg0)
  endif
else
  call islands_dark#highlight('MiniPickPromptPrefix', s:palette.orange, s:palette.bg3)
  call islands_dark#highlight('MiniPickPromptCaret', s:palette.blue, s:palette.bg3)
endif
call islands_dark#highlight('MiniStarterCurrent', s:palette.none, s:palette.none, 'nocombine')
call islands_dark#highlight('MiniStatuslineDevinfo', s:palette.grey2, s:palette.bg_statusline2)
call islands_dark#highlight('MiniStatuslineFileinfo', s:palette.grey2, s:palette.bg_statusline2)
call islands_dark#highlight('MiniStatuslineFilename', s:palette.grey2, s:palette.bg_statusline1)
call islands_dark#highlight('MiniStatuslineInactive', s:palette.grey2, s:palette.bg_statusline1)
call islands_dark#highlight('MiniStatuslineModeCommand', s:palette.bg0, s:palette.blue, 'bold')
call islands_dark#highlight('MiniStatuslineModeInsert', s:palette.bg0, s:palette.bg_green, 'bold')
call islands_dark#highlight('MiniStatuslineModeNormal', s:palette.bg0, s:palette.grey2, 'bold')
call islands_dark#highlight('MiniStatuslineModeOther', s:palette.bg0, s:palette.purple, 'bold')
call islands_dark#highlight('MiniStatuslineModeReplace', s:palette.bg0, s:palette.bg_yellow, 'bold')
call islands_dark#highlight('MiniStatuslineModeVisual', s:palette.bg0, s:palette.bg_red, 'bold')
call islands_dark#highlight('MiniTablineCurrent', s:palette.fg1, s:palette.bg5)
call islands_dark#highlight('MiniTablineHidden', s:palette.grey1, s:palette.bg3)
call islands_dark#highlight('MiniTablineModifiedCurrent', s:palette.blue, s:palette.bg5)
call islands_dark#highlight('MiniTablineModifiedHidden', s:palette.grey1, s:palette.bg3)
call islands_dark#highlight('MiniTablineModifiedVisible', s:palette.blue, s:palette.bg3)
call islands_dark#highlight('MiniTablineTabpagesection', s:palette.bg0, s:palette.grey2, 'bold')
call islands_dark#highlight('MiniTablineVisible', s:palette.fg1, s:palette.bg3)
call islands_dark#highlight('MiniTestEmphasis', s:palette.none, s:palette.none, 'bold')
call islands_dark#highlight('MiniTestFail', s:palette.red, s:palette.none, 'bold')
call islands_dark#highlight('MiniTestPass', s:palette.green, s:palette.none, 'bold')
call islands_dark#highlight('MiniTrailspace', s:palette.none, s:palette.red)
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
call islands_dark#highlight('LightspeedLabel', s:palette.red, s:palette.none, 'bold,underline')
call islands_dark#highlight('LightspeedLabelDistant', s:palette.blue, s:palette.none, 'bold,underline')
call islands_dark#highlight('LightspeedShortcut', s:palette.bg0, s:palette.red, 'bold')
call islands_dark#highlight('LightspeedUnlabeledMatch', s:palette.fg0, s:palette.none, 'bold')
call islands_dark#highlight('LightspeedPendingOpArea', s:palette.bg0, s:palette.green)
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
" For example, the content between `syn_begin: sh/zsh` and `syn_end` will be placed in `after/syntax/sh/islands_dark.vim` and `after/syntax/zsh/islands_dark.vim`.
if islands_dark#syn_exists(s:path) " If the syntax files exist.
  if s:configuration.better_performance
    if !islands_dark#syn_newest(s:path, s:last_modified) " Regenerate if it's not up to date.
      call islands_dark#syn_clean(s:path, 0)
      call islands_dark#syn_gen(s:path, s:last_modified, 'update')
    endif
    finish
  else
    call islands_dark#syn_clean(s:path, 1)
  endif
else
  if s:configuration.better_performance
    call islands_dark#syn_gen(s:path, s:last_modified, 'generate')
    finish
  endif
endif
" syn_begin: vim-plug {{{
" https://github.com/junegunn/vim-plug
call islands_dark#highlight('plug1', s:palette.orange, s:palette.none, 'bold')
call islands_dark#highlight('plugNumber', s:palette.yellow, s:palette.none, 'bold')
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
for kind in g:islands_dark_lsp_kind_color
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
for kind in g:islands_dark_lsp_kind_color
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
highlight! link NERDTreeHelp Grey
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
  if s:configuration.sidebar_style ==# 'blend'
    call islands_dark#highlight('NvimTreeNormal', s:palette.fg0, s:palette.bg0)
    call islands_dark#highlight('NvimTreeEndOfBuffer', s:palette.bg0, s:palette.bg0)
    call islands_dark#highlight('NvimTreeCursorLine', s:palette.none, s:palette.bg1)
  else
    call islands_dark#highlight('NvimTreeNormal', s:palette.fg0, s:palette.bg_dim)
    call islands_dark#highlight('NvimTreeEndOfBuffer', s:palette.bg_dim, s:palette.bg_dim)
    call islands_dark#highlight('NvimTreeCursorLine', s:palette.none, s:palette.bg0)
  endif
  call islands_dark#highlight('NvimTreeVertSplit', s:palette.bg0, s:palette.bg0)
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
  if s:configuration.sidebar_style ==# 'blend'
    call islands_dark#highlight('NeoTreeNormal', s:palette.fg0, s:palette.bg0)
    call islands_dark#highlight('NeoTreeEndOfBuffer', s:palette.bg0, s:palette.bg0)
  else
    call islands_dark#highlight('NeoTreeNormal', s:palette.fg0, s:palette.bg_dim)
    call islands_dark#highlight('NeoTreeEndOfBuffer', s:palette.bg_dim, s:palette.bg_dim)
  endif
  call islands_dark#highlight('NeoTreeVertSplit', s:palette.bg0, s:palette.bg0)
endif
highlight! link NeoTreeDirectoryIcon IjIconFolder
" File and folder names: a light grey (tree_name), dimmer than the editor text but clearly above ignored files (grey1)
call islands_dark#highlight('NeoTreeDirectoryName', s:palette.tree_name, s:palette.none)
call islands_dark#highlight('NeoTreeFileName', s:palette.tree_name, s:palette.none)
" Git status colours (blue-green modified, red deleted,
" yellow conflict, purple staged/unstaged, plain untracked, grey ignored)
" Added: a muted green of its own (tree_added), darker than the function green
call islands_dark#highlight('NeoTreeGitAdded', s:palette.tree_added, s:palette.none)
call islands_dark#highlight('NeoTreeGitConflict', s:palette.type, s:palette.none)
call islands_dark#highlight('NeoTreeGitDeleted', s:palette.tree_deleted, s:palette.none)
call islands_dark#highlight('NeoTreeGitIgnored', s:palette.grey1, s:palette.none, 'italic')
call islands_dark#highlight('NeoTreeGitModified', s:palette.field, s:palette.none)
call islands_dark#highlight('NeoTreeGitUnstaged', s:palette.annotation, s:palette.none)
call islands_dark#highlight('NeoTreeGitUntracked', s:palette.fg0, s:palette.none)
call islands_dark#highlight('NeoTreeGitStaged', s:palette.annotation, s:palette.none)
highlight! link NeoTreeDimText Grey
highlight! link NeoTreeIndentMarker NonText
highlight! link NeoTreeNormalNC NeoTreeNormal
highlight! link NeoTreeSignColumn NeoTreeNormal
highlight! link NeoTreeRootName Title
if &background ==# 'light'
  call islands_dark#highlight('NeoTreeCursorLine', s:palette.none, s:palette.bg0)
endif
" syn_end }}}
" syn_begin: octo {{{
" https://github.com/pwntester/octo.nvim
call islands_dark#highlight('OctoViewer', s:palette.bg0, s:palette.blue)
call islands_dark#highlight('OctoGreenFloat', s:palette.green, s:palette.bg3)
call islands_dark#highlight('OctoRedFloat', s:palette.red, s:palette.bg3)
call islands_dark#highlight('OctoPurpleFloat', s:palette.purple, s:palette.bg3)
call islands_dark#highlight('OctoYellowFloat', s:palette.yellow, s:palette.bg3)
call islands_dark#highlight('OctoBlueFloat', s:palette.blue, s:palette.bg3)
call islands_dark#highlight('OctoGreyFloat', s:palette.grey1, s:palette.bg3)
call islands_dark#highlight('OctoBubbleGreen', s:palette.bg0, s:palette.green)
call islands_dark#highlight('OctoBubbleRed', s:palette.bg0, s:palette.red)
call islands_dark#highlight('OctoBubblePurple', s:palette.bg0, s:palette.purple)
call islands_dark#highlight('OctoBubbleYellow', s:palette.bg0, s:palette.yellow)
call islands_dark#highlight('OctoBubbleBlue', s:palette.bg0, s:palette.blue)
call islands_dark#highlight('OctoBubbleGrey', s:palette.bg0, s:palette.grey1)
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
call islands_dark#highlight('UndotreeSavedBig', s:palette.purple, s:palette.none, 'bold')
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
call islands_dark#highlight('markdownH1', s:palette.red, s:palette.none, 'bold')
call islands_dark#highlight('markdownH2', s:palette.orange, s:palette.none, 'bold')
call islands_dark#highlight('markdownH3', s:palette.yellow, s:palette.none, 'bold')
call islands_dark#highlight('markdownH4', s:palette.green, s:palette.none, 'bold')
call islands_dark#highlight('markdownH5', s:palette.blue, s:palette.none, 'bold')
call islands_dark#highlight('markdownH6', s:palette.purple, s:palette.none, 'bold')
call islands_dark#highlight('markdownItalic', s:palette.none, s:palette.none, 'italic')
call islands_dark#highlight('markdownBold', s:palette.none, s:palette.none, 'bold')
call islands_dark#highlight('markdownItalicDelimiter', s:palette.grey1, s:palette.none, 'italic')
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
call islands_dark#highlight('mkdURL', s:palette.blue, s:palette.none, 'underline')
call islands_dark#highlight('mkdInlineURL', s:palette.purple, s:palette.none, 'underline')
call islands_dark#highlight('mkdItalic', s:palette.grey1, s:palette.none, 'italic')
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
    call islands_dark#highlight('@markup.italic', s:palette.none, s:palette.none, 'italic')
    call islands_dark#highlight('@markup.strikethrough', s:palette.none, s:palette.none, 'strikethrough')
  endif
endif
" }}}
" syn_end }}}
" syn_begin: vimwiki {{{
call islands_dark#highlight('VimwikiHeader1', s:palette.red, s:palette.none, 'bold')
call islands_dark#highlight('VimwikiHeader2', s:palette.orange, s:palette.none, 'bold')
call islands_dark#highlight('VimwikiHeader3', s:palette.yellow, s:palette.none, 'bold')
call islands_dark#highlight('VimwikiHeader4', s:palette.green, s:palette.none, 'bold')
call islands_dark#highlight('VimwikiHeader5', s:palette.blue, s:palette.none, 'bold')
call islands_dark#highlight('VimwikiHeader6', s:palette.purple, s:palette.none, 'bold')
call islands_dark#highlight('VimwikiLink', s:palette.blue, s:palette.none, 'underline')
call islands_dark#highlight('VimwikiItalic', s:palette.none, s:palette.none, 'italic')
call islands_dark#highlight('VimwikiBold', s:palette.none, s:palette.none, 'bold')
call islands_dark#highlight('VimwikiUnderline', s:palette.none, s:palette.none, 'underline')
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
call islands_dark#highlight('rstStandaloneHyperlink', s:palette.purple, s:palette.none, 'underline')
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
call islands_dark#highlight('htmlH1', s:palette.red, s:palette.none, 'bold')
call islands_dark#highlight('htmlH2', s:palette.orange, s:palette.none, 'bold')
call islands_dark#highlight('htmlH3', s:palette.yellow, s:palette.none, 'bold')
call islands_dark#highlight('htmlH4', s:palette.green, s:palette.none, 'bold')
call islands_dark#highlight('htmlH5', s:palette.blue, s:palette.none, 'bold')
call islands_dark#highlight('htmlH6', s:palette.purple, s:palette.none, 'bold')
call islands_dark#highlight('htmlLink', s:palette.none, s:palette.none, 'underline')
call islands_dark#highlight('htmlBold', s:palette.none, s:palette.none, 'bold')
call islands_dark#highlight('htmlBoldUnderline', s:palette.none, s:palette.none, 'bold,underline')
call islands_dark#highlight('htmlBoldItalic', s:palette.none, s:palette.none, 'bold,italic')
call islands_dark#highlight('htmlBoldUnderlineItalic', s:palette.none, s:palette.none, 'bold,underline,italic')
call islands_dark#highlight('htmlUnderline', s:palette.none, s:palette.none, 'underline')
call islands_dark#highlight('htmlUnderlineItalic', s:palette.none, s:palette.none, 'underline,italic')
call islands_dark#highlight('htmlItalic', s:palette.none, s:palette.none, 'italic')
highlight! link htmlTag Green
highlight! link htmlEndTag Blue
highlight! link htmlTagN OrangeItalic
highlight! link htmlTagName OrangeItalic
highlight! link htmlArg Aqua
highlight! link htmlScriptTag Purple
highlight! link htmlSpecialTagName RedItalic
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
highlight! link xmlTag Green
highlight! link xmlEndTag Blue
highlight! link xmlTagName OrangeItalic
highlight! link xmlEqual Orange
highlight! link xmlAttrib Aqua
highlight! link xmlEntity Red
highlight! link xmlEntityPunct Red
highlight! link xmlDocTypeDecl Grey
highlight! link xmlDocTypeKeyword PurpleItalic
highlight! link xmlCdataStart Grey
highlight! link xmlCdataCdata Purple
" }}}
" syn_end }}}
" syn_begin: css/scss/sass/less {{{
" builtin: https://github.com/JulesWang/css.vim {{{
highlight! link cssAttrComma Fg
highlight! link cssBraces Fg
highlight! link cssTagName PurpleItalic
highlight! link cssClassNameDot Red
highlight! link cssClassName RedItalic
highlight! link cssFunctionName Yellow
highlight! link cssAttr Orange
highlight! link cssProp Aqua
highlight! link cssCommonAttr Yellow
highlight! link cssPseudoClassId Blue
highlight! link cssPseudoClassFn Green
highlight! link cssPseudoClass Purple
highlight! link cssImportant RedItalic
highlight! link cssSelectorOp Orange
highlight! link cssSelectorOp2 Orange
highlight! link cssColor Green
highlight! link cssAttributeSelector Aqua
highlight! link cssUnitDecorators Orange
highlight! link cssValueLength Green
highlight! link cssValueInteger Green
highlight! link cssValueNumber Green
highlight! link cssValueAngle Green
highlight! link cssValueTime Green
highlight! link cssValueFrequency Green
highlight! link cssVendor Grey
highlight! link cssNoise Grey
" }}}
" syn_end }}}
" syn_begin: scss {{{
" scss-syntax: https://github.com/cakebaker/scss-syntax.vim {{{
highlight! link scssMixinName Yellow
highlight! link scssSelectorChar Red
highlight! link scssSelectorName RedItalic
highlight! link scssInterpolationDelimiter Green
highlight! link scssVariableValue Green
highlight! link scssNull Purple
highlight! link scssBoolean Purple
highlight! link scssVariableAssignment Grey
highlight! link scssForKeyword PurpleItalic
highlight! link scssAttribute Orange
highlight! link scssFunctionName Yellow
" }}}
" syn_end }}}
" syn_begin: sass {{{
" builtin: {{{
highlight! link sassProperty Aqua
highlight! link sassAmpersand Orange
highlight! link sassClass RedItalic
highlight! link sassClassChar Red
highlight! link sassMixing PurpleItalic
highlight! link sassMixinName Orange
highlight! link sassCssAttribute Yellow
highlight! link sassInterpolationDelimiter Green
highlight! link sassFunction Yellow
highlight! link sassControl RedItalic
highlight! link sassFor RedItalic
highlight! link sassFunctionName GreenBold
" }}}
" syn_end }}}
" syn_begin: less {{{
" vim-less: https://github.com/groenewege/vim-less {{{
highlight! link lessMixinChar Grey
highlight! link lessClass RedItalic
highlight! link lessVariable Blue
highlight! link lessAmpersandChar Orange
highlight! link lessFunction Yellow
" }}}
" syn_end }}}
" syn_begin: javascript/javascriptreact {{{
" builtin: http://www.fleiner.com/vim/syntax/javascript.vim {{{
highlight! link javaScriptNull Aqua
highlight! link javaScriptIdentifier Orange
highlight! link javaScriptParens Fg
highlight! link javaScriptBraces Fg
highlight! link javaScriptGlobal Purple
highlight! link javaScriptMessage Yellow
highlight! link javaScriptFunction RedItalic
highlight! link javaScriptOperator Orange
highlight! link javaScriptMember Aqua
" }}}
" vim-javascript: https://github.com/pangloss/vim-javascript {{{
highlight! link jsThis Purple
highlight! link jsUndefined Aqua
highlight! link jsNull Aqua
highlight! link jsNan Aqua
highlight! link jsSuper Purple
highlight! link jsPrototype Purple
highlight! link jsFunction RedItalic
highlight! link jsGlobalNodeObjects PurpleItalic
highlight! link jsGlobalObjects Yellow
highlight! link jsArrowFunction Purple
highlight! link jsArrowFuncArgs Blue
highlight! link jsFuncArgs Blue
highlight! link jsObjectProp Aqua
highlight! link jsVariableDef Blue
highlight! link jsObjectKey Aqua
highlight! link jsParen Blue
highlight! link jsParenIfElse Blue
highlight! link jsParenRepeat Blue
highlight! link jsParenSwitch Blue
highlight! link jsParenCatch Blue
highlight! link jsBracket Blue
highlight! link jsBlockLabel Aqua
highlight! link jsFunctionKey GreenBold
highlight! link jsClassDefinition Yellow
highlight! link jsDot Grey
highlight! link jsDestructuringBlock Blue
highlight! link jsSpreadExpression Purple
highlight! link jsSpreadOperator Green
highlight! link jsModuleKeyword Yellow
highlight! link jsObjectValue Blue
highlight! link jsTemplateExpression Yellow
highlight! link jsTemplateBraces Yellow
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
highlight! link javascriptIdentifierName Blue
highlight! link javascriptVariable Orange
highlight! link javascriptObjectLabel Aqua
highlight! link javascriptObjectLabelColon Grey
highlight! link javascriptPropertyNameString Aqua
highlight! link javascriptFuncArg Blue
highlight! link javascriptIdentifier Purple
highlight! link javascriptArrowFunc Purple
highlight! link javascriptTemplate Yellow
highlight! link javascriptTemplateSubstitution Yellow
highlight! link javascriptTemplateSB Yellow
highlight! link javascriptNodeGlobal PurpleItalic
highlight! link javascriptDocTags PurpleItalic
highlight! link javascriptDocNotation Purple
highlight! link javascriptClassSuper Purple
highlight! link javascriptClassName Yellow
highlight! link javascriptClassSuperName Yellow
highlight! link javascriptBrackets Fg
highlight! link javascriptBraces Fg
highlight! link javascriptLabel Purple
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
highlight! link javascriptMethod GreenBold
highlight! link javascriptMethodName GreenBold
highlight! link javascriptObjectMethodName GreenBold
highlight! link javascriptGlobalMethod GreenBold
highlight! link javascriptDOMStorageMethod GreenBold
highlight! link javascriptFileMethod GreenBold
highlight! link javascriptFileReaderMethod GreenBold
highlight! link javascriptFileListMethod GreenBold
highlight! link javascriptBlobMethod GreenBold
highlight! link javascriptURLStaticMethod GreenBold
highlight! link javascriptNumberStaticMethod GreenBold
highlight! link javascriptNumberMethod GreenBold
highlight! link javascriptDOMNodeMethod GreenBold
highlight! link javascriptES6BigIntStaticMethod GreenBold
highlight! link javascriptBOMWindowMethod GreenBold
highlight! link javascriptHeadersMethod GreenBold
highlight! link javascriptRequestMethod GreenBold
highlight! link javascriptResponseMethod GreenBold
highlight! link javascriptES6SetMethod GreenBold
highlight! link javascriptReflectMethod GreenBold
highlight! link javascriptPaymentMethod GreenBold
highlight! link javascriptPaymentResponseMethod GreenBold
highlight! link javascriptTypedArrayStaticMethod GreenBold
highlight! link javascriptGeolocationMethod GreenBold
highlight! link javascriptES6MapMethod GreenBold
highlight! link javascriptServiceWorkerMethod GreenBold
highlight! link javascriptCacheMethod GreenBold
highlight! link javascriptFunctionMethod GreenBold
highlight! link javascriptXHRMethod GreenBold
highlight! link javascriptBOMNavigatorMethod GreenBold
highlight! link javascriptServiceWorkerMethod GreenBold
highlight! link javascriptDOMEventTargetMethod GreenBold
highlight! link javascriptDOMEventMethod GreenBold
highlight! link javascriptIntlMethod GreenBold
highlight! link javascriptDOMDocMethod GreenBold
highlight! link javascriptStringStaticMethod GreenBold
highlight! link javascriptStringMethod GreenBold
highlight! link javascriptSymbolStaticMethod GreenBold
highlight! link javascriptRegExpMethod GreenBold
highlight! link javascriptObjectStaticMethod GreenBold
highlight! link javascriptObjectMethod GreenBold
highlight! link javascriptBOMLocationMethod GreenBold
highlight! link javascriptJSONStaticMethod GreenBold
highlight! link javascriptGeneratorMethod GreenBold
highlight! link javascriptEncodingMethod GreenBold
highlight! link javascriptPromiseStaticMethod GreenBold
highlight! link javascriptPromiseMethod GreenBold
highlight! link javascriptBOMHistoryMethod GreenBold
highlight! link javascriptDOMFormMethod GreenBold
highlight! link javascriptClipboardMethod GreenBold
highlight! link javascriptTypedArrayStaticMethod GreenBold
highlight! link javascriptBroadcastMethod GreenBold
highlight! link javascriptDateStaticMethod GreenBold
highlight! link javascriptDateMethod GreenBold
highlight! link javascriptConsoleMethod GreenBold
highlight! link javascriptArrayStaticMethod GreenBold
highlight! link javascriptArrayMethod GreenBold
highlight! link javascriptMathStaticMethod GreenBold
highlight! link javascriptSubtleCryptoMethod GreenBold
highlight! link javascriptCryptoMethod GreenBold
highlight! link javascriptProp Aqua
highlight! link javascriptBOMWindowProp Aqua
highlight! link javascriptDOMStorageProp Aqua
highlight! link javascriptFileReaderProp Aqua
highlight! link javascriptURLUtilsProp Aqua
highlight! link javascriptNumberStaticProp Aqua
highlight! link javascriptDOMNodeProp Aqua
highlight! link javascriptRequestProp Aqua
highlight! link javascriptResponseProp Aqua
highlight! link javascriptES6SetProp Aqua
highlight! link javascriptPaymentProp Aqua
highlight! link javascriptPaymentResponseProp Aqua
highlight! link javascriptPaymentAddressProp Aqua
highlight! link javascriptPaymentShippingOptionProp Aqua
highlight! link javascriptTypedArrayStaticProp Aqua
highlight! link javascriptServiceWorkerProp Aqua
highlight! link javascriptES6MapProp Aqua
highlight! link javascriptRegExpStaticProp Aqua
highlight! link javascriptRegExpProp Aqua
highlight! link javascriptXHRProp Aqua
highlight! link javascriptBOMNavigatorProp GreenBold
highlight! link javascriptDOMEventProp Aqua
highlight! link javascriptBOMNetworkProp Aqua
highlight! link javascriptDOMDocProp Aqua
highlight! link javascriptSymbolStaticProp Aqua
highlight! link javascriptSymbolProp Aqua
highlight! link javascriptBOMLocationProp Aqua
highlight! link javascriptEncodingProp Aqua
highlight! link javascriptCryptoProp Aqua
highlight! link javascriptBOMHistoryProp Aqua
highlight! link javascriptDOMFormProp Aqua
highlight! link javascriptDataViewProp Aqua
highlight! link javascriptBroadcastProp Aqua
highlight! link javascriptMathStaticProp Aqua
" }}}
" vim-jsx-pretty: https://github.com/maxmellon/vim-jsx-pretty {{{
highlight! link jsxTagName OrangeItalic
highlight! link jsxOpenPunct Green
highlight! link jsxClosePunct Blue
highlight! link jsxEscapeJs Blue
highlight! link jsxAttrib Aqua
" }}}
" syn_end }}}
" syn_begin: typescript/typescriptreact {{{
" vim-typescript: https://github.com/leafgarland/typescript-vim {{{
highlight! link typescriptSource PurpleItalic
highlight! link typescriptMessage Yellow
highlight! link typescriptGlobalObjects Aqua
highlight! link typescriptInterpolation Yellow
highlight! link typescriptInterpolationDelimiter Yellow
highlight! link typescriptBraces Fg
highlight! link typescriptParens Fg
" }}}
" yats: https:github.com/HerringtonDarkholme/yats.vim {{{
highlight! link typescriptMethodAccessor OrangeItalic
highlight! link typescriptVariable Orange
highlight! link typescriptVariableDeclaration Blue
highlight! link typescriptTypeReference Yellow
highlight! link typescriptBraces Fg
highlight! link typescriptEnumKeyword RedItalic
highlight! link typescriptEnum Yellow
highlight! link typescriptIdentifierName Aqua
highlight! link typescriptProp Aqua
highlight! link typescriptCall Blue
highlight! link typescriptInterfaceName Yellow
highlight! link typescriptEndColons Fg
highlight! link typescriptMember Aqua
highlight! link typescriptMemberOptionality Orange
highlight! link typescriptObjectLabel Aqua
highlight! link typescriptArrowFunc Purple
highlight! link typescriptAbstract Orange
highlight! link typescriptObjectColon Grey
highlight! link typescriptTypeAnnotation Grey
highlight! link typescriptAssign Orange
highlight! link typescriptBinaryOp Orange
highlight! link typescriptUnaryOp Orange
highlight! link typescriptFuncComma Fg
highlight! link typescriptClassName Yellow
highlight! link typescriptClassHeritage Yellow
highlight! link typescriptInterfaceHeritage Yellow
highlight! link typescriptIdentifier Purple
highlight! link typescriptGlobal Purple
highlight! link typescriptOperator RedItalic
highlight! link typescriptNodeGlobal PurpleItalic
highlight! link typescriptExport PurpleItalic
highlight! link typescriptDefaultParam Orange
highlight! link typescriptImport PurpleItalic
highlight! link typescriptTypeParameter Yellow
highlight! link typescriptReadonlyModifier Orange
highlight! link typescriptAccessibilityModifier Orange
highlight! link typescriptAmbientDeclaration RedItalic
highlight! link typescriptTemplateSubstitution Yellow
highlight! link typescriptTemplateSB Yellow
highlight! link typescriptExceptions RedItalic
highlight! link typescriptCastKeyword RedItalic
highlight! link typescriptOptionalMark Orange
highlight! link typescriptNull Aqua
highlight! link typescriptMappedIn RedItalic
highlight! link typescriptFuncTypeArrow Purple
highlight! link typescriptTernaryOp Orange
highlight! link typescriptParenExp Blue
highlight! link typescriptIndexExpr Blue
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
highlight! link typescriptGlobalMethod GreenBold
highlight! link typescriptDOMStorageMethod GreenBold
highlight! link typescriptFileMethod GreenBold
highlight! link typescriptFileReaderMethod GreenBold
highlight! link typescriptFileListMethod GreenBold
highlight! link typescriptBlobMethod GreenBold
highlight! link typescriptURLStaticMethod GreenBold
highlight! link typescriptNumberStaticMethod GreenBold
highlight! link typescriptNumberMethod GreenBold
highlight! link typescriptDOMNodeMethod GreenBold
highlight! link typescriptPaymentMethod GreenBold
highlight! link typescriptPaymentResponseMethod GreenBold
highlight! link typescriptHeadersMethod GreenBold
highlight! link typescriptRequestMethod GreenBold
highlight! link typescriptResponseMethod GreenBold
highlight! link typescriptES6SetMethod GreenBold
highlight! link typescriptReflectMethod GreenBold
highlight! link typescriptBOMWindowMethod GreenBold
highlight! link typescriptGeolocationMethod GreenBold
highlight! link typescriptServiceWorkerMethod GreenBold
highlight! link typescriptCacheMethod GreenBold
highlight! link typescriptES6MapMethod GreenBold
highlight! link typescriptFunctionMethod GreenBold
highlight! link typescriptRegExpMethod GreenBold
highlight! link typescriptXHRMethod GreenBold
highlight! link typescriptBOMNavigatorMethod GreenBold
highlight! link typescriptServiceWorkerMethod GreenBold
highlight! link typescriptIntlMethod GreenBold
highlight! link typescriptDOMEventTargetMethod GreenBold
highlight! link typescriptDOMEventMethod GreenBold
highlight! link typescriptDOMDocMethod GreenBold
highlight! link typescriptStringStaticMethod GreenBold
highlight! link typescriptStringMethod GreenBold
highlight! link typescriptSymbolStaticMethod GreenBold
highlight! link typescriptObjectStaticMethod GreenBold
highlight! link typescriptObjectMethod GreenBold
highlight! link typescriptJSONStaticMethod GreenBold
highlight! link typescriptEncodingMethod GreenBold
highlight! link typescriptBOMLocationMethod GreenBold
highlight! link typescriptPromiseStaticMethod GreenBold
highlight! link typescriptPromiseMethod GreenBold
highlight! link typescriptSubtleCryptoMethod GreenBold
highlight! link typescriptCryptoMethod GreenBold
highlight! link typescriptBOMHistoryMethod GreenBold
highlight! link typescriptDOMFormMethod GreenBold
highlight! link typescriptConsoleMethod GreenBold
highlight! link typescriptDateStaticMethod GreenBold
highlight! link typescriptDateMethod GreenBold
highlight! link typescriptArrayStaticMethod GreenBold
highlight! link typescriptArrayMethod GreenBold
highlight! link typescriptMathStaticMethod GreenBold
highlight! link typescriptStringProperty Aqua
highlight! link typescriptDOMStorageProp Aqua
highlight! link typescriptFileReaderProp Aqua
highlight! link typescriptURLUtilsProp Aqua
highlight! link typescriptNumberStaticProp Aqua
highlight! link typescriptDOMNodeProp Aqua
highlight! link typescriptBOMWindowProp Aqua
highlight! link typescriptRequestProp Aqua
highlight! link typescriptResponseProp Aqua
highlight! link typescriptPaymentProp Aqua
highlight! link typescriptPaymentResponseProp Aqua
highlight! link typescriptPaymentAddressProp Aqua
highlight! link typescriptPaymentShippingOptionProp Aqua
highlight! link typescriptES6SetProp Aqua
highlight! link typescriptServiceWorkerProp Aqua
highlight! link typescriptES6MapProp Aqua
highlight! link typescriptRegExpStaticProp Aqua
highlight! link typescriptRegExpProp Aqua
highlight! link typescriptBOMNavigatorProp GreenBold
highlight! link typescriptXHRProp Aqua
highlight! link typescriptDOMEventProp Aqua
highlight! link typescriptDOMDocProp Aqua
highlight! link typescriptBOMNetworkProp Aqua
highlight! link typescriptSymbolStaticProp Aqua
highlight! link typescriptEncodingProp Aqua
highlight! link typescriptBOMLocationProp Aqua
highlight! link typescriptCryptoProp Aqua
highlight! link typescriptDOMFormProp Aqua
highlight! link typescriptBOMHistoryProp Aqua
highlight! link typescriptMathStaticProp Aqua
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
highlight! link dartCoreClasses Aqua
highlight! link dartTypeName Aqua
highlight! link dartInterpolation Blue
highlight! link dartTypeDef RedItalic
highlight! link dartClassDecl RedItalic
highlight! link dartLibrary PurpleItalic
highlight! link dartMetadata Blue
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
highlight! link coffeeParens Blue
highlight! link coffeeBrackets Blue
highlight! link coffeeCurlies Blue
highlight! link coffeeOperator RedItalic
highlight! link coffeeStatement Orange
highlight! link coffeeSpecialIdent Purple
highlight! link coffeeObject Purple
highlight! link coffeeObjAssign Aqua
" }}}
" syn_end }}}
" syn_begin: purescript {{{
" purescript-vim: https://github.com/purescript-contrib/purescript-vim {{{
highlight! link purescriptModuleKeyword PurpleItalic
highlight! link purescriptModule Aqua
highlight! link purescriptModuleParams Blue
highlight! link purescriptAsKeyword OrangeItalic
highlight! link purescriptHidingKeyword OrangeItalic
highlight! link purescriptWhere OrangeItalic
highlight! link purescriptIdentifier Blue
highlight! link purescriptFunction Yellow
highlight! link purescriptType Aqua
" }}}
" syn_end }}}
" syn_begin: c/cpp/objc/objcpp {{{
" vim-cpp-enhanced-highlight: https://github.com/octol/vim-cpp-enhanced-highlight {{{
highlight! link cppSTLnamespace Purple
highlight! link cppSTLtype Yellow
highlight! link cppAccess PurpleItalic
highlight! link cppStructure RedItalic
highlight! link cppSTLios Aqua
highlight! link cppSTLiterator PurpleItalic
highlight! link cppSTLexception Purple
" }}}
" vim-cpp-modern: https://github.com/bfrg/vim-cpp-modern {{{
highlight! link cppSTLVariable Aqua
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
highlight! link LspCxxHlGroupEnumConstant BlueItalic
highlight! link LspCxxHlGroupNamespace TSNamespace
highlight! link LspCxxHlGroupMemberVariable TSVariable
" }}}
" syn_end }}}
" syn_begin: objc {{{
" builtin: {{{
highlight! link objcModuleImport PurpleItalic
highlight! link objcException RedItalic
highlight! link objcProtocolList Aqua
highlight! link objcObjDef PurpleItalic
highlight! link objcDirective RedItalic
highlight! link objcPropertyAttribute Orange
highlight! link objcHiddenArgument Aqua
" }}}
" syn_end }}}
" syn_begin: cs {{{
" builtin: https://github.com/nickspoons/vim-cs {{{
highlight! link csUnspecifiedStatement PurpleItalic
highlight! link csStorage RedItalic
highlight! link csClass RedItalic
highlight! link csNewType Aqua
highlight! link csContextualStatement PurpleItalic
highlight! link csInterpolationDelimiter Yellow
highlight! link csInterpolation Yellow
highlight! link csEndColon Fg
" }}}
" syn_end }}}
" syn_begin: python {{{
" builtin: {{{
highlight! link pythonBuiltin Yellow
highlight! link pythonExceptions Purple
highlight! link pythonDecoratorName Blue
" }}}
" python-syntax: https://github.com/vim-python/python-syntax {{{
highlight! link pythonExClass Purple
highlight! link pythonBuiltinType Yellow
highlight! link pythonBuiltinObj Blue
highlight! link pythonDottedName PurpleItalic
highlight! link pythonBuiltinFunc GreenBold
highlight! link pythonFunction AquaBold
highlight! link pythonDecorator Orange
highlight! link pythonInclude Include
highlight! link pythonImport PreProc
highlight! link pythonRun Blue
highlight! link pythonCoding Grey
highlight! link pythonOperator Orange
highlight! link pythonConditional RedItalic
highlight! link pythonRepeat RedItalic
highlight! link pythonException RedItalic
highlight! link pythonNone Aqua
highlight! link pythonDot Grey
" }}}
" semshi: https://github.com/numirias/semshi {{{
call islands_dark#highlight('semshiUnresolved', s:palette.yellow, s:palette.none, 'undercurl')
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
highlight! link luaFunc GreenBold
highlight! link luaFunction Aqua
highlight! link luaTable Fg
highlight! link luaIn RedItalic
" }}}
" vim-lua: https://github.com/tbastos/vim-lua {{{
highlight! link luaFuncCall GreenBold
highlight! link luaLocal Orange
highlight! link luaSpecialValue GreenBold
highlight! link luaBraces Fg
highlight! link luaBuiltIn Purple
highlight! link luaNoise Grey
highlight! link luaLabel Purple
highlight! link luaFuncTable Yellow
highlight! link luaFuncArgName Blue
highlight! link luaEllipsis Orange
highlight! link luaDocTag Green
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
highlight! link moonInterpDelim Yellow
highlight! link moonInterp Blue
highlight! link moonFunction Green
highlight! link moonLuaFunc AquaBold
highlight! link moonSpecialVar Purple
highlight! link moonObject Yellow
highlight! link moonDotAccess Grey
" }}}
" syn_end }}}
" syn_begin: java {{{
" builtin: {{{
highlight! link javaClassDecl RedItalic
highlight! link javaMethodDecl RedItalic
highlight! link javaVarArg Green
highlight! link javaAnnotation IjAnnotation
highlight! link javaUserLabel Purple
highlight! link javaTypedef Aqua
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
highlight! link ktSimpleInterpolation Yellow
highlight! link ktComplexInterpolation Yellow
highlight! link ktComplexInterpolationBrace Yellow
highlight! link ktStructure RedItalic
highlight! link ktKeyword Aqua
" }}}
" syn_end }}}
" syn_begin: scala {{{
" builtin: https://github.com/derekwyatt/vim-scala {{{
highlight! link scalaNameDefinition Aqua
highlight! link scalaInterpolationBoundary Yellow
highlight! link scalaInterpolation Blue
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
highlight! link goType Yellow
highlight! link goSignedInts goType
highlight! link goUnsignedInts goType
highlight! link goFloats goType
highlight! link goComplexes goType
highlight! link goVarDefs Aqua
highlight! link goDeclType OrangeItalic
highlight! link goFunctionCall Function
highlight! link goPredefinedIdentifiers Aqua
highlight! link goBuiltins GreenBold
highlight! link goVarArgs Grey
" }}}
" nvim-treesitter/nvim-treesitter {{{
highlight! link goTSInclude Purple
highlight! link goTSNamespace Fg
" nil, iota, true, false: purple italic like the builtin constants of other languages. gopls reports all four
" as the same kind of token, so the booleans are italic here from the start
highlight! link goTSConstBuiltin PurpleItalic
" A type as gopls reports it. nocombine: in a conversion such as Status(x) Treesitter sees a function call
" underneath, whose bold must not show through
if s:configuration.enable_italic
  call islands_dark#highlight('goTSTypeExact', s:palette.type, s:palette.none, 'italic,nocombine')
else
  call islands_dark#highlight('goTSTypeExact', s:palette.type, s:palette.none, 'nocombine')
endif
if has('nvim-0.8')
  highlight! link @include.go goTSInclude
  highlight! link @namespace.go goTSNamespace
  highlight! link @module.go goTSNamespace
  highlight! link @constant.builtin.go goTSConstBuiltin
  highlight! link @boolean.go goTSConstBuiltin
  " float64(x), from queries/go/highlights.scm
  highlight! link @type.conversion.go goTSTypeExact
  " A declared constant has the colour gopls reports for it (readonly) from the start
  highlight! link @constant.go IjStaticField
endif
if has('nvim-0.9')
  highlight! link @lsp.typemod.variable.defaultLibrary.go goTSConstBuiltin
  " Constants (gopls: readonly) as the static fields of Java
  highlight! link @lsp.mod.readonly.go IjStaticField
  highlight! link @lsp.type.type.go goTSTypeExact
  " queries/go keeps the function colour on a name that is called, above the colour of the token type. A type
  " still wins: gopls adds the kind of every type as a modifier, and a type with a modifier lies above it
  for s:kind in split('array bool chan interface map number pointer signature slice string struct')
    execute 'highlight! link @lsp.typemod.type.' . s:kind . '.go goTSTypeExact'
  endfor
  " Left to Treesitter: package names (gopls also reports the text of an import path, which must stay a
  " string), keywords (`map`, `chan` are builtin types for Treesitter) and numbers (a rune literal is a character)
  call islands_dark#highlight('@lsp.type.namespace.go', s:palette.none, s:palette.none)
  call islands_dark#highlight('@lsp.type.keyword.go', s:palette.none, s:palette.none)
  call islands_dark#highlight('@lsp.type.number.go', s:palette.none, s:palette.none)
endif
" }}}
" syn_end }}}
" syn_begin: rust {{{
" builtin: https://github.com/rust-lang/rust.vim {{{
highlight! link rustStructure Orange
highlight! link rustIdentifier Purple
highlight! link rustModPath Orange
highlight! link rustModPathSep Grey
highlight! link rustSelf Blue
highlight! link rustSuper Blue
highlight! link rustDeriveTrait PurpleItalic
highlight! link rustEnumVariant Purple
highlight! link rustMacroVariable Blue
highlight! link rustAssert Aqua
highlight! link rustPanic Aqua
highlight! link rustPubScopeCrate PurpleItalic
" }}}
" coc-rust-analyzer: https://github.com/fannheyward/coc-rust-analyzer {{{
highlight! link CocRustChainingHint Grey
highlight! link CocRustTypeHint Grey
" }}}
" syn_end }}}
" syn_begin: swift {{{
" swift.vim: https://github.com/keith/swift.vim {{{
highlight! link swiftInterpolatedWrapper Yellow
highlight! link swiftInterpolatedString Blue
highlight! link swiftProperty Aqua
highlight! link swiftTypeDeclaration Orange
highlight! link swiftClosureArgument Purple
" }}}
" syn_end }}}
" syn_begin: php {{{
" builtin: https://jasonwoof.com/gitweb/?p=vim-syntax.git;a=blob;f=php.vim;hb=HEAD {{{
highlight! link phpVarSelector Blue
highlight! link phpDefine OrangeItalic
highlight! link phpStructure RedItalic
highlight! link phpSpecialFunction GreenBold
highlight! link phpInterpSimpleCurly Yellow
highlight! link phpComparison Orange
highlight! link phpMethodsVar Aqua
highlight! link phpMemberSelector Green
" }}}
" php.vim: https://github.com/StanAngeloff/php.vim {{{
highlight! link phpParent Fg
highlight! link phpNowDoc Green
highlight! link phpFunction GreenBold
highlight! link phpMethod GreenBold
highlight! link phpClass Orange
highlight! link phpSuperglobals Purple
" }}}
" syn_end }}}
" syn_begin: ruby {{{
" builtin: https://github.com/vim-ruby/vim-ruby {{{
highlight! link rubyKeywordAsMethod GreenBold
highlight! link rubyInterpolation Yellow
highlight! link rubyInterpolationDelimiter Yellow
highlight! link rubyStringDelimiter Green
highlight! link rubyBlockParameterList Blue
highlight! link rubyDefine RedItalic
highlight! link rubyModuleName Purple
highlight! link rubyAccess Orange
highlight! link rubyAttribute Yellow
highlight! link rubyMacro RedItalic
" }}}
" syn_end }}}
" syn_begin: haskell {{{
" haskell-vim: https://github.com/neovimhaskell/haskell-vim {{{
highlight! link haskellBrackets Blue
highlight! link haskellIdentifier Yellow
highlight! link haskellAssocType Aqua
highlight! link haskellQuotedType Aqua
highlight! link haskellType Aqua
highlight! link haskellDeclKeyword RedItalic
highlight! link haskellWhere RedItalic
highlight! link haskellDeriving PurpleItalic
highlight! link haskellForeignKeywords PurpleItalic
" }}}
" nvim-treesitter/nvim-treesitter {{{
" The stock Haskell query puts several captures on one name (an argument is first a function call, then a
" variable), and Neovim adds their styles up. These groups do not combine, so that a variable is not bold and a
" record field used as a function is not bold either
call islands_dark#highlight('haskellTSVariable', s:palette.fg0, s:palette.none, 'nocombine')
call islands_dark#highlight('haskellTSField', s:palette.field, s:palette.none, 'nocombine')
call islands_dark#highlight('haskellTSTypeParam', s:palette.type_param, s:palette.none, 'nocombine')
" The brackets of a list type [a] and of the unit type () are types for the stock query, whose italic must not
" show through
call islands_dark#highlight('haskellTSBracketRound', s:palette.bracket_round, s:palette.none, 'nocombine')
call islands_dark#highlight('haskellTSBracketSquare', s:palette.bracket_square, s:palette.none, 'nocombine')
if has('nvim-0.8')
  " Takes the function style off a whole signature, from queries/haskell/highlights.scm
  highlight! @signature.haskell gui=nocombine cterm=nocombine
  highlight! link @variable.haskell haskellTSVariable
  " Parameters stay plain: Treesitter sees them only where they are bound, not where they are used, and the
  " server does not tell them from other variables
  highlight! link @variable.parameter.haskell haskellTSVariable
  highlight! link @type.parameter.haskell haskellTSTypeParam
  highlight! link @punctuation.bracket.round.haskell haskellTSBracketRound
  highlight! link @punctuation.bracket.square.haskell haskellTSBracketSquare
  " Data constructors (Just, Nothing, Circle) as enum members, the colour the server reports for them and the
  " colour of Rust's enum variants; True, False and `otherwise` as the builtin constants of other languages
  highlight! link @constructor.haskell IjEnumMember
  highlight! link @boolean.haskell TSConstBuiltin
  " error, throwIO, catch and trace are ordinary functions, and the server reports them as such
  highlight! link @keyword.exception.haskell TSFunctionCall
  highlight! link @keyword.debug.haskell TSFunctionCall
endif
if has('nvim-0.9')
  highlight! link @lsp.type.property.haskell haskellTSField
  " Left to Treesitter: variables (the server has one token for parameters, local and top-level names, and
  " would turn `otherwise` and `main` plain) and data constructors (the server reports True, False and the
  " empty list [] as constructors too)
  call islands_dark#highlight('@lsp.type.variable.haskell', s:palette.none, s:palette.none)
  call islands_dark#highlight('@lsp.type.enumMember.haskell', s:palette.none, s:palette.none)
endif
" }}}
" syn_end }}}
" syn_begin: perl/pod {{{
" builtin: https://github.com/vim-perl/vim-perl {{{
highlight! link perlStatementPackage PurpleItalic
highlight! link perlStatementInclude PurpleItalic
highlight! link perlStatementStorage Orange
highlight! link perlStatementList Orange
highlight! link perlMatchStartEnd Orange
highlight! link perlVarSimpleMemberName Aqua
highlight! link perlVarSimpleMember Fg
highlight! link perlMethod GreenBold
highlight! link podVerbatimLine Green
highlight! link podCmdText Yellow
" }}}
" syn_end }}}
" syn_begin: ocaml {{{
" builtin: https://github.com/rgrinberg/vim-ocaml {{{
highlight! link ocamlArrow Orange
highlight! link ocamlEqual Orange
highlight! link ocamlOperator Orange
highlight! link ocamlKeyChar Orange
highlight! link ocamlModPath Green
highlight! link ocamlFullMod Green
highlight! link ocamlModule Purple
highlight! link ocamlConstructor Aqua
highlight! link ocamlFuncWith Yellow
highlight! link ocamlWith Yellow
highlight! link ocamlModParam Fg
highlight! link ocamlModParam1 Fg
highlight! link ocamlAnyVar Blue
highlight! link ocamlPpxEncl Orange
highlight! link ocamlPpxIdentifier Blue
highlight! link ocamlSigEncl Orange
highlight! link ocamlStructEncl Aqua
highlight! link ocamlModParam1 Blue
" }}}
" syn_end }}}
" syn_begin: erlang {{{
" builtin: https://github.com/vim-erlang/vim-erlang-runtime {{{
highlight! link erlangAtom Aqua
highlight! link erlangLocalFuncRef GreenBold
highlight! link erlangLocalFuncCall GreenBold
highlight! link erlangGlobalFuncRef GreenBold
highlight! link erlangGlobalFuncCall GreenBold
highlight! link erlangAttribute PurpleItalic
highlight! link erlangPipe Orange
" }}}
" syn_end }}}
" syn_begin: elixir {{{
" vim-elixir: https://github.com/elixir-editors/vim-elixir {{{
highlight! link elixirStringDelimiter Green
highlight! link elixirKeyword Orange
highlight! link elixirInterpolation Yellow
highlight! link elixirInterpolationDelimiter Yellow
highlight! link elixirSelf Purple
highlight! link elixirPseudoVariable Purple
highlight! link elixirModuleDefine PurpleItalic
highlight! link elixirBlockDefinition RedItalic
highlight! link elixirDefine RedItalic
highlight! link elixirPrivateDefine RedItalic
highlight! link elixirGuard RedItalic
highlight! link elixirPrivateGuard RedItalic
highlight! link elixirProtocolDefine RedItalic
highlight! link elixirImplDefine RedItalic
highlight! link elixirRecordDefine RedItalic
highlight! link elixirPrivateRecordDefine RedItalic
highlight! link elixirMacroDefine RedItalic
highlight! link elixirPrivateMacroDefine RedItalic
highlight! link elixirDelegateDefine RedItalic
highlight! link elixirOverridableDefine RedItalic
highlight! link elixirExceptionDefine RedItalic
highlight! link elixirCallbackDefine RedItalic
highlight! link elixirStructDefine RedItalic
highlight! link elixirExUnitMacro RedItalic
" }}}
" syn_end }}}
" syn_begin: lisp {{{
" builtin: http://www.drchip.org/astronaut/vim/index.html#SYNTAX_LISP {{{
highlight! link lispAtomMark Green
highlight! link lispKey Aqua
highlight! link lispFunc OrangeItalic
" }}}
" syn_end }}}
" syn_begin: clojure {{{
" builtin: https://github.com/guns/vim-clojure-static {{{
highlight! link clojureMacro PurpleItalic
highlight! link clojureFunc AquaBold
highlight! link clojureConstant Yellow
highlight! link clojureSpecial RedItalic
highlight! link clojureDefine RedItalic
highlight! link clojureKeyword Orange
highlight! link clojureVariable Blue
highlight! link clojureMeta Yellow
highlight! link clojureDeref Yellow
" }}}
" syn_end }}}
" syn_begin: matlab {{{
" builtin: {{{
highlight! link matlabSemicolon Fg
highlight! link matlabFunction RedItalic
highlight! link matlabImplicit GreenBold
highlight! link matlabDelimiter Fg
highlight! link matlabOperator GreenBold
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
highlight! link octaveVariable YellowItalic
highlight! link octaveVarKeyword YellowItalic
" }}}
" syn_end }}}
" syn_begin: sh/zsh {{{
" builtin: http://www.drchip.org/astronaut/vim/index.html#SYNTAX_SH {{{
highlight! link shRange Fg
highlight! link shTestOpr Orange
highlight! link shOption Aqua
highlight! link bashStatement Orange
highlight! link shOperator Orange
highlight! link shQuote Green
highlight! link shSet Orange
highlight! link shSetList Blue
highlight! link shSnglCase Orange
highlight! link shVariable Blue
highlight! link shVarAssign Orange
highlight! link shCmdSubRegion Green
highlight! link shCommandSub Orange
highlight! link shFunction GreenBold
highlight! link shFunctionKey RedItalic
" }}}
" syn_end }}}
" syn_begin: zsh {{{
" builtin: https://github.com/chrisbra/vim-zsh {{{
highlight! link zshOptStart PurpleItalic
highlight! link zshOption Blue
highlight! link zshSubst Yellow
highlight! link zshFunction GreenBold
highlight! link zshDeref Blue
highlight! link zshTypes Orange
highlight! link zshVariableDef Blue
" }}}
" syn_end }}}
" syn_begin: fish {{{
" vim-fish: https://github.com/georgewitteman/vim-fish {{{
highlight! link fishStatement Orange
highlight! link fishLabel RedItalic
highlight! link fishCommandSub Yellow
" }}}
" syn_end }}}
" syn_begin: ps1 {{{
" vim-ps1: https://github.com/PProvost/vim-ps1 {{{
highlight! link ps1FunctionInvocation AquaBold
highlight! link ps1FunctionDeclaration AquaBold
highlight! link ps1InterpolationDelimiter Yellow
highlight! link ps1BuiltIn Yellow
" }}}
" syn_end }}}
" syn_begin: vim {{{
call islands_dark#highlight('vimCommentTitle', s:palette.grey1, s:palette.none, 'bold')
highlight! link vimLet Orange
highlight! link vimFunction GreenBold
highlight! link vimIsCommand Fg
highlight! link vimUserFunc GreenBold
highlight! link vimFuncName GreenBold
highlight! link vimMap PurpleItalic
highlight! link vimNotation Aqua
highlight! link vimMapLhs Green
highlight! link vimMapRhs Green
highlight! link vimSetEqual Yellow
highlight! link vimSetSep Fg
highlight! link vimOption Aqua
highlight! link vimUserAttrbKey Yellow
highlight! link vimUserAttrb Green
highlight! link vimAutoCmdSfxList Aqua
highlight! link vimSynType Orange
highlight! link vimHiBang Orange
highlight! link vimSet Yellow
highlight! link vimSetSep Grey
highlight! link vimContinue Grey
" syn_end }}}
" syn_begin: make {{{
highlight! link makeIdent Aqua
highlight! link makeSpecTarget Yellow
highlight! link makeTarget Blue
highlight! link makeCommands Orange
" syn_end }}}
" syn_begin: cmake {{{
highlight! link cmakeCommand Orange
highlight! link cmakeKWconfigure_package_config_file Yellow
highlight! link cmakeKWwrite_basic_package_version_file Yellow
highlight! link cmakeKWExternalProject Aqua
highlight! link cmakeKWadd_compile_definitions Aqua
highlight! link cmakeKWadd_compile_options Aqua
highlight! link cmakeKWadd_custom_command Aqua
highlight! link cmakeKWadd_custom_target Aqua
highlight! link cmakeKWadd_definitions Aqua
highlight! link cmakeKWadd_dependencies Aqua
highlight! link cmakeKWadd_executable Aqua
highlight! link cmakeKWadd_library Aqua
highlight! link cmakeKWadd_link_options Aqua
highlight! link cmakeKWadd_subdirectory Aqua
highlight! link cmakeKWadd_test Aqua
highlight! link cmakeKWbuild_command Aqua
highlight! link cmakeKWcmake_host_system_information Aqua
highlight! link cmakeKWcmake_minimum_required Aqua
highlight! link cmakeKWcmake_parse_arguments Aqua
highlight! link cmakeKWcmake_policy Aqua
highlight! link cmakeKWconfigure_file Aqua
highlight! link cmakeKWcreate_test_sourcelist Aqua
highlight! link cmakeKWctest_build Aqua
highlight! link cmakeKWctest_configure Aqua
highlight! link cmakeKWctest_coverage Aqua
highlight! link cmakeKWctest_memcheck Aqua
highlight! link cmakeKWctest_run_script Aqua
highlight! link cmakeKWctest_start Aqua
highlight! link cmakeKWctest_submit Aqua
highlight! link cmakeKWctest_test Aqua
highlight! link cmakeKWctest_update Aqua
highlight! link cmakeKWctest_upload Aqua
highlight! link cmakeKWdefine_property Aqua
highlight! link cmakeKWdoxygen_add_docs Aqua
highlight! link cmakeKWenable_language Aqua
highlight! link cmakeKWenable_testing Aqua
highlight! link cmakeKWexec_program Aqua
highlight! link cmakeKWexecute_process Aqua
highlight! link cmakeKWexport Aqua
highlight! link cmakeKWexport_library_dependencies Aqua
highlight! link cmakeKWfile Aqua
highlight! link cmakeKWfind_file Aqua
highlight! link cmakeKWfind_library Aqua
highlight! link cmakeKWfind_package Aqua
highlight! link cmakeKWfind_path Aqua
highlight! link cmakeKWfind_program Aqua
highlight! link cmakeKWfltk_wrap_ui Aqua
highlight! link cmakeKWforeach Aqua
highlight! link cmakeKWfunction Aqua
highlight! link cmakeKWget_cmake_property Aqua
highlight! link cmakeKWget_directory_property Aqua
highlight! link cmakeKWget_filename_component Aqua
highlight! link cmakeKWget_property Aqua
highlight! link cmakeKWget_source_file_property Aqua
highlight! link cmakeKWget_target_property Aqua
highlight! link cmakeKWget_test_property Aqua
highlight! link cmakeKWif Aqua
highlight! link cmakeKWinclude Aqua
highlight! link cmakeKWinclude_directories Aqua
highlight! link cmakeKWinclude_external_msproject Aqua
highlight! link cmakeKWinclude_guard Aqua
highlight! link cmakeKWinstall Aqua
highlight! link cmakeKWinstall_files Aqua
highlight! link cmakeKWinstall_programs Aqua
highlight! link cmakeKWinstall_targets Aqua
highlight! link cmakeKWlink_directories Aqua
highlight! link cmakeKWlist Aqua
highlight! link cmakeKWload_cache Aqua
highlight! link cmakeKWload_command Aqua
highlight! link cmakeKWmacro Aqua
highlight! link cmakeKWmark_as_advanced Aqua
highlight! link cmakeKWmath Aqua
highlight! link cmakeKWmessage Aqua
highlight! link cmakeKWoption Aqua
highlight! link cmakeKWproject Aqua
highlight! link cmakeKWqt_wrap_cpp Aqua
highlight! link cmakeKWqt_wrap_ui Aqua
highlight! link cmakeKWremove Aqua
highlight! link cmakeKWseparate_arguments Aqua
highlight! link cmakeKWset Aqua
highlight! link cmakeKWset_directory_properties Aqua
highlight! link cmakeKWset_property Aqua
highlight! link cmakeKWset_source_files_properties Aqua
highlight! link cmakeKWset_target_properties Aqua
highlight! link cmakeKWset_tests_properties Aqua
highlight! link cmakeKWsource_group Aqua
highlight! link cmakeKWstring Aqua
highlight! link cmakeKWsubdirs Aqua
highlight! link cmakeKWtarget_compile_definitions Aqua
highlight! link cmakeKWtarget_compile_features Aqua
highlight! link cmakeKWtarget_compile_options Aqua
highlight! link cmakeKWtarget_include_directories Aqua
highlight! link cmakeKWtarget_link_directories Aqua
highlight! link cmakeKWtarget_link_libraries Aqua
highlight! link cmakeKWtarget_link_options Aqua
highlight! link cmakeKWtarget_precompile_headers Aqua
highlight! link cmakeKWtarget_sources Aqua
highlight! link cmakeKWtry_compile Aqua
highlight! link cmakeKWtry_run Aqua
highlight! link cmakeKWunset Aqua
highlight! link cmakeKWuse_mangled_mesa Aqua
highlight! link cmakeKWvariable_requires Aqua
highlight! link cmakeKWvariable_watch Aqua
highlight! link cmakeKWwrite_file Aqua
" syn_end }}}
" syn_begin: json {{{
highlight! link jsonKeyword Orange
highlight! link jsonQuote Grey
highlight! link jsonBraces Fg
" syn_end }}}
" syn_begin: yaml {{{
highlight! link yamlKey Orange
highlight! link yamlConstant Purple
" syn_end }}}
" syn_begin: toml {{{
call islands_dark#highlight('tomlTable', s:palette.purple, s:palette.none, 'bold')
highlight! link tomlKey Orange
highlight! link tomlBoolean Aqua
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
call islands_dark#highlight('dosiniHeader', s:palette.red, s:palette.none, 'bold')
highlight! link dosiniLabel Yellow
highlight! link dosiniValue Green
highlight! link dosiniNumber Green
" syn_end }}}
" syn_begin: help {{{
call islands_dark#highlight('helpNote', s:palette.purple, s:palette.none, 'bold')
call islands_dark#highlight('helpHeadline', s:palette.red, s:palette.none, 'bold')
call islands_dark#highlight('helpHeader', s:palette.orange, s:palette.none, 'bold')
call islands_dark#highlight('helpURL', s:palette.green, s:palette.none, 'underline')
call islands_dark#highlight('helpHyperTextEntry', s:palette.yellow, s:palette.none, 'bold')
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
call islands_dark#highlight('NeotestExpandMarker', s:palette.bg5, s:palette.none)
highlight! link NeotestAdapterName Red
highlight! link NeotestMarked Orange
highlight! link NeotestTarget Red
endif
" syn_end }}}
" syn_begin: mason {{{
" https://github.com/williamboman/mason.nvim
call islands_dark#highlight('MasonHeader', s:palette.bg0, s:palette.red, 'bold')
call islands_dark#highlight('MasonHeaderSecondary', s:palette.bg0, s:palette.orange, 'bold')
highlight! link MasonHighlight Green
highlight! link MasonHighlightSecondary Yellow
call islands_dark#highlight('MasonHighlightBlock', s:palette.bg0, s:palette.orange)
call islands_dark#highlight('MasonHighlightBlockBold', s:palette.bg0, s:palette.orange, 'bold')
call islands_dark#highlight('MasonHighlightBlockSecondary', s:palette.bg0, s:palette.red)
call islands_dark#highlight('MasonHighlightBlockBoldSecondary', s:palette.bg0, s:palette.red, 'bold')
call islands_dark#highlight('MasonMuted', s:palette.grey0, s:palette.none)
call islands_dark#highlight('MasonMutedBlock', s:palette.bg0, s:palette.grey0)
" syn_end }}}
" }}}

" vim: set sw=2 ts=2 sts=2 et tw=80 ft=vim fdm=marker fmr={{{,}}}:
