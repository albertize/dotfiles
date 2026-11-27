if exists('b:current_syntax')
  finish
endif

" HTML supplies markup, plain scripts and CSS.
runtime! syntax/html.vim
unlet! b:current_syntax
syntax include @svelteTypeScript syntax/typescript.vim

syntax case match
syntax region svelteTypeScript
      \ start=+<script\>\_[^>]*\s\+lang\s*=\s*\%("ts"\|'ts'\|ts\%(\s\|>\)\@=\)\_[^>]*>+
      \ end=+</script\_s*>+me=s-1 keepend
      \ contains=htmlScriptTag,@svelteTypeScript

syntax match svelteComponent contained containedin=htmlTagN
      \ /\%(<\/\?\s*\)\@<=\%([A-Z][[:alnum:]_.]*\|[a-z][[:alnum:]_]*\.[[:alnum:]_.]\+\|svelte:[[:alnum:]-]\+\)/
syntax match svelteDirective contained containedin=htmlTag
      \ /\<\%(animate\|bind\|class\|in\|let\|on\|out\|style\|transition\|use\):[-[:alnum:]_]\+/

syntax region svelteExpression matchgroup=svelteDelimiter start=/{/ end=/}/
      \ contains=@typescriptExpression,svelteBlock,svelteRune
      \ containedin=htmlTag,htmlString,htmlValue
syntax cluster htmlTop add=svelteExpression
syntax match svelteBlock contained
      \ /{\@<=[#:/@]\%(if\|else\|each\|await\|then\|catch\|key\|snippet\|render\|html\|const\|debug\|attach\)\>/
syntax match svelteRune contained containedin=javaScript,svelteTypeScript
      \ /\$\%(state\|derived\|effect\|props\|bindable\|inspect\|host\)\>/

highlight default link svelteComponent Type
highlight default link svelteDirective Special
highlight default link svelteDelimiter Special
highlight default link svelteBlock PreProc
highlight default link svelteRune Special

let b:current_syntax = 'svelte'
