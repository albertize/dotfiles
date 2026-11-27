if exists('b:current_syntax')
  finish
endif

" Reuse Markdown highlighting for MDX prose and fenced code.
runtime! syntax/markdown.vim
let b:current_syntax = 'mdx'
