# Minimal Vim configuration

Plugin-free Vim configuration for terminal editing.

- Restore the last cursor position when reopening a file, including across sessions.
- Undo edits across sessions when Vim has persistent undo support.
- Prompt to save, discard, or cancel when an operation would abandon unsaved edits.
- Copy yanks (`y`, `yy`, visual `y`) to the Wayland system clipboard and paste
  from it with normal-mode `p` / `P`. Explicit named registers use local contents.
- Syntax highlighting uses the terminal's ANSI palette and default foreground
  and background. Select Adwaita in your terminal to use its colors in Vim.
- Local syntax files add highlighting for Svelte and basic Markdown
  highlighting for MDX. Filetypes such as Astro, Vue, JSX and TSX use the
  syntax files bundled with Vim when available.
- A compact status line shows mode, file, modified/read-only indicators,
  filetype, encoding, line endings, cursor position, and progress.

## Everyday shortcuts

- Drag with the left mouse button to enter Visual mode and select text. Press
  `y` to yank the selection to the Wayland clipboard when available. Hold
  Shift while dragging if you want the terminal's own selection and your
  terminal supports that override.
- Press `Space` then `f` in Normal mode to search files below Vim's working
  directory (`:pwd`). Launch Vim from the project root to search that project.
  In Git worktrees, `fzf` lists tracked files and excludes ignored untracked files.
- Press `Space` then `b` to search open buffers.
- With `fzf` on your PATH, type to filter, press Enter to select, or press Esc
  to cancel. Without `fzf`, use Vim's built-in Tab completion.
- Press `Space` then `g` to search file contents below Vim's working directory.
  With `rg` (ripgrep) on your PATH, enter a regular expression to open matching
  lines in the quickfix window. Press Enter on a result or use `:cnext` and
  `:cprev` to navigate. Use `:cclose` to close the window.
- Search with `/` and press `Space` then `/` to clear the highlights.
- In a Markdown buffer, press `Space` then `m` to preview the current text in
  your default browser, including unsaved changes. Run it again after editing
  to regenerate the preview.

## Adding a filetype

Use `:set filetype?` to check how Vim detected a file. To try an existing
syntax, set the filetype for the current buffer, for example with
`:set filetype=html`. For permanent detection, add a `setfiletype` rule under
`vim/ftdetect/`. Define new highlighting in `vim/syntax/<filetype>.vim`.
Vim loads these files directly from the repository.

## Configuration layout

- `vim/vimrc` loads the configuration and enables filetype detection.
- `vim/config/` contains the editing, navigation, clipboard, appearance and
  Markdown preview modules.
- `vim/ftdetect/` and `vim/syntax/` contain local filetype and syntax definitions.

## Requirements

The base configuration requires Vim 8.1 or later. Installation uses Bash.
Install the packages for the features you use.

| Feature | Commands | Debian packages |
| --- | --- | --- |
| File and buffer selection | `fzf` | `fzf` |
| Git-aware file selection | `git` | `git` |
| Search file contents | `rg` | `ripgrep` |
| Markdown preview | `cmark-gfm`, `xdg-open` | `cmark-gfm`, `xdg-utils` |
| Wayland clipboard | `wl-copy`, `wl-paste` | `wl-clipboard` |

On Debian, you can install Vim and all optional tools together:

```sh
sudo apt install vim git fzf ripgrep cmark-gfm xdg-utils wl-clipboard
```

The Markdown preview also requires Vim with `+job` and a configured default
browser. Persistent undo requires Vim with `+persistent_undo`.

Clipboard integration activates inside a Wayland session and works with Vim
builds that lack `+clipboard`. Without a Wayland session or the clipboard
commands, Vim uses its normal registers. Clipboard text preserves characterwise
and linewise pasting. Blockwise clipboard metadata is lost when text goes
through the system clipboard. Deletes stay local. Insert-mode and visual-mode
paste keep Vim's default behavior.

## Installation

```sh
./install.sh
```

The installer links `vim/vimrc` to `$HOME/.vim/vimrc`. Installation is idempotent
and asks before replacing an existing file or directory. It removes the old
`$HOME/.vimrc` link if it points to this repository. If you have a separate
`$HOME/.vimrc`, Vim checks that file first. Move it aside to activate the new
configuration. Cursor history lives in `${XDG_STATE_HOME:-$HOME/.local/state}/vim`,
with undo history in its `undo/` subdirectory.

Old Neovim, tmux, and Alacritty configurations are no longer managed. Existing
links and configurations outside this repository are not removed by the installer.
