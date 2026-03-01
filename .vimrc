let mapleader=","

call plug#begin()

" Essential plugins
Plug 'tpope/vim-fugitive'              " Git integration
Plug 'tpope/vim-surround'              " Work with brackets, quotes, etc.
Plug 'scrooloose/nerdtree'             " File explorer
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'                " Modern fuzzy finder
Plug 'vim-airline/vim-airline'         " Status line
Plug 'vim-airline/vim-airline-themes'  " Status line themes
Plug 'airblade/vim-gitgutter'          " Git signs in gutter
Plug 'dense-analysis/ale'              " Modern async linting
Plug 'davidhalter/jedi-vim'            " Python completion
Plug 'fatih/vim-go', { 'do': ':GoUpdateBinaries' }  " Go support
Plug 'nanotech/jellybeans.vim'        " Colorscheme

call plug#end()

" Basic settings
set nocompatible
set number
set ruler
set showcmd
set incsearch
set ignorecase
set smartcase
set autoread
set backspace=2
set encoding=utf-8
set laststatus=2
set wildmenu
set wildmode=longest,list
set wildignore+=*.o,*.obj,.git,*.pyc,*.so,*.swp,*.zip

" Indentation
set autoindent
set expandtab
set shiftwidth=4
set softtabstop=4
set textwidth=79
set shiftround

" Visual settings
syntax on
set background=dark
colorscheme jellybeans
set showmatch
set visualbell
set scrolloff=3
set listchars=tab:›\ ,trail:•,extends:#,nbsp:.
set list

" File handling
set backup
set backupdir=~/.vim/backup//
set directory=~/.vim/swap//
set undodir=~/.vim/undo//
set undofile

" Create backup directories if they don't exist
if !isdirectory($HOME.'/.vim/backup')
    call mkdir($HOME.'/.vim/backup', 'p')
endif
if !isdirectory($HOME.'/.vim/swap')
    call mkdir($HOME.'/.vim/swap', 'p')
endif
if !isdirectory($HOME.'/.vim/undo')
    call mkdir($HOME.'/.vim/undo', 'p')
endif

" Key mappings
map <c-j> <c-w>j
map <c-k> <c-w>k
map <c-l> <c-w>l
map <c-h> <c-w>h
imap <C-W> <C-O><C-W>

" Plugin configurations
" FZF
nnoremap <C-p> :Files<CR>
nnoremap <leader>b :Buffers<CR>
nnoremap <leader>g :Rg<CR>

" NERDTree
map <leader>n :NERDTreeToggle<CR>
let g:NERDTreeWinSize = 30
let NERDTreeIgnore=['\.pyc$', '\.pyo$', '__pycache__$']

" Airline
let g:airline_theme='distinguished'
let g:airline#extensions#tabline#enabled = 1
let g:airline_powerline_fonts = 1

" ALE
let g:ale_linters = {
\   'python': ['flake8', 'pylint'],
\   'go': ['gofmt', 'golint'],
\}
let g:ale_fixers = {
\   'python': ['autopep8', 'black'],
\   'go': ['gofmt'],
\}
let g:ale_fix_on_save = 1

" Jedi-vim
let g:jedi#popup_on_dot = 0
let g:jedi#smart_auto_mappings = 0
autocmd FileType python setlocal completeopt-=preview

" Gitgutter
let g:gitgutter_max_signs = 500

" Go settings
let g:go_fmt_command = "goimports"
let g:go_highlight_types = 1
let g:go_highlight_fields = 1
let g:go_highlight_functions = 1
let g:go_highlight_methods = 1

" Autocmds
if has("autocmd")
    " Restore cursor position
    au BufReadPost * if line("'\"") > 0|if line("'\"") <= line("$")|exe("norm '\"")|else|exe "norm $"|endif|endif
    
    " File type specific settings
    au FileType text setlocal spell spelllang=en_us
    au FileType gitcommit setlocal spell textwidth=72
    au FileType yaml setlocal ts=2 sts=2 sw=2 expandtab
    au FileType python setlocal colorcolumn=80
    au FileType go setlocal noexpandtab tabstop=4 shiftwidth=4
endif

filetype plugin indent on