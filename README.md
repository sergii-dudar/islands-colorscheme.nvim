# islands-colorscheme.nvim

IntelliJ IDEA's **Islands Dark** theme for Neovim (and Vim), built on the design of
[gruvbox-material](https://github.com/sainnhe/gruvbox-material): the same options, the same plugin coverage,
the same lualine / airline / lightline themes, with IntelliJ's colours.

Licence: Apache-2.0 (`LICENSE`). The parts derived from gruvbox-material stay under its MIT licence, see
`LICENSE-gruvbox-material`.

Colorscheme name: `islands-dark`. Dark only.

## Where the colours come from

Read from the IDE's own resources (`lib/intellij.platform.resources.jar`, build IU-263):

| Source | Used for |
| --- | --- |
| `themes/islands/IslandSchemeDark.xml` (editor scheme `Islands Dark`) | editor background/foreground, caret row, line numbers, syntax, gutter change markers, file status, usages under the caret |
| `themes/islands/ManyIslandsDark.theme.json` | popups, status line, list selection, borders |
| `DefaultColorSchemesManager.xml`, scheme `Darcula` (the parent scheme) | selection, diff, terminal palette |

## Syntax roles

The roles are gruvbox-material's (everything gets a colour), the colours are IntelliJ's:

| Element | Colour |
| --- | --- |
| keywords | red `#EA6962` (gruvbox-material) |
| modifiers, operators | orange `#E78A4E` (gruvbox-material) |
| functions and methods, declarations and calls | light green `#A9B665` (gruvbox-material's own green), bold with `enable_bold` |
| classes, enums, packages | yellow `#D8A657` italic (gruvbox-material's own) |
| interfaces | as classes (own palette key `interface`) |
| type parameters, labels | teal `#16BAAC` |
| strings | green `#6AAB73` |
| numbers, booleans | purple `#C77DBB` |
| constants (Treesitter only) | purple |
| static fields, enum members | field blue, as other fields |
| fields, properties | blue `#7DAEA3` (gruvbox-material's own) |
| parameters | violet `#B189F5` (in Java once jdtls is attached) |
| local variables (Java, with jdtls) | dusty rose `#C9A0A8` |
| record component declarations | plain text |
| annotations | purple `#D3869B` (gruvbox-material's own), bold with `enable_bold` |
| other identifiers, brackets | `#BCBEC4` (editor foreground) |
| delimiters, comments | grey `#7A7E85` |
| doc comments | `#5F826B` italic |
| markup tags | `#D5B778` |
| TODO | `#8BB33D` bold italic |

Type parameters, constants and doc comments are coloured beyond what gruvbox-material does. Class vs. interface
and static members need LSP semantic tokens.

## Install (lazy.nvim, local checkout)

```lua
{
    dir = "~/serhii.home/personal/git/islands-colorscheme.nvim",
    name = "islands-colorscheme.nvim",
    lazy = false,
    priority = 1000,
    config = function()
        vim.g.islands_dark_background = "hard"
        vim.cmd.colorscheme("islands-dark")
    end,
}
```

## Options

Every `g:gruvbox_material_*` option exists as `g:islands_dark_*` with the same values (see
`islands_dark#get_configuration()` in `autoload/islands_dark.vim`). Differences:

| Option | Values | Default |
| --- | --- | --- |
| `background` | `'hard'` = Islands Dark (`#191A1C`), `'medium'` = Dark (`#1E1F22`), `'soft'` (`#2B2D30`) | `'hard'` |
| `foreground` | accepted, ignored (one palette) | |
| `visual` | gruvbox values + `'islands'` (selection `#214283`) | `'islands'` |
| `menu_selection_background` | gruvbox values + `'islands'` (`#2A4371`) | `'islands'` |
| `disable_italic_comment` | `0` / `1` | `1` (IntelliJ comments are upright) |
| `enable_italic` | `1` also makes keywords italic, as in gruvbox-material | `0` |
| `enable_bold` | `1` makes function declarations bold | `0` |
| `float_style` | `'bright'` = IntelliJ popup background `#26282C`, `'dim'`, `'blend'` | `'bright'` |
| `colors_override` | any palette key, e.g. `{ bg_dim = { "#191a1c", "234" } }` | `{}` |

`bg_dim` (file tree and other side panels) is `#131314`, darker than the editor, so the panel stays
distinguishable in a terminal. In IntelliJ tool windows share the editor background; override `bg_dim` with the
`bg0` value for that.

## Supported plugins

Tuned to IntelliJ's colours (selection, file status, node-icon colours, popups, gutter markers):

| Area | Plugins |
| --- | --- |
| Pickers, explorer, dashboard, input, notifications, indent guides, lazygit | [snacks.nvim](https://github.com/folke/snacks.nvim) |
| File trees | [neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim), [fyler.nvim](https://github.com/A7Lavinraj/fyler.nvim), nvim-tree |
| Completion | [blink.cmp](https://github.com/Saghen/blink.cmp), nvim-cmp |
| Syntax | nvim-treesitter, nvim-treesitter-context, LSP semantic tokens, [render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim), [todo-comments.nvim](https://github.com/folke/todo-comments.nvim) |
| Diagnostics and lists | [trouble.nvim](https://github.com/folke/trouble.nvim), [outline.nvim](https://github.com/hedyhli/outline.nvim), [grug-far.nvim](https://github.com/MagicDuck/grug-far.nvim) |
| Git | [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim), [diffview.nvim](https://github.com/sindrets/diffview.nvim), lazygit through snacks |
| Debugging and tasks | nvim-dap, nvim-dap-ui, nvim-dap-virtual-text, [overseer.nvim](https://github.com/stevearc/overseer.nvim) |
| UI | [which-key.nvim](https://github.com/folke/which-key.nvim), [noice.nvim](https://github.com/folke/noice.nvim), [lazy.nvim](https://github.com/folke/lazy.nvim), mason.nvim, lualine (theme `islands-dark`) |
| Motion and editing | [flash.nvim](https://github.com/folke/flash.nvim), [multicursor.nvim](https://github.com/jake-stewart/multicursor.nvim), quick-scope, vim-illuminate |
| Icons | [mini.icons](https://github.com/nvim-mini/mini.icons) (the nine colour groups carry IntelliJ's icon palette) |
| Plain floats | harpoon, goto-preview, actions-preview.nvim, pretty_hover (`NormalFloat`, `FloatBorder`, `FloatTitle`) |
| Other | crates.nvim, undotree |

Also covered, inherited from gruvbox-material with the palette swapped: telescope, fzf-lua, mini.nvim, nvim-notify,
barbar, lspsaga, neotest, hop, indent-blankline, rainbow-delimiters, nvim-navic, coc.nvim, ALE, vim-airline,
lightline and the other plugins and file types gruvbox-material supports.

Not from gruvbox-material: `LspReferenceWrite` in IntelliJ's write-access colour and the IntelliJ 16-colour terminal
palette.

## Regenerating

`g:islands_dark_better_performance = 1` works as in gruvbox-material (generates `after/syntax`).
