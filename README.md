# islands-colorscheme.nvim

A dark colorscheme for Neovim and Vim, inspired by [gruvbox-material](https://github.com/sainnhe/gruvbox-material)
and the **Islands Dark** theme of IntelliJ IDEA.

Colorscheme name: `islands-dark`. Dark only.

## Why another dark color scheme

I'm a big fan of gruvbox and similar dark colour schemes, but I prefer a darker background and colours that are
softer on the eyes. This scheme keeps the warm gruvbox character and puts it on the darker, neutral background of
IntelliJ's Islands Dark.

It is made for long working days: maximum comfort for the eyes and minimum distraction from the code.

- **Very little blue.** Bright, saturated blue is the most tiring colour on a dark background over a long session,
  so the syntax colours are warm and muted: red, orange, yellow, green, dusty rose. The few cool colours
  (fields, parameters) are soft and desaturated.
- **Soft contrast.** Text is light grey on a dark neutral background, not pure white on black, so nothing glares.
- **Calm interface.** The file tree, line numbers, inlay hints and other panels are dimmer than the code,
  so the eye stays on the code.
- **Colour carries meaning.** Each kind of symbol has one colour, and bold and italic are used sparingly, so the
  structure of the code is readable at a glance.

![Java code in islands-dark](photos/java-code-example.png)

![Rust code in islands-dark](photos/rust-code-example.png)

![Lua code in islands-dark](photos/lua-code-example.png)

## Install

lazy.nvim:

```lua
{
    "sergii-dudar/islands-colorscheme.nvim",
    lazy = false,
    priority = 1000,
    config = function()
        vim.g.islands_dark_enable_bold = true
        vim.g.islands_dark_enable_italic = true
        vim.cmd.colorscheme("islands-dark")
    end,
}
```

For a local checkout, replace the first line with `dir = "~/path/to/islands-colorscheme.nvim"`.

Set the options before `:colorscheme islands-dark`. A lualine theme (`islands-dark`), an airline theme and a
lightline colorscheme (`islands_dark`) are included.

## Syntax colours

| Element | Colour |
| --- | --- |
| keywords, modifiers | dusty red `#C96B68` |
| operators | orange `#E78A4E` |
| functions and methods | light green `#A9B665`, bold with `enable_bold` |
| classes, records, enums | yellow `#D8A657`, italic with `enable_italic` |
| packages and modules (Java packages, Rust modules) | warm grey `#A39684`, italic with `enable_italic` |
| interfaces | yellow `#D8A657` italic |
| annotations | purple `#D3869B`, bold with `enable_bold` |
| type parameters, labels, Rust lifetimes | teal `#16BAAC` |
| fields, properties | blue-green `#7DAEA3` |
| static fields, constants (with a language server) | terracotta `#C48F7A`, italic with `enable_italic` |
| enum members | periwinkle `#9CA3D4`, italic with `enable_italic` |
| parameters | violet `#B189F5` |
| local variables (Java, with jdtls) | dusty rose `#C9A0A8` |
| strings | green `#6AAB73` |
| numbers, booleans, constants | purple `#C77DBB` |
| other identifiers | `#BCBEC4` (editor foreground) |
| brackets by type: `()` / `[]` / `{}` / `<>` | grey `#A6A9B1` / sage `#92B692` / sand `#C1AB7F` / mauve `#BE9EC5` |
| delimiters, comments | grey `#82868D`, comments italic with `disable_italic_comment = 0` |
| doc comments | `#6B9079` italic |
| doc tags: Javadoc, JSDoc, Lua annotations, C# XML doc tags (`@param`, `@return`, `<summary>`) | grey `#82868D` italic |
| markup tags | `#D5B778` |
| inlay hints | `#5C5F66` |
| TODO | `#8BB33D` bold italic |
| deprecated symbols | strikethrough |

### Language servers and Treesitter queries

Treesitter alone cannot tell some names apart, so these get their colour when a language server attaches:

- Java (jdtls): class vs. interface, static members, enum members vs. constants, deprecated symbols, local
  variables, Javadoc tags. Method parameters and record components are both plain until jdtls attaches; then
  parameters turn violet and record components stay plain.
- Rust (rust-analyzer): constants and statics get the static-field colour, enum variants (also `Some`, `None`,
  `Ok`, `Err`) the enum-member colour, lifetimes the type-parameter colour.
- Go (gopls): constants and package-level variables get the static-field colour; `nil`, `iota`, `true` and
  `false` are purple italic; package names are plain text and import paths stay strings.
- C# (OmniSharp): constants and static fields get the static-field colour; attributes keep the annotation
  colour; builtin types, `null`, `true` and `this` keep their Treesitter colours (OmniSharp reports all of them
  as keywords).
- JavaScript and TypeScript: ALL_CAPS constants keep their purple.
- Lua (lua_ls): ALL_CAPS names and the module table `M` are plain variables, as lua_ls reports them; `self` and
  the standard library tables (`string`, `table`, `math`) are purple italic from the start.
- Haskell (haskell-language-server, with its `semanticTokens` plugin switched on): names in import and export
  lists and class methods turn into functions, record fields used as functions get the field colour. Data
  constructors have the enum-member colour, type variables the type-parameter colour and module qualifiers the
  package colour from the start; `True`, `False` and `otherwise` stay purple italic.

Comments, operators and macros always keep their Treesitter colours, so doc comments and `println!` do not change
colour when a server attaches.

The theme ships small Treesitter queries in `queries/`; each one extends the stock query of its language:

- Brackets by type for Java, Rust, Lua, Go, Python, Bash, C#, JavaScript, TypeScript, JSON and Haskell. Other
  languages show brackets in the plain text colour. For one bracket colour everywhere, set the four `bracket_*`
  palette keys to the same value.
- Names that would otherwise change colour when a server attaches: Java package names, Go conversions such as
  `float64(x)`, the class name in `new Foo()` (JavaScript, TypeScript), C# namespaces in `using` lines and C#
  attribute names, Haskell type variables, module qualifiers (`Map.lookup`) and functions between backticks.

## Interface colours

| Element | Colour |
| --- | --- |
| editor background / foreground | `#191A1C` / `#BCBEC4` (`background = 'hard'`) |
| side panels (file tree) | `#131314` |
| cursor line | `#1F2024` |
| selection | `#1E335A` |
| list and menu selection | `#223557` |
| search / incremental search | `#153E49` / `#BA9752` |
| word under the cursor | `#32302F` |
| treesitter-context bar | `#1D1E21` |
| current line number | `#A1A3AB` |
| diff: added / changed line / changed text / deleted | `#203B2D` / `#22313F` / `#263F57` / `#3B3D3D` |
| debugger: current line / breakpoint line | `#1B3B71` / `#40252B` |
| Markdown code blocks and inline code | `#212326` |

Selection, diff and debugger backgrounds are darker than IntelliJ's, so that keywords and comments stay readable
on them. Terminal buffers (`:terminal`, lazygit, build output) keep the hues of IntelliJ's terminal palette at the
saturation of the syntax colours.

File tree (neo-tree):

| Item | Colour |
| --- | --- |
| file and folder names | `#B6B8BF` |
| folder icons | `#6F737A` |
| added | green `#57965C` |
| modified | blue-green `#7DAEA3` |
| deleted | red `#D67069` |
| conflict | yellow `#D8A657` |
| staged, unstaged | purple `#D3869B` |
| untracked | `#BCBEC4` |
| ignored | grey `#82868D` italic |

## Options

All options are `g:islands_dark_<name>` (`vim.g.islands_dark_<name>` in Lua).

| Option | Values | Default |
| --- | --- | --- |
| `background` | `'hard'` (Islands Dark, `#191A1C`), `'medium'` (Dark, `#1E1F22`), `'soft'` (`#2B2D30`) | `'hard'` |
| `enable_bold` | `0`, `1`: bold functions and annotations | `0` |
| `enable_italic` | `0`, `1`: italic types, and italic keywords in Vim syntax | `0` |
| `disable_italic_comment` | `1`: upright comments, `0`: italic comments | `1` |
| `visual` | `'islands'`, `'grey background'`, `'green background'`, `'blue background'`, `'red background'`, `'reverse'` | `'islands'` |
| `menu_selection_background` | `'islands'`, `'grey'`, `'red'`, `'orange'`, `'yellow'`, `'green'`, `'aqua'`, `'blue'`, `'purple'` | `'islands'` |
| `float_style` | `'bright'` (popup background `#26282C`), `'dim'`, `'blend'` (editor background) | `'bright'` |
| `transparent_background` | `0`, `1`, `2` | `0` |
| `dim_inactive_windows` | `0`, `1` | `0` |
| `cursor` | `'auto'`, `'red'`, `'orange'`, `'yellow'`, `'green'`, `'aqua'`, `'blue'`, `'purple'` | not set |
| `sign_column_background` | `'none'`, `'grey'`, `'linenr'` | `'none'` |
| `spell_foreground` | `'none'`, `'colored'` | `'none'` |
| `ui_contrast` | `'low'`, `'high'` | `'low'` |
| `show_eob` | `1`, `0` | `1` |
| `current_word` | `'grey background'`, `'high contrast background'`, `'bold'`, `'underline'`, `'italic'` | `'grey background'` |
| `inlay_hints_background` | `'none'`, `'dimmed'` | `'none'` |
| `statusline_style` | `'default'`, `'mix'`, `'original'` | `'default'` |
| `diagnostic_text_highlight` | `0`, `1` | `0` |
| `diagnostic_line_highlight` | `0`, `1` | `0` |
| `diagnostic_virtual_text` | `'grey'`, `'colored'`, `'highlighted'` | `'grey'` |
| `disable_terminal_colors` | `0`, `1` | `0` |
| `better_performance` | `0`, `1`: generate per-filetype files under `after/syntax` | `0` |
| `colors_override` | dictionary of palette keys, see below | `{}` |

### Overriding colours

Every colour is a palette key in `islands_dark#get_palette()` (`autoload/islands_dark.vim`); each value is
`{ gui, cterm }`:

```lua
vim.g.islands_dark_colors_override = {
    parameter = { "#a9a1e1", "146" },
    bg_dim = { "#191a1c", "234" }, -- side panels on the editor background
}
```

| Key | Used for |
| --- | --- |
| `bg_dim`, `bg0` … `bg5` | backgrounds, from side panels to borders |
| `fg0`, `fg1`, `grey0` … `grey2` | text and greys |
| `red`, `orange`, `yellow`, `green`, `aqua`, `blue`, `purple` | diagnostics, git, interface |
| `keyword`, `operator`, `func`, `type`, `interface`, `namespace`, `annotation`, `type_param` | syntax |
| `bracket_round`, `bracket_square`, `bracket_curly`, `bracket_angle` | brackets by type |
| `field`, `static_field`, `enum_member`, `parameter`, `local_var`, `inlay`, `line_nr`, `doc`, `doc_tag`, `tag`, `todo`, `link` | syntax, line numbers |
| `bg_selection`, `bg_menu_sel`, `bg_search`, `bg_incsearch`, `bg_current_word`, `bg_context` | interface |
| `tree_name`, `tree_added`, `tree_deleted`, `icon_*`, `fs_*`, `vcs_*` | file tree, icons, file status, gutter |

## Supported plugins

| Area | Plugins |
| --- | --- |
| Pickers, explorer, dashboard, input, notifications, indent guides, lazygit | [snacks.nvim](https://github.com/folke/snacks.nvim) |
| File trees | [neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim), [fyler.nvim](https://github.com/A7Lavinraj/fyler.nvim), nvim-tree |
| Completion | [blink.cmp](https://github.com/Saghen/blink.cmp), nvim-cmp |
| Syntax | nvim-treesitter, nvim-treesitter-context, LSP semantic tokens, [render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim), [todo-comments.nvim](https://github.com/folke/todo-comments.nvim) |
| Diagnostics and lists | [trouble.nvim](https://github.com/folke/trouble.nvim), [outline.nvim](https://github.com/hedyhli/outline.nvim), [grug-far.nvim](https://github.com/MagicDuck/grug-far.nvim) |
| Git | [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim), [diffview.nvim](https://github.com/sindrets/diffview.nvim), lazygit through snacks |
| Debugging and tasks | nvim-dap, nvim-dap-ui, nvim-dap-virtual-text, [overseer.nvim](https://github.com/stevearc/overseer.nvim) |
| UI | [which-key.nvim](https://github.com/folke/which-key.nvim), [noice.nvim](https://github.com/folke/noice.nvim), [lazy.nvim](https://github.com/folke/lazy.nvim), mason.nvim, lualine |
| Motion and editing | [flash.nvim](https://github.com/folke/flash.nvim), [multicursor.nvim](https://github.com/jake-stewart/multicursor.nvim), quick-scope, vim-illuminate |
| Icons | [mini.icons](https://github.com/nvim-mini/mini.icons) |
| Plain floats | harpoon, goto-preview, actions-preview.nvim, pretty_hover |
| Other | crates.nvim, undotree |

Also covered: telescope, fzf-lua, mini.nvim, nvim-notify, barbar, lspsaga, neotest, hop, indent-blankline,
rainbow-delimiters, nvim-navic, coc.nvim, ALE, vim-airline, lightline, and Vim syntax for the common file types.

## Licence

Apache-2.0 (`LICENSE`).

## Thanks

- [gruvbox-material](https://github.com/sainnhe/gruvbox-material) by sainnhe (MIT): the warm colour roles, the option
  handling and the wide plugin coverage of this scheme started from it.
- [gruvbox](https://github.com/morhetz/gruvbox) by morhetz: the original palette that started it all.
- JetBrains: the Islands Dark theme of IntelliJ IDEA, the source of the backgrounds and interface colours.
