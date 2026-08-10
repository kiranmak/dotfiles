set encoding=utf-8                    " In case $LANG doesn't have a sensible value.

syntax on                             " Syntax highlighting.

set backspace=indent,eol,start        " Allow backspacing over everything in insert mode.
set fillchars=vert:\                  " No pipes in vertical split separators.
set laststatus=2                      " Always show status bar.
set listchars=nbsp:·,tab:▸\ ,trail:·  " Configure how invisibles appear.
set list                              " Show invisibles.
set nomodeline                        " Modelines have had serious security issues. If you turn this on, make sure you know what you're doing.
set nojoinspaces                      " 1 space, not 2, when joining sentences.
set number                            " Show gutter with line numbers.
set scrolloff=1                       " Minimum number of lines to always show above/below the caret.
set showcmd                           " Show partially typed command sequences.
set visualbell                        " Don't beep.
set nofoldenable                      " Don't fold
set wildmode=longest,list             " Autocompleting files: prompt, don't autopick.
set wrap                              " Soft wrap.

" Indentation.
set tabstop=4
set expandtab                         " Replace tabs with spaces.
set shiftwidth=4                      " Spaces used for autoindent and commands like >>.
"set softtabstop=4                     " Spaces inserted by <Tab>.

" Searching.
set gdefault                          " Global search by default (/g turns it off).
set hlsearch                          " Highlight results.
set incsearch                         " Search-as-you-type.
set ignorecase smartcase              " Case-insensitive unless we include uppercase.
set shortmess-=S                      " Show result counts like '[1/4]'. Vim 8.1.1270+.

" Can autocomplete CSS classes etc with dashes.
" Also changes the "w" small word motion not to stop at dashes,
" but use https://github.com/henrik/CamelCaseMotion for that.
"set iskeyword+=-

" More persistent command history.
set history=1000

" Reload file without prompting if it has changed on disk.
" Will still prompt if there is unsaved text in the buffer.
set autoread
" MacVim checks for autoread when it gains focus; terminal Vim
" must trigger checks. Do so when switching buffers, or after
" 2 secs (the value of updatetime) of pressing nothing.
set updatetime=2000
au WinEnter,BufWinEnter,CursorHold * silent! checktime

" Automatically save changes before switching buffer with some
" commands, like :cnfile.
"set autowrite

" Autosave.
" http://vim.wikia.com/wiki/Auto_save_files_when_focus_is_lost
"au BufLeave,FocusLost * silent! wa

" Treat Nunjucks as HTML. (Templates used with e.g. the Eleventy blog engine.)
"au BufRead,BufNewFile *.njk setfiletype html

au BufNewFile,BufRead *.km set filetype=kmtext
au BufNewFile,BufRead *.notes set filetype=kmtext
au BufNewFile,BufRead *.ietf set filetype=kmtext
au BufNewFile,BufRead *.txt set filetype=kmtext

" set exrc   " Enable per-directory .vimrc files.
" set secure " Disable unsafe commands in per-directory .vimrc files.
"
vmap <D-j> gj
vmap <D-k> gk
vmap <D-4> g$
vmap <D-6> g^
vmap <D-0> g^
nmap <D-j> gj
nmap <D-k> gk
nmap <D-4> g$
nmap <D-6> g^
nmap <D-0> g^

" settings or latex

filetype on             " enable filetype detection
filetype plugin on      " load file-specific plugins
filetype indent on      " load file-specific indentation
" This is necessary for VimTeX to load properly. The "indent" is optional.
" Note that most plugin managers will do this automatically.
"filetype plugin indent on
"filetype plugin on
" This enables Vim's and neovim's syntax-related features. Without this, some
" VimTeX features will not work (see ":help vimtex-requirements" for more
" info).
syntax enable

"au CmdLineEnter * hi Normal ctermfg=lightgreen guifg=lightgreen
"au CmdLineLeave * hi Normal ctermfg=white guifg=white

autocmd GUIEnter * set vb t_vb= " for your GUI
autocmd VimEnter * set vb t_vb=


"if &term =~ "xterm\\|rxvt"
  " use an orange cursor in insert mode
"  let &t_SI = "\<Esc>]12;orange\x7"
  " use a red cursor otherwise
"  let &t_EI = "\<Esc>]12;red\x7"
"  silent !echo -ne "\033]12;red\007"
  " reset cursor when vim exits
"  autocmd VimLeave * silent !echo -ne "\033]112\007"
  " use \003]12;gray\007 for gnome-terminal and rxvt up to version 9.21
"endif

" Viewer options: One may configure the viewer either by specifying a built-in
" viewer method:
let g:tex_flavor='latex' " Default tex file format
let g:vimtex_view_method = 'skim' " Choose which program to use to view PDF file
let g:vimtex_view_skim_sync = 1 " Value 1 allows forward search after every successful compilation
let g:vimtex_view_skim_activate = 1 " Value 1 allows change focus to skim after command `:VimtexView` is given


" Or with a generic interface:
let g:vimtex_view_general_viewer = 'skim'
" let g:vimtex_view_general_options = '--unique file:@pdf\#src:@line@tex'
let g:vimtex_view_general_options = '-r @line @pdf @tex'

" VimTeX uses latexmk as the default compiler backend. If you use it, which is
" strongly recommended, you probably don't need to configure anything. If you
" want another compiler backend, you can change it as follows. The list of
" supported backends and further explanation is provided in the documentation,
" see ":help vimtex-compiler".
let g:vimtex_compiler_method = 'latexmk'
" let g:vimtex_view_general_options_latexmk = '-r'

" Most VimTeX mappings rely on localleader and this can be changed with the
" following line. The default is usually fine and is the symbol "\".
let maplocalleader = ","

hi cblue ctermbg=055 guibg=lightblue guifg=black ctermfg=black
hi cpink ctermbg=305 guibg=hotpink guifg=black ctermfg=black
hi cgreen ctermbg=084 guibg=lightgreen guifg=black ctermfg=black
hi cyellow ctermbg=11 guibg=#FFFF00 guifg=black ctermfg=black
call matchadd('cblue', '\B2_bat0\>')
call matchadd('cpink', '\B3_bat0\>')
call matchadd('cgreen', '\B1_bat0\>')
call matchadd('cgreen', '\Received OGM2 packet via NB\>')
call matchadd('cyellow','Adding route towards\>')
call matchadd('cyellow','Changing route towards\>')

" for cursor color
let &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
let &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"
set termguicolors
set mouse=
set tags+=./tags
