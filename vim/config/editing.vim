set mouse=a
set number
set incsearch hlsearch
set confirm

" Persist file marks and undo history in XDG state storage.
let s:state = $XDG_STATE_HOME !=# '' ? $XDG_STATE_HOME : expand('~/.local/state')
call mkdir(s:state . '/vim', 'p', 0700)
let &viminfofile = s:state . '/vim/viminfo'
set viminfo='100,<50,s10
if has('persistent_undo')
  let s:undo = s:state . '/vim/undo'
  call mkdir(s:undo, 'p', 0700)
  let &undodir = escape(s:undo, ',\') . '//'
  set undofile
endif

augroup restore_position
  autocmd!
  autocmd BufReadPost * if line("'\"") > 0 && line("'\"") <= line('$') | execute "normal! g`\"" | endif
augroup END
