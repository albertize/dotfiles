# Minimal Vim configuration

The terminal vimrc uses four-space indentation, incremental smart-case searches, a plain
status line, Vim's mode display, and ANSI syntax colors. Use Vim's native
commands such as `:edit`, `:ls`, `:buffer`, and `:vimgrep` for navigation.
Vim remembers command and search history between sessions and restores the
buffer list when started without file arguments.
Reopening a file restores the last cursor position when it is still valid.

## Wayland clipboard

Install `wl-clipboard` to mirror yanks to the system clipboard and paste from
it with normal-mode `p` and `P`. Named registers stay local when pasting.
The integration activates when `WAYLAND_DISPLAY` is set and both clipboard
commands are available.
