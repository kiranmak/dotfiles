call plug#begin('~/.vim/autoload/')

" Make sure you use single quotes.
Plug 'bogado/file-line'      " open myfile.xy:123 to jump to that line.
Plug 'godlygeek/tabular'
Plug 'preservim/vim-markdown'
Plug 'preservim/nerdtree'
Plug 'henrik/CamelCaseMotion'       " Motions like ,w and ,b for camelCase and snake_case sub-words.
Plug 'tpope/vim-surround'           " Change, add or remove surrounding characters like quotes or brackets.
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
"Plug 'itchyny/lightline.vim'
Plug 'haystackandroid/snow'
Plug 'flazz/vim-colorschemes'
"Plug 'lervag/vimtex'
Plug 'vim-autoformat/vim-autoformat'
"Plug 'nvim-lua/plenary.nvim'
"Plug 'nvim-telescope/telescope.nvim', { 'tag': '0.1.8' }
"Plug 'yegappan/taglist'
Plug 'preservim/tagbar'
Plug '907th/vim-auto-save'
Plug 'brookhong/cscope.vim'
Plug 'szw/vim-tags'


call plug#end()

" fzf (fuzzy file finder)
"let g:fzf_history_dir = '~/.local/share/fzf-history'

" Only files not excluded by .gitignore, for speed. This means it won't show non-version-controlled files.
" Ideally we'd use wildignore. See: https://github.com/junegunn/fzf.vim/issues/133
map <C-p> :GFiles<CR>

" NERDTree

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

let g:bufExplorerShowRelativePath=1

" taglist --------------------------------------------------------------------
let Tlist_Use_Right_Window = 1 " place taglist window on the right
let Tlist_Display_Prototype = 1 " show prototypes instead of tags
" mapping to open taglist
nmap <F7> :TlistToggle<CR>

set background=light
if exists('theme') && theme == 'light'
  set background=light
  colorscheme snow
  let g:airline_theme='base16_ia_light'
else
  set background=dark
  colorscheme heroku
  let g:airline_theme='base16_ia_dark'
endif

"if strftime('%S') >= 55 && strftime('%H') <59
"  set background=light
"else
"  set background=dark
"  colorscheme hemisu
"  let g:airline_theme='base16_ia_dark'
"endif
"colorscheme snow

let NERDTreeIgnore=['\.rbc$', '\~$']

" Disable menu.
let g:NERDMenuMode=0

map <leader>n :NERDTreeToggle<CR>
map <leader>N :NERDTreeFindIfFindable<CR>

" Git grep
" Using 'a' because it used to be :Ack.
" We need the trailing space.
exe "nnoremap <leader>a :GitGrep "

let &t_ut=''
hi Normal guifg=NONE guibg=NONE ctermfg=NONE ctermbg=NONE
let &t_ti = &t_ti . "\033]10;#f6f3e8\007\033]11;#242424\007"
let &t_te = &t_te . "\033]110\007\033]111\007"

" use an orange cursor in insert mode
let &t_SI = "\<Esc>]12;orange\x7"
" use a red cursor otherwise
let &t_EI = "\<Esc>]12;red\x7"
silent !echo -ne "\033]12;red\007"
" reset cursor when vim exits
"autocmd VimLeave * silent !echo -ne "\033]112\007"
" use \003]12;gray\007 for gnome-terminal and rxvt up to version 9.21
set tags=./tags

" .vimrc
let g:auto_save = 1  " enable AutoSave on Vim startup


