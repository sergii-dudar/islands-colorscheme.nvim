" =============================================================================
" URL: https://github.com/sergii-dudar/islands-colorscheme.nvim
" Filename: autoload/islands_dark.vim
" License: Apache-2.0
" =============================================================================

function! islands_dark#get_configuration() "{{{
  let float_style = get(g:, 'islands_dark_float_style', 'bright')
  if float_style ==# 'none'
    let float_style = 'blend'
    echoerr "g:islands_dark_float_style='none' was renamed to 'blend'"
  endif

  return {
        \ 'background': get(g:, 'islands_dark_background', 'hard'),
        \ 'foreground': get(g:, 'islands_dark_foreground', get(g:, 'islands_dark_palette', 'material')),
        \ 'transparent_background': get(g:, 'islands_dark_transparent_background', 0),
        \ 'dim_inactive_windows': get(g:, 'islands_dark_dim_inactive_windows', 0),
        \ 'disable_italic_comment': get(g:, 'islands_dark_disable_italic_comment', 1),
        \ 'enable_bold': get(g:, 'islands_dark_enable_bold', 0),
        \ 'enable_italic': get(g:, 'islands_dark_enable_italic', 0),
        \ 'cursor': get(g:, 'islands_dark_cursor', ''),
        \ 'visual': get(g:, 'islands_dark_visual', 'islands'),
        \ 'menu_selection_background': get(g:, 'islands_dark_menu_selection_background', 'islands'),
        \ 'sign_column_background': get(g:, 'islands_dark_sign_column_background', 'none'),
        \ 'spell_foreground': get(g:, 'islands_dark_spell_foreground', 'none'),
        \ 'ui_contrast': get(g:, 'islands_dark_ui_contrast', 'low'),
        \ 'show_eob': get(g:, 'islands_dark_show_eob', 1),
        \ 'float_style': float_style,
        \ 'sidebar_style': get(g:, 'islands_dark_sidebar_style', 'dim'),
        \ 'current_word': get(g:, 'islands_dark_current_word', get(g:, 'islands_dark_transparent_background', 0) == 0 ? 'grey background' : 'bold'),
        \ 'inlay_hints_background': get(g:, 'islands_dark_inlay_hints_background', 'none'),
        \ 'statusline_style': get(g:, 'islands_dark_statusline_style', 'default'),
        \ 'lightline_disable_bold': get(g:, 'islands_dark_lightline_disable_bold', 0),
        \ 'diagnostic_text_highlight': get(g:, 'islands_dark_diagnostic_text_highlight', 0),
        \ 'diagnostic_line_highlight': get(g:, 'islands_dark_diagnostic_line_highlight', 0),
        \ 'diagnostic_virtual_text': get(g:, 'islands_dark_diagnostic_virtual_text', 'grey'),
        \ 'disable_terminal_colors': get(g:, 'islands_dark_disable_terminal_colors', 0),
        \ 'better_performance': get(g:, 'islands_dark_better_performance', 0),
        \ 'semantic_highlighting': get(g:, 'islands_dark_semantic_highlighting', 0),
        \ 'semantic_colors': get(g:, 'islands_dark_semantic_colors', ['#529d52', '#be7070', '#3d7676', '#be9970', '#9d527c']),
        \ 'colors_override': get(g:, 'islands_dark_colors_override', {}),
        \ }
