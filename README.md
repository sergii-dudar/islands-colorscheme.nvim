# islands-colorscheme.nvim

A dark, eye-friendly colorscheme for Neovim and Vim, inspired by
[gruvbox-material](https://github.com/sainnhe/gruvbox-material) and the **Islands Dark** theme of IntelliJ IDEA.

Colorscheme name: `islands-dark`. Dark only.

![Java code in islands-dark](photos/overview.png)

<table>
  <tr>
    <td align="center" width="33%">
      <a href="photos/semantic-highlighting.png"><img src="photos/semantic-highlighting.png"
        alt="Semantic highlighting" width="100%"></a>
      <br>Semantic highlighting
    </td>
    <td align="center" width="33%">
      <a href="photos/symbols.png"><img src="photos/symbols.png"
        alt="Fields, constants and enums" width="100%"></a>
      <br>Fields, constants and enums
    </td>
    <td align="center" width="33%">
      <a href="photos/brackets.png"><img src="photos/brackets.png"
        alt="Brackets by type" width="100%"></a>
      <br>Brackets by type
    </td>
  </tr>
  <tr>
    <td align="center" width="33%">
      <a href="photos/spring-strings.png"><img src="photos/spring-strings.png"
        alt="Spring code inside strings" width="100%"></a>
      <br>Spring code inside strings
    </td>
    <td align="center" width="33%">
      <a href="photos/javadoc.png"><img src="photos/javadoc.png"
        alt="Javadoc and comments" width="100%"></a>
      <br>Javadoc and comments
    </td>
    <td align="center" width="33%">
      <a href="photos/diagnostics.png"><img src="photos/diagnostics.png"
        alt="Diagnostics and inlay hints" width="100%"></a>
      <br>Diagnostics and inlay hints
    </td>
  </tr>
  <tr>
    <td align="center" width="33%">
      <a href="photos/file-tree.png"><img src="photos/file-tree.png"
        alt="File tree with Git colours" width="100%"></a>
      <br>File tree with Git colours
    </td>
    <td align="center" width="33%">
      <a href="photos/completion.png"><img src="photos/completion.png"
        alt="Completion menu" width="100%"></a>
      <br>Completion menu
    </td>
    <td align="center" width="33%">
      <a href="photos/picker.png"><img src="photos/picker.png"
        alt="Picker" width="100%"></a>
      <br>Picker
    </td>
  </tr>
</table>

## Why another dark color scheme

I'm a big fan of gruvbox and similar dark colour schemes, but I prefer a darker background and colours that are
softer on the eyes. This scheme keeps the warm gruvbox character and puts it on the darker, neutral background of
IntelliJ's Islands Dark.

It is made for long working days: maximum comfort for the eyes and minimum distraction from the code.

- **Very little blue.** Bright blue is the most tiring colour on a dark background, so the syntax colours are warm
  and muted.
- **Soft contrast.** Light grey text on a dark neutral background, not white on black, so nothing glares.
- **Calm interface.** The file tree, line numbers and other panels are dimmer than the code.
- **Colour carries meaning.** Each kind of symbol has one colour, and bold and italic are used sparingly.

## Features

- **Treesitter and LSP semantic tokens**, tuned together so that colours stay stable when the language server
  attaches.
- **Languages**: Java, Rust, Go, Python, Lua, C#, JavaScript/TypeScript, Haskell and Bash are tuned one by one,
  each with its language server.
- **Brackets by type**: `()`, `[]`, `{}` and `<>` each have a quiet colour of their own.
- **[Semantic highlighting](#semantic-highlighting)** as in IntelliJ (optional, Neovim): every parameter and local
  variable gets a colour of its own, picked by its name.
- **Plugins**: snacks.nvim, neo-tree, blink.cmp, gitsigns, trouble, which-key and [many more](#supported-plugins).
- **Extras**: terminal colours, themes for lualine (`islands-dark`), airline and lightline (`islands_dark`), Vim
  and 256-colour support.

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

## Options

Set the options before `:colorscheme islands-dark`, as `vim.g.islands_dark_<name>` (`g:islands_dark_<name>` in
Vim script). The main ones:

| Option | Values | Default |
| --- | --- | --- |
| `background` | `'hard'` (Islands Dark), `'medium'`, `'soft'` | `'hard'` |
| `enable_bold` | `0`, `1`: bold functions and annotations | `0` |
| `enable_italic` | `0`, `1`: italic types | `0` |
| `disable_italic_comment` | `1`: upright comments, `0`: italic comments | `1` |
| `float_style` | `'bright'`, `'dim'`, `'blend'` | `'bright'` |
| `sidebar_style` | `'dim'`, `'blend'`: file trees with the editor background, as in IntelliJ | `'dim'` |
| `transparent_background` | `0`, `1`, `2` | `0` |
| `better_performance` | `0`, `1` | `0` |
| `semantic_highlighting` | `0`, `1`: a colour for every parameter and local variable (Neovim, needs LSP) | `0` |
| `colors_override` | dictionary of palette keys | `{}` |

All options are listed in [`doc/islands-dark.txt`](doc/islands-dark.txt) (`:help islands-dark-options`).

Any colour can be overridden. The keys are in `islands_dark#get_palette()` (`autoload/islands_dark.vim`), and each
value is `{ gui, cterm }`:

```lua
vim.g.islands_dark_colors_override = {
    parameter = { "#a9a1e1", "146" },
}
```

## Semantic highlighting

With `vim.g.islands_dark_semantic_highlighting = true` every parameter and local variable gets a colour of its own,
picked by its name, as with IntelliJ's semantic highlighting. The colours are generated from the base colours in
`vim.g.islands_dark_semantic_colors` (a list of `#rrggbb` strings); the default is IntelliJ's five.

It needs Neovim and a language server that sends semantic tokens, so it does not work with every server:

- **Works** (checked): jdtls (Java), lua_ls (Lua), vtsls (TypeScript, JavaScript), gopls (Go, with
  `semanticTokens = true`), rust-analyzer (Rust) and OmniSharp (C#).
- **No effect**: pyright (Python) and bash-language-server send no semantic tokens.

Other servers that report parameters and variables should work too.

## Supported plugins

snacks.nvim, neo-tree, fyler, nvim-tree, blink.cmp, nvim-cmp, gitsigns, diffview, trouble, outline, grug-far,
nvim-dap, nvim-dap-ui, overseer, which-key, noice, lazy.nvim, mason, lualine, flash, multicursor, render-markdown,
todo-comments, treesitter-context, kulala, mini.icons, telescope, fzf-lua, mini.nvim, nvim-notify, barbar, lspsaga,
neotest, hop, indent-blankline, rainbow-delimiters, nvim-navic, coc.nvim, ALE, vim-airline, lightline and more.

## Screenshots

The screenshots come from `demo/render.sh`, with [VHS](https://github.com/charmbracelet/vhs). The tape
`demo/screenshots.tape` drives a real Neovim with jdtls and the Spring Boot language server, with the plugins and keys
of my config. The demo project uses Spring Boot 4.2.1: its libraries must be in the local Maven repository.

## Licence

Apache-2.0 (`LICENSE`).

## Thanks

- [gruvbox-material](https://github.com/sainnhe/gruvbox-material) by sainnhe (MIT): the warm colour roles, the option
  handling and the wide plugin coverage of this scheme started from it.
- [gruvbox](https://github.com/morhetz/gruvbox) by morhetz: the original palette that started it all.
- JetBrains: the Islands Dark theme of IntelliJ IDEA, the source of the backgrounds and interface colours.
