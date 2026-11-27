function! s:BrowserExit(job, status) abort
  if a:status != 0
    echomsg 'Could not open the Markdown preview in the default browser.'
  endif
endfunction

function! s:PreviewMarkdown() abort
  if !executable('cmark-gfm') || !executable('xdg-open') || !has('job')
    echomsg 'Markdown preview requires cmark-gfm, xdg-open, and Vim with +job.'
    return
  endif

  let html = systemlist('cmark-gfm -e table -e strikethrough -e tasklist -e autolink',
        \ join(getline(1, '$'), "\n") . "\n")
  if v:shell_error != 0
    echomsg 'Could not render the Markdown preview.'
    return
  endif

  " Resolve relative images and links from the source directory.
  let directory = empty(bufname('%')) ? getcwd() : expand('%:p:h')
  let base = substitute(directory, '[%#?"&<>[:cntrl:] ]',
        \ '\=printf("%%%02X", char2nr(submatch(0)))', 'g')
  let page = ['<!doctype html>', '<meta charset="utf-8">',
        \ '<meta name="viewport" content="width=device-width, initial-scale=1">',
        \ '<title>Markdown preview</title>', '<base href="file://' . base . '/">',
        \ '<style>',
        \ ':root { color-scheme: light dark; }',
        \ 'body { max-width: 75ch; margin: 2rem auto; padding: 0 1rem; font: 1rem/1.6 system-ui; }',
        \ 'img { max-width: 100%; }',
        \ 'pre { overflow: auto; padding: 1rem; background: color-mix(in srgb, CanvasText 8%, Canvas); }',
        \ 'table { border-collapse: collapse; }',
        \ 'th, td { border: 1px solid GrayText; padding: 0.3rem 0.6rem; }',
        \ '</style>']

  if !exists('b:markdown_preview')
    let b:markdown_preview = tempname() . '.html'
  endif
  if writefile(page + html, b:markdown_preview) != 0
    echomsg 'Could not write the Markdown preview.'
    return
  endif
  let job = job_start(['xdg-open', b:markdown_preview],
        \ {'out_io': 'null', 'err_io': 'null', 'exit_cb': function('s:BrowserExit')})
  if job_status(job) ==# 'fail'
    echomsg 'Could not start xdg-open.'
  endif
endfunction

function! s:SetupMarkdownPreview() abort
  nnoremap <buffer> <Leader>m :<C-U>call <SID>PreviewMarkdown()<CR>
  let b:undo_ftplugin = get(b:, 'undo_ftplugin', '')
  let b:undo_ftplugin .= (empty(b:undo_ftplugin) ? '' : ' | ') . 'silent! nunmap <buffer> <Leader>m'
endfunction

augroup markdown_preview
  autocmd!
  autocmd FileType markdown call <SID>SetupMarkdownPreview()
augroup END