endfunction "}}}
function! islands_dark#get_palette(background, foreground, colors_override) "{{{
  " Colours come from IntelliJ IDEA's own resources: themes/islands/ManyIslandsDark.theme.json (UI),
  " themes/islands/IslandSchemeDark.xml (editor scheme `Islands Dark`) and its parent scheme `Darcula`
  " (selection, diff, terminal). Selection, diff and debugger backgrounds are darker than IntelliJ's, so that
  " the darkest syntax colours stay readable on them. `a:foreground` is accepted and ignored.
  if a:background ==# 'medium' "{{{ `Dark` (the New UI theme before Islands)
    let palette1 = {
          \ 'bg_dim':           ['#18191b',   '233'],
          \ 'bg0':              ['#1e1f22',   '234'],
          \ 'bg1':              ['#26282e',   '235'],
          \ 'bg2':              ['#2b2d30',   '236'],
          \ 'bg3':              ['#2b2d30',   '236'],
          \ 'bg4':              ['#393b40',   '237'],
          \ 'bg5':              ['#4e5157',   '239'],
          \ 'bg_statusline1':   ['#2b2d30',   '236'],
          \ 'bg_statusline2':   ['#313438',   '236'],
          \ 'bg_statusline3':   ['#43454a',   '238'],
          \ 'bg_code':          ['#2b2d30',   '236']
          \ } "}}}
  elseif a:background ==# 'soft' "{{{
    let palette1 = {
          \ 'bg_dim':           ['#222427',   '235'],
          \ 'bg0':              ['#2b2d30',   '236'],
          \ 'bg1':              ['#313438',   '236'],
          \ 'bg2':              ['#35373c',   '237'],
          \ 'bg3':              ['#393b40',   '237'],
          \ 'bg4':              ['#43454a',   '238'],
          \ 'bg5':              ['#5a5d63',   '241'],
          \ 'bg_statusline1':   ['#35373c',   '237'],
          \ 'bg_statusline2':   ['#393b40',   '237'],
          \ 'bg_statusline3':   ['#4e5157',   '239'],
          \ 'bg_code':          ['#35373c',   '237'],
          \ 'line_nr':          ['#6e727a',   '243'],
          \ 'inlay':            ['#52555c',   '240']
          \ } "}}}
  else "{{{ 'hard': Islands Dark
    let palette1 = {
          \ 'bg_dim':           ['#131314',   '233'],
          \ 'bg0':              ['#191a1c',   '234'],
          \ 'bg1':              ['#1f2024',   '234'],
          \ 'bg2':              ['#212326',   '235'],
          \ 'bg3':              ['#26282c',   '235'],
          \ 'bg4':              ['#393b40',   '237'],
          \ 'bg5':              ['#4b5059',   '239'],
          \ 'bg_statusline1':   ['#26282c',   '235'],
          \ 'bg_statusline2':   ['#2b2d30',   '236'],
          \ 'bg_statusline3':   ['#393b40',   '237'],
          \ 'bg_code':          ['#212326',   '235']
          \ }
  endif "}}}
  let palette2 = {
        \ 'bg_visual_red':    ['#402929',   '52'],
        \ 'bg_visual_yellow': ['#44321d',   '94'],
        \ 'bg_visual_green':  ['#203b2a',   '22'],
        \ 'bg_visual_blue':   ['#25324d',   '17'],
        \ 'bg_visual_purple': ['#2b2245',   '54'],
        \ 'bg_diff_red':      ['#3b3d3d',   '237'],
        \ 'bg_diff_green':    ['#203b2d',   '22'],
        \ 'bg_diff_blue':     ['#22313f',   '17'],
        \ 'bg_diff_text':     ['#263f57',   '24'],
        \ 'bg_replace_removed':        ['#4f2c2f', '52'],
        \ 'bg_replace_added':          ['#2d543f', '22'],
        \ 'bg_replace_removed_line':   ['#312225', '236'],
        \ 'bg_replace_added_line':     ['#22342c', '236'],
        \ 'bg_replace_removed_cursor': ['#37282d', '237'],
        \ 'bg_replace_added_cursor':   ['#283a34', '237'],
        \ 'bg_current_word':  ['#32302f',   '236'],
        \ 'bg_current_word_write': ['#32302f', '236'],
        \ 'bg_selection':     ['#1e335a',   '24'],
        \ 'bg_menu_sel':      ['#223557',   '24'],
        \ 'bg_search':        ['#153e49',   '23'],
        \ 'bg_incsearch':     ['#ba9752',   '179'],
        \ 'bg_matchparen':    ['#43454a',   '238'],
        \ 'bg_indent':        ['#323438',   '236'],
        \ 'bg_exec':          ['#1b3b71',   '24'],
        \ 'bg_breakpoint':    ['#40252b',   '52'],
        \ 'fg0':              ['#bcbec4',   '250'],
        \ 'fg1':              ['#ced0d6',   '252'],
        \ 'red':              ['#e86671',   '203'],
        \ 'orange':           ['#cf8e6d',   '173'],
        \ 'yellow':           ['#e0bb65',   '179'],
        \ 'green':            ['#6aab73',   '71'],
        \ 'aqua':             ['#5cadb6',   '73'],
        \ 'blue':             ['#7ba3cf',   '110'],
        \ 'purple':           ['#c77dbb',   '175'],
        \ 'bg_red':           ['#e86671',   '203'],
        \ 'bg_green':         ['#6aab73',   '71'],
        \ 'bg_yellow':        ['#e0bb65',   '179'],
        \ 'annotation':       ['#d3869b',   '175'],
        \ 'keyword':          ['#c96b68',   '167'],
        \ 'field':            ['#7daea3',   '109'],
        \ 'static_field':     ['#9876aa',   '103'],
        \ 'enum_member':      ['#9ca3d4',   '146'],
        \ 'parameter':        ['#928264',   '101'],
        \ 'local_var':        ['#c9a0a8',   '181'],
        \ 'tree_added':       ['#57965c',   '65'],
        \ 'tree_deleted':     ['#d67069',   '167'],
        \ 'bg_context':       ['#1d1e21',   '234'],
        \ 'tree_name':        ['#b6b8bf',   '250'],
        \ 'operator':         ['#e78a4e',   '173'],
        \ 'tag':              ['#d5b778',   '180'],
        \ 'type_param':       ['#16baac',   '37'],
        \ 'func':             ['#a9b665',   '143'],
        \ 'type':             ['#d8a657',   '179'],
        \ 'inlay':            ['#43464d',   '238'],
        \ 'line_nr':          ['#5f636b',   '241'],
        \ 'interface':        ['#d8a657',   '179'],
        \ 'namespace':        ['#a39684',   '246'],
        \ 'bracket_round':    ['#a6a9b1',   '248'],
        \ 'bracket_square':   ['#92b692',   '108'],
        \ 'bracket_curly':    ['#c1ab7f',   '144'],
        \ 'bracket_angle':    ['#be9ec5',   '146'],
        \ 'embedded_keyword':     ['#c96b68', '167'],
        \ 'embedded_operator':    ['#6aab73', '71'],
        \ 'embedded_number':      ['#c77dbb', '175'],
        \ 'embedded_string':      ['#6aab73', '71'],
        \ 'embedded_property':    ['#7daea3', '109'],
        \ 'embedded_placeholder': ['#8d8496', '102'],
        \ 'embedded_function':    ['#a9b665', '143'],
        \ 'embedded_variable':    ['#c9a0a8', '181'],
        \ 'embedded_parameter':   ['#928264', '101'],
        \ 'embedded_type':        ['#d8a657', '179'],
        \ 'embedded_namespace':   ['#a39684', '246'],
        \ 'embedded_constant':    ['#d8a657', '179'],
        \ 'doc':              ['#6b9079',   '65'],
        \ 'doc_tag':          ['#82868d',   '244'],
        \ 'todo':             ['#8bb33d',   '107'],
        \ 'link':             ['#6d9be0',   '68'],
        \ 'markdown_text':    ['#89b482',   '108'],
        \ 'vcs_added':        ['#549159',   '65'],
        \ 'vcs_modified':     ['#375fad',   '25'],
        \ 'vcs_deleted':      ['#868a91',   '245'],
        \ 'fs_added':         ['#73bd79',   '107'],
        \ 'fs_modified':      ['#7ba3cf',   '110'],
        \ 'fs_deleted':       ['#6f737a',   '243'],
        \ 'fs_untracked':     ['#e88f89',   '174'],
        \ 'fs_ignored':       ['#d69a6b',   '173'],
        \ 'fs_conflict':      ['#de6a66',   '167'],
        \ 'icon_grey':        ['#ced0d6',   '252'],
        \ 'icon_folder':      ['#6f737a',   '243'],
        \ 'icon_blue':        ['#6d9be0',   '68'],
        \ 'icon_green':       ['#57965c',   '65'],
        \ 'icon_orange':      ['#c77d55',   '173'],
        \ 'icon_purple':      ['#b589ec',   '141'],
        \ 'icon_red':         ['#db5c5c',   '167'],
        \ 'icon_yellow':      ['#f2c55c',   '221']
        \ }
  let palette3 = {
        \ 'grey0':            ['#6f737a',   '243'],
        \ 'grey1':            ['#82868d',   '244'],
        \ 'grey2':            ['#a1a3ab',   '248'],
        \ 'none':             ['NONE',      'NONE']
        \ }
  " The per-background keys go in last, so a background can replace a shared colour (the soft background
  " lightens line numbers and inlay hints to keep their contrast).
  return extend(extend(extend(palette2, palette3), palette1), a:colors_override)
