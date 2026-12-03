# islands-colorscheme.nvim

IntelliJ IDEA's **Islands Dark** theme for Neovim (and Vim), built on the design of
[gruvbox-material](https://github.com/sainnhe/gruvbox-material): the same options, the same plugin coverage,
the same lualine / airline / lightline themes, with IntelliJ's colours and IntelliJ's syntax roles.

Licence: Apache-2.0 (`LICENSE`). The parts derived from gruvbox-material stay under its MIT licence, see
`LICENSE-gruvbox-material`.

Colorscheme name: `intellij-dark`. Dark only.

## Where the colours come from

Read from the IDE's own resources (`lib/intellij.platform.resources.jar`, build IU-263):

| Source | Used for |
| --- | --- |
| `themes/islands/IslandSchemeDark.xml` (editor scheme `Islands Dark`) | editor background/foreground, caret row, line numbers, syntax, gutter change markers, file status, usages under the caret |
| `themes/islands/ManyIslandsDark.theme.json` | popups, status line, list selection, borders |
| `DefaultColorSchemesManager.xml`, scheme `Darcula` (the parent scheme) | selection, diff, terminal palette |

## Syntax roles

| Element | Colour |
| --- | --- |
| keywords, modifiers, primitive types, `this`/`null`/`true`, escapes | `#CF8E6D` |
| strings | `#6AAB73` |
| numbers | `#2AACB8` |
| function / method **declarations** | `#56A8F5` |
| calls, types, variables, parameters, operators, punctuation | `#BCBEC4` (editor foreground) |
| fields | `#C77DBB` |
| constants, enum members, static fields | `#C77DBB` italic |
| static method calls | italic |
| annotations | `#B3AE60` |
| type parameters | `#16BAAC` |
| comments | `#7A7E85` |
| doc comments | `#5F826B` italic |
| markup tags | `#D5B778` |
| TODO | `#8BB33D` italic |

Declaration vs. call and static vs. instance need treesitter and LSP semantic tokens (`@lsp.typemod.*`).
The legacy regex-syntax sections inherited from gruvbox-material (javascript, python, go, ...) had their colour
roles translated mechanically; they are a fallback, treesitter is the tuned path.

## Install (lazy.nvim, local checkout)

```lua
{
    dir = "~/serhii.home/personal/git/islands-colorscheme.nvim",
    name = "islands-colorscheme.nvim",
    lazy = false,
    priority = 1000,
    config = function()
        vim.g.intellij_dark_background = "hard"
        vim.cmd.colorscheme("intellij-dark")
    end,
}
```

## Options

Every `g:gruvbox_material_*` option exists as `g:intellij_dark_*` with the same values (see
`intellij_dark#get_configuration()` in `autoload/intellij_dark.vim`). Differences:

| Option | Values | Default |
| --- | --- | --- |
| `background` | `'hard'` = Islands Dark (`#191A1C`), `'medium'` = Dark (`#1E1F22`), `'soft'` (`#2B2D30`) | `'hard'` |
| `foreground` | accepted, ignored (one palette) | |
| `visual` | gruvbox values + `'intellij'` (selection `#214283`) | `'intellij'` |
| `menu_selection_background` | gruvbox values + `'intellij'` (`#2A4371`) | `'intellij'` |
| `disable_italic_comment` | `0` / `1` | `1` (IntelliJ comments are upright) |
| `enable_italic` | `1` also makes keywords italic, as in gruvbox-material | `0` |
| `enable_bold` | `1` makes function declarations bold | `0` |
| `float_style` | `'bright'` = IntelliJ popup background `#26282C`, `'dim'`, `'blend'` | `'bright'` |
| `colors_override` | any palette key, e.g. `{ bg_dim = { "#191a1c", "234" } }` | `{}` |

`bg_dim` (file tree and other side panels) is `#131314`, darker than the editor, so the panel stays
distinguishable in a terminal. In IntelliJ tool windows share the editor background; override `bg_dim` with the
`bg0` value for that.

Added on top of gruvbox-material: flash.nvim groups, blink.cmp menu/border groups, snacks indent guides,
`LspReferenceWrite` in IntelliJ's write-access colour, IntelliJ gutter and file-status colours for gitsigns and
neo-tree, the IntelliJ 16-colour terminal palette.

## Regenerating

`g:intellij_dark_better_performance = 1` works as in gruvbox-material (generates `after/syntax`).
