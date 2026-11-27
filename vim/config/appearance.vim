" Use the terminal's default foreground and background and its ANSI palette.
if exists('+termguicolors')
  set notermguicolors
endif
highlight Normal       cterm=NONE      ctermfg=NONE ctermbg=NONE
highlight Comment      cterm=italic    ctermfg=NONE ctermbg=NONE
highlight Constant     cterm=NONE      ctermfg=2    ctermbg=NONE
highlight Identifier   cterm=NONE      ctermfg=4    ctermbg=NONE
highlight Statement    cterm=bold      ctermfg=NONE ctermbg=NONE
highlight PreProc      cterm=NONE      ctermfg=5    ctermbg=NONE
highlight Type         cterm=NONE      ctermfg=6    ctermbg=NONE
highlight Special      cterm=NONE      ctermfg=3    ctermbg=NONE
highlight LineNr       cterm=NONE      ctermfg=8    ctermbg=NONE
highlight Visual       cterm=reverse   ctermfg=NONE ctermbg=NONE
highlight Search       cterm=underline ctermfg=NONE ctermbg=NONE
highlight IncSearch    cterm=reverse   ctermfg=NONE ctermbg=NONE
highlight MatchParen   cterm=underline ctermfg=4    ctermbg=NONE
highlight Pmenu        cterm=NONE      ctermfg=NONE ctermbg=NONE
highlight PmenuSel     cterm=reverse   ctermfg=NONE ctermbg=NONE
highlight WildMenu     cterm=reverse   ctermfg=NONE ctermbg=NONE
highlight StatusLine   cterm=NONE      ctermfg=15   ctermbg=8
highlight StatusLineNC cterm=NONE      ctermfg=15   ctermbg=8
highlight User1        cterm=bold      ctermfg=15   ctermbg=8

set laststatus=2
set noshowmode
function! VimStatusMode() abort
  let modes = {'n': 'NORMAL', 'i': 'INSERT', 'v': 'VISUAL', 'V': 'VISUAL LINE', "\<C-V>": 'VISUAL BLOCK', 'R': 'REPLACE', 'c': 'COMMAND', 't': 'TERMINAL'}
  return get(modes, mode(), 'NORMAL')
endfunction
set statusline=%1*\ %{VimStatusMode()}\ %*\ %<%f\ %m%r%=%{&filetype==#''?'text':&filetype}\ \|\ %{&fileencoding==#''?&encoding:&fileencoding}\ \|\ %{&fileformat}\ \|\ Ln\ %l,\ Col\ %c\ \ %p%%