endfunction "}}}
function! islands_dark#highlight(group, fg, bg, ...) "{{{
  execute 'highlight' a:group
        \ 'guifg=' . a:fg[0]
        \ 'guibg=' . a:bg[0]
        \ 'ctermfg=' . a:fg[1]
        \ 'ctermbg=' . a:bg[1]
        \ 'gui=' . (a:0 >= 1 ?
          \ a:1 :
          \ 'NONE')
        \ 'cterm=' . (a:0 >= 1 ?
          \ a:1 :
          \ 'NONE')
        \ 'guisp=' . (a:0 >= 2 ?
          \ a:2[0] :
          \ 'NONE')
endfunction "}}}
function! islands_dark#syn_gen(path, last_modified, msg) "{{{
  " Generate the `after/syntax` directory.
  let full_content = join(readfile(a:path), "\n") " Get the content of `colors/islands-dark.vim`
  let syn_content = []
  let rootpath = islands_dark#syn_rootpath(a:path) " Get the path to place the `after/syntax` directory.
  call substitute(full_content, '" syn_begin.\{-}syn_end', '\=add(syn_content, submatch(0))', 'g') " Search for 'syn_begin.\{-}syn_end' (non-greedy) and put all the search results into a list.
  for content in syn_content
    let syn_list = []
    call substitute(matchstr(matchstr(content, 'syn_begin:.\{-}{{{'), ':.\{-}{{{'), '\(\w\|-\)\+', '\=add(syn_list, submatch(0))', 'g') " Get the file types. }}}}}}
    for syn in syn_list
      call islands_dark#syn_write(rootpath, syn, content) " Write the content.
    endfor
  endfor
  call islands_dark#syn_write(rootpath, 'text', "let g:islands_dark_last_modified = '" . a:last_modified . "'") " Write the last modified time to `after/syntax/text/islands_dark.vim`
  let syntax_relative_path = has('win32') ? '\after\syntax' : '/after/syntax'
  if a:msg ==# 'update'
    echohl WarningMsg | echom '[islands-dark] Updated ' . rootpath . syntax_relative_path | echohl None
    call islands_dark#ftplugin_detect(a:path)
  else
    echohl WarningMsg | echom '[islands-dark] Generated ' . rootpath . syntax_relative_path | echohl None
    execute 'set runtimepath+=' . fnameescape(fnamemodify(rootpath, ':p')) . 'after'
  endif
