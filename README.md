# Dotfiles

Personal Vim and Neovim configurations with no external plugins. Both use
four-space indentation, incremental smart-case search, and mouse support.
They recognize `.bash*` files as Bash and restore the cursor when reopening files.

Try either configuration from the repository root or link it to the default
location on Linux.

| Editor | Try it | Default location |
| --- | --- | --- |
| [Vim](vimrc) | `vim -u ./vimrc` | `~/.vimrc` |
| [Neovim](init.lua) | `nvim -u ./init.lua` | `~/.config/nvim/init.lua` |

## Vim

Vim uses terminal colors and the default status line. It saves command and
search history in `~/.viminfo` and restores the buffer list when started
without file arguments.

On Wayland, install `wl-clipboard` to mirror yanks to the system clipboard and
paste from it with normal-mode `p` and `P`. Explicitly selected registers still
work for pasting. The integration requires `WAYLAND_DISPLAY`, `wl-copy`, and
`wl-paste`.

## Neovim

Neovim 0.10+ uses true color and a transparent background. The status line
shows the editing mode, file name, and cursor position. Wider windows add
file details and the current Git branch when available.

Neovim uses the system clipboard by default through `unnamedplus`. On Wayland,
install `wl-clipboard`. Run `:echo has('clipboard')` in Neovim to check that it
finds a clipboard provider (`1` means yes).
