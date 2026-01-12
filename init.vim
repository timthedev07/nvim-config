" ============================================================================
" Neovim Configuration (init.vim)
" ============================================================================

" ----------------------------------------------------------------------------
" General Settings
" ----------------------------------------------------------------------------

" Enable line numbers
set number

" Enable relative line numbers
set relativenumber

" Set tab width to 2 spaces
set tabstop=2
set shiftwidth=2
set expandtab
set smartindent

" Enable mouse support
set mouse=a

" Search settings
set ignorecase
set smartcase
set hlsearch
set incsearch

" Display settings
set cursorline
set showmatch
set wrap
set linebreak

" Enable syntax highlighting
syntax enable

" Set color scheme settings
set termguicolors
set background=dark

" Undo and backup settings
set undofile
set undodir=~/.vim/undodir
set noswapfile
set nobackup

" Split window settings
set splitbelow
set splitright

" Clipboard settings
set clipboard=unnamedplus

" Update time for better experience
set updatetime=300

" Display incomplete commands
set showcmd

" Better command-line completion
set wildmenu
set wildmode=longest:full,full

" ----------------------------------------------------------------------------
" Key Mappings
" ----------------------------------------------------------------------------

" Set leader key to space
let mapleader = " "

" Quick escape with jk in insert mode
inoremap jk <ESC>

" Window navigation
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Buffer navigation
nnoremap <leader>bn :bnext<CR>
nnoremap <leader>bp :bprevious<CR>
nnoremap <leader>bd :bdelete<CR>

" Save and quit shortcuts
nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>

" Clear search highlighting
nnoremap <leader>h :nohlsearch<CR>

" Better indenting in visual mode
vnoremap < <gv
vnoremap > >gv

" Move lines up and down
nnoremap <A-j> :m .+1<CR>==
nnoremap <A-k> :m .-2<CR>==
vnoremap <A-j> :m '>+1<CR>gv=gv
vnoremap <A-k> :m '<-2<CR>gv=gv

" ----------------------------------------------------------------------------
" File Type Settings
" ----------------------------------------------------------------------------

filetype plugin indent on

" Auto-create undodir if it doesn't exist
if !isdirectory($HOME . "/.vim/undodir")
    call mkdir($HOME . "/.vim/undodir", "p")
endif