endfunction "}}}
function! islands_dark#syn_write(rootpath, syn, content) "{{{
  " Write the content.
  let syn_path = a:rootpath . '/after/syntax/' . a:syn . '/islands_dark.vim' " The path of a syntax file.
  " create a new file if it doesn't exist
  if !filereadable(syn_path)
    call mkdir(a:rootpath . '/after/syntax/' . a:syn, 'p')
    call writefile([
          \ "if !exists('g:colors_name') || g:colors_name !=# 'islands-dark'",
          \ '    finish',
          \ 'endif'
          \ ], syn_path, 'a') " Abort if the current color scheme is not islands-dark.
    call writefile([
          \ "if index(g:islands_dark_loaded_file_types, '" . a:syn . "') ==# -1",
          \ "    call add(g:islands_dark_loaded_file_types, '" . a:syn . "')",
          \ 'else',
          \ '    finish',
          \ 'endif'
          \ ], syn_path, 'a') " Abort if this file type has already been loaded.
  endif
  " If there is something like `call islands_dark#highlight()`, then add
  " code to initialize the palette and configuration.
  if matchstr(a:content, 'islands_dark#highlight') !=# ''
    call writefile([
          \ 'let s:configuration = islands_dark#get_configuration()',
          \ 'let s:palette = islands_dark#get_palette(s:configuration.background, s:configuration.foreground, s:configuration.colors_override)'
          \ ], syn_path, 'a')
  endif
  " Append the content.
  call writefile(split(a:content, "\n"), syn_path, 'a')
  " Add modeline.
  call writefile(['" vim: set sw=2 ts=2 sts=2 et tw=80 ft=vim fdm=marker fmr={{{,}}}:'], syn_path, 'a')
