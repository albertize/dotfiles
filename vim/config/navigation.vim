" Complete file names from Vim's working directory and its subdirectories.
set path=.,**
set wildmenu
set wildmode=full
set wildignore+=*/.git/*,*/.hg/*,*/.svn/*
let mapleader = ' '
nnoremap <Leader>f :find<Space>
nnoremap <Leader>b :buffer<Space>
nnoremap <Leader>/ :nohlsearch<CR>

function! s:Fzf(input, options) abort
  let output = tempname()
  try
    execute 'silent !' . a:input
          \ . 'env FZF_DEFAULT_OPTS= FZF_DEFAULT_OPTS_FILE= fzf --color=16 ' . a:options
          \ . ' > ' . shellescape(output, 1)
    if v:shell_error == 0 && filereadable(output)
      " Remove the final output newline while preserving newlines in file names.
      let lines = readfile(output, 'b')
      return join(lines[:-2], "\n")
    endif
    return ''
  finally
    call delete(output)
    redraw!
  endtry
endfunction

function! s:FindFile() abort
  if executable('git') && system('git rev-parse --is-inside-work-tree 2>/dev/null') ==# "true\n"
    let source = 'git ls-files --cached --others --exclude-standard --deduplicate -z'
  else
    let source = 'find . \( -name .git -o -name .hg -o -name .svn \) -prune -o '
          \ . '\( -type f -o -xtype f \) -print0'
  endif
  let file = s:Fzf(source . ' | ', '--read0')
  if empty(file)
    return
  endif
  let path = fnamemodify('./' . file, ':p')
  if !filereadable(path)
    echomsg 'File is no longer readable: ' . strtrans(file)
    return
  endif
  execute 'edit ' . fnameescape(path)
endfunction

function! s:FindBuffer() abort
  let candidates = []
  for buffer in getbufinfo({'buflisted': 1})
    let name = empty(buffer.name) ? '[No Name]' : strtrans(fnamemodify(buffer.name, ':.'))
    call add(candidates, printf("%d\t%s", buffer.bufnr, name))
  endfor
  if empty(candidates)
    return
  endif

  let input = tempname()
  try
    call writefile(candidates, input)
    let selected = s:Fzf('cat ' . shellescape(input, 1) . ' | ', "--delimiter='\\t' --with-nth=2..")
    if !empty(selected)
      execute 'buffer ' . str2nr(selected)
    endif
  finally
    call delete(input)
  endtry
endfunction

if executable('fzf')
  nnoremap <Leader>f :<C-U>call <SID>FindFile()<CR>
  nnoremap <Leader>b :<C-U>call <SID>FindBuffer()<CR>
endif

function! s:SearchProject() abort
  if !executable('rg')
    echomsg 'Install ripgrep (rg) to search project contents.'
    return
  endif

  let pattern = input('Search project: ')
  if empty(pattern)
    return
  endif

  let matches = systemlist('rg --no-config --vimgrep --smart-case -- '
        \ . shellescape(pattern) . ' . 2>&1')
  if v:shell_error == 1
    echomsg 'No matches for ' . string(pattern)
  elseif v:shell_error != 0
    echohl ErrorMsg
    echomsg join(matches, "\n")
    echohl None
  else
    call setqflist([], ' ', {
          \ 'title': 'rg ' . pattern,
          \ 'lines': matches,
          \ 'efm': '%f:%l:%c:%m',
          \ })
    copen
  endif
endfunction

nnoremap <Leader>g :<C-U>call <SID>SearchProject()<CR>
