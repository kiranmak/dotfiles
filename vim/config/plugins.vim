call plug#begin('~/.vim/vim-plug-plugins')
" Make sure you use single quotes.

"Plug 'AndrewRadev/splitjoin.vim'    " Language-aware toggle between single-line and multi-line versions.
Plug 'bogado/file-line'             " Can open myfile.xy:123 to jump to that line.
Plug 'henrik/CamelCaseMotion'       " Motions like ,w and ,b for camelCase and snake_case sub-words.
"Plug 'henrik/git-grep-vim'          " Adds :GitGrep.
"Plug 'henrik/vim-open-url'          " Open URLs.
"Plug 'henrik/vim-reveal-in-finder'  " Adds :Reveal to reveal the current file in macOS Finder.
Plug 'henrik/rename.vim'            " 'Rename newname.txt' and 'Rename! newdir/newname.txt'
"Plug 'henrik/vim-ruby-runner'       " Execute Ruby into an output buffer.
Plug 'henrik/vim-yaml-helper'       " YAML utilities like :YamlFullPath and :YAMLGoToKey.
Plug 'tpope/vim-surround'           " Change, add or remove surrounding characters like quotes or brackets.
"Plug 'vim-scripts/argtextobj.vim'   " Argument text objects, like daa to delete a function argument.
"Plug 'ap/vim-css-color'             " Color name highlighter.
"Plug 'neoclide/coc.nvim', {'branch': 'release'}  " Supports VSCode features, language servers etc.

" status line
"Plug 'vim-airline/vim-airline'
"Plug 'vim-airline/vim-airline-themes'
 Plug 'itchyny/lightline.vim'
 Plug 'flazz/vim-colorschemes'


" Languages/frameworks.
"Plug 'elixir-editors/vim-elixir'
"Plug 'elmcast/elm-vim'
"Plug 'kchmck/vim-coffee-script'
"Plug 'slim-template/vim-slim'

Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
Plug 'itchyny/lightline.vim'
Plug 'haystackandroid/snow'
Plug 'flazz/vim-colorschemes'
Plug 'lervag/vimtex'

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

" CamelCaseMotion
" Make c,w not include the trailing underscore:
" https://github.com/bkad/CamelCaseMotion/issues/10
nmap c,w c,e
nmap ci,w ci,e

" vim-markdown
let g:markdown_fenced_languages = ['coffee', 'css', 'erb=eruby', 'javascript', 'js=javascript', 'json=javascript', 'ruby', 'sass', 'xml', 'html']

" bufexplorer ----------------------------------------------------------------
let g:bufExplorerShowRelativePath=1

" taglist --------------------------------------------------------------------
let Tlist_Use_Right_Window = 1 " place taglist window on the right
let Tlist_Display_Prototype = 1 " show prototypes instead of tags
" mapping to open taglist
nmap <F7> :TlistToggle<CR>

if strftime('%H') >= 7 && strftime('%H') < 19
  set background=light
  let g:lightline = { 'colorscheme': 'snow_light' }
else
  set background=dark
  let g:lightline = { 'colorscheme': 'snow_dark' }
endif
" colorscheme snow
  colorscheme hemisu
"colorscheme Atelier_SulphurpoolLight

" Airline.
let g:airline_theme='base16_darktooth'
let g:airline_powerline_fonts = 1
let g:airline#extensions#tabline#enabled = 1
let g:airline#extensions#branch#enabled = 1
let g:airline#extensions#whitespace#enabled = 1
let g:airline#extensions#hunks#non_zero_only = 1