endfunction "}}}
function! islands_dark#syn_rootpath(path) "{{{
  let plugin_path = fnamemodify(a:path, ':p:h:h')
  " Get the directory where `after/syntax` is generated.
  if (matchstr(a:path, '^/usr/share') ==# '' && filewritable(plugin_path) == 2) " Return the plugin directory. The `after/syntax` directory should never be generated in `/usr/share`, even if you are a root user.
    return plugin_path
  else " Use vim home directory.
    if has('nvim')
      return stdpath('config')
    else
      return expand('~') . '/.vim'
    endif
  endif
endfunction "}}}
function! islands_dark#syn_newest(path, last_modified) "{{{
  " Determine whether the current syntax files are up to date by comparing the last modified time in `colors/islands-dark.vim` and `after/syntax/text/islands_dark.vim`.
  let rootpath = islands_dark#syn_rootpath(a:path)
  execute 'source ' . rootpath . '/after/syntax/text/islands_dark.vim'
  return a:last_modified ==# g:islands_dark_last_modified ? 1 : 0
endfunction "}}}
function! islands_dark#syn_clean(path, msg) "{{{
  " Clean the `after/syntax` directory.
  let rootpath = islands_dark#syn_rootpath(a:path)
  " Remove `after/syntax/**/islands_dark.vim`.
  let file_list = split(globpath(rootpath, 'after/syntax/**/islands_dark.vim'), "\n")
  for file in file_list
    call delete(file)
  endfor
  " Remove empty directories.
  let dir_list = split(globpath(rootpath, 'after/syntax/*'), "\n")
  for dir in dir_list
    if globpath(dir, '*') ==# ''
      call delete(dir, 'd')
    endif
  endfor
  if globpath(rootpath . '/after/syntax', '*') ==# ''
    call delete(rootpath . '/after/syntax', 'd')
  endif
  if globpath(rootpath . '/after', '*') ==# ''
    call delete(rootpath . '/after', 'd')
  endif
  if a:msg
    let syntax_relative_path = has('win32') ? '\after\syntax' : '/after/syntax'
    echohl WarningMsg | echom '[islands-dark] Cleaned ' . rootpath . syntax_relative_path | echohl None
  endif
endfunction "}}}
function! islands_dark#syn_exists(path) "{{{
  return filereadable(islands_dark#syn_rootpath(a:path) . '/after/syntax/text/islands_dark.vim')
endfunction "}}}
function! islands_dark#ftplugin_detect(path) "{{{
  " Check if /after/ftplugin exists.
  " This directory is generated in earlier versions, users may need to manually clean it.
  let rootpath = islands_dark#syn_rootpath(a:path)
  if filereadable(islands_dark#syn_rootpath(a:path) . '/after/ftplugin/text/islands_dark.vim')
    let ftplugin_relative_path = has('win32') ? '\after\ftplugin' : '/after/ftplugin'
    echohl WarningMsg | echom '[islands-dark] Detected ' . rootpath . ftplugin_relative_path | echohl None
    echohl WarningMsg | echom '[islands-dark] This directory is no longer used, you may need to manually delete it.' | echohl None
  endif
endfunction "}}}

" vim: set sw=2 ts=2 sts=2 et tw=80 ft=vim fdm=marker fmr={{{,}}}:
