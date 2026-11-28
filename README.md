# Minimal Vim configuration

The terminal vimrc uses four-space indentation, incremental smart-case searches, Vim's
built-in ruler and mode display, and ANSI syntax colors. Use Vim's native
commands such as `:edit`, `:ls`, `:buffer`, and `:vimgrep` for navigation.
Vim remembers command and search history between sessions and restores the
buffer list when started without file arguments.
Reopening a file restores the last cursor position when it is still valid.

## Installation

Run `./install.sh` with Bash. It links `vim/vimrc` to
`${XDG_CONFIG_HOME:-$HOME/.config}/vim/vimrc` and asks before replacing an
existing destination. The installer removes legacy links to this repository.
If a separate `$HOME/.vimrc` or `$HOME/.vim/vimrc` takes precedence, the installer
reports it.

Use Vim with native XDG startup support, listed under `:help xdg-base-dir`.

## Wayland clipboard

Install `wl-clipboard` to mirror yanks to the system clipboard and paste from
it with normal-mode `p` and `P`. Named registers stay local when pasting.
The integration activates when `WAYLAND_DISPLAY` is set and both clipboard
commands are available.
