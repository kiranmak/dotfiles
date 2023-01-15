call plug#begin('~/.vim/vim-plug-plugins')
" Make sure you use single quotes.

"Plug 'AndrewRadev/splitjoin.vim'    " Language-aware toggle between single-line and multi-line versions.
"Plug 'barsoom/vim-turbux'           " Lets you run the current test in a tmux split via Vimux.
"Plug 'preservim/vimux', { 'tag': '1.1.0' } " Lets you run commands in a tmux split.
Plug 'bogado/file-line'             " Can open myfile.xy:123 to jump to that line.
Plug 'henrik/CamelCaseMotion'       " Motions like ,w and ,b for camelCase and snake_case sub-words.
"Plug 'henrik/git-grep-vim'          " Adds :GitGrep.
"Plug 'henrik/vim-open-url'          " Open URLs.
"Plug 'henrik/vim-reveal-in-finder'  " Adds :Reveal to reveal the current file in macOS Finder.
Plug 'henrik/rename.vim'            " 'Rename newname.txt' and 'Rename! newdir/newname.txt'
"Plug 'henrik/vim-ruby-runner'       " Execute Ruby into an output buffer.
Plug 'henrik/vim-yaml-helper'       " YAML utilities like :YamlFullPath and :YAMLGoToKey.
"Plug 'henrik/vim-qargs'             " https://thepugautomatic.com/2012/07/project-wide-search-and-replace-in-vim-with-qdo/
"Plug 'junegunn/fzf'                 " Dependency of fzf.vim.
"Plug 'junegunn/fzf.vim'             " File navigation.
"Plug 'preservim/nerdtree'           " File tree drawer.
"Plug 'tpope/vim-commentary'         " Toggle comments.
"Plug 'tpope/vim-endwise'            " Add 'end' automatically to Ruby and Elixir blocks etc.
"Plug 'tpope/vim-fugitive'           " Vim commands like :Gwrite and :Gblame.
"Plug 'tpope/vim-projectionist'      " :A alternate file navigation.
"Plug 'tpope/vim-rake'               " vim-projectionist support in non-Rails Ruby projects.
"Plug 'tpope/vim-repeat'             " Lets you use '.' to repeat vim-surround commands.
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
"Plug 'keith/swift.vim'
"Plug 'pangloss/vim-javascript'
"Plug 'tpope/vim-rails'
"Plug 'slim-template/vim-slim'
"Plug 'vim-ruby/vim-ruby'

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

" elm-vim
"let g:elm_format_autosave = 1

" coc.nvim
"source ~/.vim/config/plugins/coc.vim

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

" If you only see boxes here it may be because your system doesn't have
" the correct fonts. Try it in vim first and if that fails see the help
" pages for vim-airline :help airline-troubleshooting
"
let g:lightline = {
      \ 'colorscheme': 'wombat',
      \ 'active': {
      \   'right': [ [ 'lineinfo' ],
      \              [ 'percent' ],
      \              [ 'fileformat', 'fileencoding', 'filetype', 'charvaluehex' ] ]
      \ },
      \ 'component': {
      \   'charvaluehex': '0x%B'
      \ },
      \ 'component_function': {
      \   'filename': 'LightlineFilename',
      \ },
      \ }

function! LightlineFilename()
  return &filetype ==# 'vimfiler' ? vimfiler#get_status_string() :
        \ &filetype ==# 'unite' ? unite#get_status_string() :
        \ &filetype ==# 'vimshell' ? vimshell#get_status_string() :
        \ expand('%:t') !=# '' ? expand('%:t') : '[No Name]'
endfunction

let g:unite_force_overwrite_statusline = 0
let g:vimfiler_force_overwrite_statusline = 0
let g:vimshell_force_overwrite_statusline = 0

