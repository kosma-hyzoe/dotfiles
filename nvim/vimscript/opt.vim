" Indentation and formatting
set tabstop=4
set softtabstop=4
set shiftwidth=4
set expandtab
set smartindent
set breakindent

function! s:ToggleTextwidth(width)
  if &l:textwidth == 0
    let &l:textwidth = a:width
  else
    let &l:textwidth = 0
  endif
endfunction
nnoremap <leader>tw80  :<C-u>call <SID>ToggleTextwidth(80)<CR>
nnoremap <leader>tw100 :<C-u>call <SID>ToggleTextwidth(100)<CR>
nnoremap <leader>tw120 :<C-u>call <SID>ToggleTextwidth(120)<CR>

" Interface
set colorcolumn=81,101,121
set nocursorline
set mouse=a
set smartcase
set nonumber
set ignorecase
set splitbelow
set splitright
set nowrap
set scrolloff=5
set conceallevel=0

" Spelling
set wildmode=longest,list,full
set spelllang=en_us
set spell
set spellsuggest=best,9

" Timing
set updatetime=250
set updatetime=350

" Highlight bad spell as a grey underline, disable other suggests
hi clear SpellBad
hi clear SpellLocal
hi clear SpellRare
hi clear SpellCap
hi SpellBad cterm=underline

