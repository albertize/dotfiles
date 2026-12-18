" albertize's .vimrc
" Copyright(C) 2026 Alberto Vito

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
augroup filetypedetect
  autocmd BufNewFile,BufRead *.md set filetype=markdown softtabstop=4 shiftwidth=4
  autocmd BufNewFile,BufRead .bash* set filetype=bash softtabstop=4 shiftwidth=4
augroup END

" Disable Vim's bundled matching-parenthesis plugin.
let loaded_matchparen = 1
filetype plugin on

" === Session and cursor position ===
set viminfo=%,'50,\"100,:100,n~/.viminfo
normal mz

if has('autocmd')
  " Return to the last cursor position when reopening a file.
  autocmd BufReadPost * if line("'\"") > 0 && line("'\"") <= line('$')
        \ | execute "normal! g'\""
        \ | endif
endif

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

" === Status line ===
function! s:UpdateGitBranch() abort
  let b:git_branch = ''
  if empty(bufname('%')) || &buftype !=# '' || !executable('git')
    return
  endif

  let directory = shellescape(expand('%:p:h'))
  silent let branch = system('git -C ' . directory . ' symbolic-ref --quiet --short HEAD 2>/dev/null')
  if v:shell_error == 0
    let b:git_branch = ' [' . trim(branch) . ']'
  endif
endfunction

augroup statusline_git
  autocmd!
  autocmd BufEnter,BufFilePost,FocusGained * call <SID>UpdateGitBranch()
augroup END

set laststatus=2
let &statusline = " %<%t%{get(b:,'git_branch','')}%m%=%{empty(&filetype) ? '' : &filetype . '  '}Ln %l, Col %c  %p%% "

highlight StatusLine   term=NONE cterm=NONE ctermbg=238
highlight StatusLineNC term=NONE cterm=NONE ctermbg=238
