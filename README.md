# Minimal Vim configuration

Plugin-free Vim configuration for terminal editing.

- Restore the last cursor position when reopening a file, including across sessions.
- Copy yanks (`y`, `yy`, visual `y`) to the Wayland system clipboard and paste
  from it with normal-mode `p` / `P`. Explicit named registers use local contents.
- Syntax highlighting uses the terminal's ANSI palette and default foreground
  and background. Select Adwaita in your terminal to use its colors in Vim.
- A compact status line shows mode, file, modified/read-only indicators,
  filetype, encoding, line endings, cursor position, and progress.

## Everyday shortcuts

- Drag with the left mouse button to enter Visual mode and select text. Press
  `y` to yank the selection to the Wayland clipboard when available. Hold
  Shift while dragging if you want the terminal's own selection and your
  terminal supports that override.
- Press `Space` then `f` in Normal mode to search files below Vim's working
  directory (`:pwd`). Launch Vim from the project root to search that project.
- Press `Space` then `b` to search open buffers.
- With `fzf` on your PATH, type to filter, press Enter to select, or press Esc
  to cancel. Without `fzf`, use Vim's built-in Tab completion.
- Search with `/` and press `Space` then `/` to clear the highlights.

## Requirements

Vim 8.1 or later and `wl-clipboard` (`wl-copy` and `wl-paste`). Clipboard integration
activates inside a Wayland session. Vim does not need `+clipboard` support.
Without these tools or a Wayland session, Vim's normal registers still work.
Clipboard text preserves characterwise and linewise pasting; blockwise clipboard
metadata is not preserved. Deletes stay local. Insert-mode and visual-mode paste
keep Vim's default behavior.

## Installation

```sh
./install.sh
```

The installer links `vim/vimrc` to `$HOME/.vimrc`. Installation is idempotent
and asks before replacing an existing file or directory. Cursor history lives
in `${XDG_STATE_HOME:-$HOME/.local/state}/vim`.

Old Neovim, tmux, and Alacritty configurations are no longer managed. Existing
links and configurations outside this repository are not removed by the installer.
