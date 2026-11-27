" Mirror yanks to Wayland, including builds without +clipboard.
function! s:CopyToClipboard() abort
  if v:event.operator ==# 'y'
    call system('wl-copy --type text/plain', getreg(v:event.regname))
    if v:shell_error
      echohl WarningMsg
      echom 'Could not copy to the Wayland clipboard'
      echohl None
    endif
  endif
endfunction

function! s:PasteFromClipboard(key) abort
  if v:register ==# '"'
    let text = system('wl-paste --no-newline')
    if !v:shell_error
      call setreg('"', text, text =~# "\n$" ? 'V' : 'v')
    endif
  endif
  return a:key
endfunction

if executable('wl-copy') && executable('wl-paste') && $WAYLAND_DISPLAY !=# ''
  augroup wayland_clipboard
    autocmd!
    autocmd TextYankPost * call <SID>CopyToClipboard()
  augroup END
  nnoremap <expr> p <SID>PasteFromClipboard('p')
  nnoremap <expr> P <SID>PasteFromClipboard('P')
endif
