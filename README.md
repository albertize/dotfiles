# Minimal Vim configuration

Plugin-free Vim configuration with three features:

- Restore the last cursor position when reopening a file, including across sessions.
- Copy yanks (`y`, `yy`, visual `y`) to the Wayland system clipboard and paste
  from it with normal-mode `p` / `P`. Explicit named registers use local contents.
- A VS Code inspired statusbar with mode, file, modified/read-only indicators,
  filetype, encoding, line endings, cursor position, and progress. The bar uses
  the terminal's foreground and its background lightened by 10%, with bold text
  for the mode. This requires terminal OSC color responses and true color;
  otherwise the bar uses the terminal's default colors. Actual transparency
  is controlled by the terminal emulator.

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

The installer links `vim/vimrc` to `${XDG_CONFIG_HOME:-$HOME/.config}/vim/vimrc`
and `$HOME/.vimrc`. The latter lets Vim versions without XDG discovery load the
same configuration. Installation is idempotent and asks before replacing files
or directories. Cursor history lives in `${XDG_STATE_HOME:-$HOME/.local/state}/vim`.

Old Neovim, tmux, and Alacritty configurations are no longer managed. Existing
links and configurations outside this repository are not removed by the installer.
