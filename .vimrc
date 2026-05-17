" ============================================================
" .vimrc — Based on Neovim/LazyVim config
" ============================================================

" Leader key
let mapleader = " "

" ============================================================
" Options
" ============================================================

set nocompatible
set encoding=utf-8

" Indentation
set autoindent
set smartindent
set cindent
set smarttab
set expandtab
set shiftwidth=4
set tabstop=4
set softtabstop=4
set shiftround

" Display
set number
set relativenumber
set scrolloff=8
set cursorline
set showmode
set showcmd
set list
set listchars=tab:→\ ,trail:·,nbsp:␣

" Search
set ignorecase
set smartcase
set incsearch
set hlsearch

" Clipboard (separate from system)
set clipboard=

" No swap/backup files
set noswapfile
set nobackup

" Splits
set splitright
set splitbelow

" Persistent undo
set undofile
set undodir=~/.vim/undodir

" Mouse disabled
set mouse=

" ============================================================
" Syntax & Filetype
" ============================================================

syntax on
filetype plugin indent on

" .h files as C (not C++)
let g:c_syntax_for_h = 1

" ============================================================
" Arrow keys disabled (use hjkl)
" ============================================================

noremap <Up>    <Nop>
noremap <Down>  <Nop>
noremap <Left>  <Nop>
noremap <Right> <Nop>

" ============================================================
" Insert mode
" ============================================================

" jk to exit insert mode
imap jk <Esc>

" ============================================================
" Normal mode
" ============================================================

" Clear search highlight
nnoremap <Esc> :nohlsearch<CR>

" Save / Quit
nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>
nnoremap <leader>h :help user-manual<CR>

" Move lines up/down (macOS: Option+j = ∆, Option+k = ˚)
nnoremap ∆ :m .+1<CR>==
nnoremap ˚ :m .-2<CR>==

" Folding
set foldmethod=indent
set foldenable
nnoremap za za
nnoremap zM zM
nnoremap zR zR

" Go to definition (ctags)
nnoremap gd <C-]>

" ============================================================
" Visual mode
" ============================================================

" Move selection up/down (macOS: Option+j/k)
vnoremap ∆ :m '>+1<CR>gv=gv
vnoremap ˚ :m '<-2<CR>gv=gv

" Indent/de-indent and reselect
vnoremap > >gv
vnoremap < <gv

" ============================================================
" Window navigation
" ============================================================

nnoremap <C-h> <C-w>h
nnoremap <C-l> <C-w>l
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k

" ============================================================
" Reopen file at last cursor position
" ============================================================

autocmd BufReadPost *
  \ if line("'\"") > 0 && line("'\"") <= line("$") |
  \   exe "normal! g`\"" |
  \ endif

" ============================================================
" Commenting — gcc to toggle comment (no plugin needed)
" ============================================================

autocmd FileType c,cpp nnoremap gcc :s/^\(\s*\)/\1\/\/ /<CR>:nohlsearch<CR>
autocmd FileType lua   nnoremap gcc :s/^\(\s*\)/\1-- /<CR>:nohlsearch<CR>
autocmd FileType asm   nnoremap gcc :s/^\(\s*\)/\1@ /<CR>:nohlsearch<CR>
