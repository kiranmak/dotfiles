call plug#begin('~/.vim/vim-plug-plugins')
" Make sure you use single quotes.

Plug 'bogado/file-line'             " Can open myfile.xy:123 to jump to that line.
Plug 'henrik/CamelCaseMotion'       " Motions like ,w and ,b for camelCase and snake_case sub-words.
"Plug 'henrik/git-grep-vim'          " Adds :GitGrep.
Plug 'henrik/rename.vim'            " 'Rename newname.txt' and 'Rename! newdir/newname.txt'
Plug 'henrik/vim-yaml-helper'       " YAML utilities like :YamlFullPath and :YAMLGoToKey.
Plug 'tpope/vim-surround'           " Change, add or remove surrounding characters like quotes or brackets.

" status line
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
Plug 'itchyny/lightline.vim'

call plug#end()

" fzf (fuzzy file finder)

let g:fzf_history_dir = '~/.local/share/fzf-history'

" Only files not excluded by .gitignore, for speed. This means it won't show non-version-controlled files.
" Ideally we'd use wildignore. See: https://github.com/junegunn/fzf.vim/issues/133
map <C-p> :GFiles<CR>

" NERDTree

let NERDTreeIgnore=['\.rbc$', '\~$']

" Disable menu.
let g:NERDMenuMode=0

map <leader>n :NERDTreeToggle<CR>
map <leader>N :NERDTreeFindIfFindable<CR>

" Commentary
xmap <leader>c <Plug>Commentary
nmap <leader>c <Plug>Commentary
nmap <leader>cc <Plug>CommentaryLine
nmap <leader>cu <Plug>CommentaryUndo

" Git grep
" Using 'a' because it used to be :Ack.
" We need the trailing space.
exe "nnoremap <leader>a :GitGrep "

" vimux
let g:VimuxOrientation = "h"
let g:VimuxUseNearestPane = 1

" turbux
"let g:no_turbux_mappings = 1
"map M <Plug>SendTestToTmux
"map m <Plug>SendFocusedTestToTmux

" CamelCaseMotion
" Make c,w not include the trailing underscore:
" https://github.com/bkad/CamelCaseMotion/issues/10
nmap c,w c,e
nmap ci,w ci,e

" vim-coffee-script
"let g:coffee_compile_vert = 1

" vim-markdown
let g:markdown_fenced_languages = ['coffee', 'css', 'erb=eruby', 'javascript', 'js=javascript', 'json=javascript', 'ruby', 'sass', 'xml', 'html']

" airline
" " Note: You must define the dictionary first before setting values.
" Also, it's a good idea to check whether it exists as to avoid
" accidentally overwriting its contents.
"let g:airline#extensions#disable_rtp_load = 1

"if !exists('g:airline_symbols')
"  let g:airline_symbols = {}
"endif

" powerline symbols
"let g:airline_left_sep = ''
"let g:airline_left_alt_sep = ''
"let g:airline_right_sep = ''
"let g:airline_right_alt_sep = ''
"let g:airline_symbols.branch = ''
"let g:airline_symbols.readonly = ''
"let g:airline_symbols.linenr = '☰'
"let g:airline_symbols.maxlinenr = ''
"let g:airline_symbols.dirty='⚡'

