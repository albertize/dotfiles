# Dotfiles

Minimal personal configurations for my tools.

## Vim

[`vimrc`](vimrc) configures terminal Vim with four-space indentation, incremental
smart-case search, ANSI syntax colors, and a status line that shows the Git branch
when available. Vim saves command and search history, restores the buffer list
when started without file arguments, and remembers the last cursor position.

Try it from this directory with `vim -u ./vimrc`.

On Wayland, install `wl-clipboard` to mirror yanks to the system clipboard and
paste from it with normal-mode `p` and `P`. Explicitly selected registers still
work for pasting. The integration requires `WAYLAND_DISPLAY`, `wl-copy`, and
`wl-paste`.

## Visual Studio Code

[`settings.json`](settings.json) selects the Dark+ theme, enables smooth scrolling
and cursor animations, and hides the minimap, breadcrumbs, and Activity Bar.

Run **Preferences: Open User Settings (JSON)** from the Command Palette and
merge the entries into your user settings.
