# guagliu.nvim

A dark Neovim colorscheme built on the Guagliú palette.

<p align="center">
  <img alt="foreground" src="https://img.shields.io/badge/foreground-%23efefed-informational" />
  <img alt="background" src="https://img.shields.io/badge/background-%230d0d0d-informational" />
  <img alt="license" src="https://img.shields.io/github/license/dariobtw/guagliu.nvim" />
</p>

## Installation

### lazy.nvim

```lua
{
  "dariobtw/guagliu.nvim",
  priority = 1000,
  lazy = false,
  config = function()
    require("guagliu").setup()
    vim.cmd.colorscheme("guagliu")
  end,
}
```

> [!TIP]
> `priority = 1000` makes the colorscheme load before other plugins so their
> highlight setups are applied on top.

### packer.nvim

```lua
use({ "dariobtw/guagliu.nvim", config = function() vim.cmd.colorscheme("guagliu") end })
```

### vim-plug

```vim
Plug 'dariobtw/guagliu.nvim'
colorscheme guagliu
```

## Configuration

`setup()` is optional. The colorscheme works out of the box:

```lua
require("guagliu").setup({
  -- Do not set a background for Normal
  transparent = false,
  -- Set terminal colors to the Guagliú ANSI palette
  terminal_colors = true,
})
```

## Features

- Tree-sitter and LSP semantic token highlighting
- Diagnostics (including signs, underlines, floats and virtual text)
- LSP inlay hints and code lens
- Terminal ANSI palette (`terminal_color_0` ... `terminal_color_15`)

## Palette

|           | ANSI | Hex       |
| --------- | ---- | --------- |
| fg        |      | `#efefed` |
| bg        |      | `#0d0d0d` |
| black     | 0    | `#232325` |
| red       | 1    | `#b03b3b` |
| green     | 2    | `#7c9e42` |
| yellow    | 3    | `#de935f` |
| blue      | 4    | `#4575a8` |
| magenta   | 5    | `#8d3ea7` |
| cyan      | 6    | `#38b4b2` |
| white     | 7    | `#a6aaaf` |
| br black  | 8    | `#424245` |
| br red    | 9    | `#c85555` |
| br green  | 10   | `#99ba60` |
| br yellow | 11   | `#f0c674` |
| br blue   | 12   | `#6d90bd` |
| br magenta| 13   | `#a25eb8` |
| br cyan   | 14   | `#75c9c8` |
| br white  | 15   | `#bbbec2` |

Additional accent colors: `#f0c674`, `#de935f`.

The standalone palette file lives at
[dariobtw/guagliu](https://github.com/dariobtw/guagliu).

## License

MIT
