" albertize's .vimrc
" Copyright(C) 2026 Alberto Vito

set nocompatible

" === Syntax highlighting ===
if has('syntax')
  syntax on
  syntax sync fromstart
  set background=dark
  highlight SpellBad ctermfg=1 ctermbg=0 term=Underline
endif

" === Editing and indentation ===
set softtabstop=4
set shiftwidth=4
set expandtab
set autoindent
set backspace=2
set mouse=a

" === Search and command-line completion ===
set incsearch
set ignorecase
set smartcase
set wildmenu
set shortmess+=F

" === File types ===
augroup dotfiles_filetypes
  autocmd!
  autocmd BufNewFile,BufRead *.md setlocal filetype=markdown
  autocmd BufNewFile,BufRead .bash* setlocal filetype=bash
augroup END

" Disable Vim's bundled matching-parenthesis plugin.
let loaded_matchparen = 1
filetype plugin on

" === Session and cursor position ===
set viminfo=%,'50,\"100,:100,n~/.viminfo

function! s:RestoreCursor() abort
  if &buftype !=# '' || &filetype ==# 'gitcommit' || &filetype ==# 'gitrebase'
    return
  endif
  if line("'\"") > 0 && line("'\"") <= line('$')
    normal! g`"
  endif
endfunction

augroup restore_cursor
  autocmd!
  autocmd BufReadPost * call <SID>RestoreCursor()
augroup END

" === Wayland clipboard ===
" Mirror yanks to Wayland, including builds without +clipboard.
function! s:CopyToClipboard() abort
  if v:event.operator ==# 'y'
    " Keep the terminal in raw mode while copying.
    silent call system('wl-copy --type text/plain', getreg(v:event.regname))
    if v:shell_error
      echohl WarningMsg
      echom 'Could not copy to the Wayland clipboard'
      echohl None
    endif
  endif
endfunction

function! s:PasteFromClipboard(key) abort
  if v:register ==# '"'
    silent let text = system('wl-paste --no-newline')
    if !v:shell_error && !empty(text)
      call setreg('"', text, text =~# "\n$" ? 'V' : 'v')
    endif
  endif
  return a:key
endfunction

if !empty($WAYLAND_DISPLAY) && executable('wl-copy') && executable('wl-paste')
  augroup wayland_clipboard
    autocmd!
    autocmd TextYankPost * call <SID>CopyToClipboard()
  augroup END
  nnoremap <expr> p <SID>PasteFromClipboard('p')
  nnoremap <expr> P <SID>PasteFromClipboard('P')
endif
