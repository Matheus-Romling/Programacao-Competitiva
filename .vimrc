filetype on
filetype plugin on
filetype indent on

syntax on
augroup cpp_colors
	    autocmd!
	        autocmd Syntax cpp syntax match CPFunction /\<\h\w*\ze\s*(/
augroup END

hi link CPFunction Function
hi Function guifg=#61AFEF

set undofile
if !isdirectory(expand('~/vimfiles/undo'))
    call mkdir(expand('~/vimfiles/undo'), 'p')
endif

set undodir=~/vimfiles/undo

set number
set mouse=a

set shiftwidth=4
set tabstop=4

set matchpairs+=<:>
set backspace=indent,eol,start

set smartindent
set copyindent
set preserveindent
set autoindent

set nocompatible
set nobackup
set autowrite
set nohidden

set incsearch
set ignorecase
set smartcase

set showcmd
set showmode
set showmatch
set showmode

set wildmenu
set wildmode=list:longest

set ttyfast
set lazyredraw

set termguicolors
set background=dark

autocmd FileType cpp nnoremap <buffer> <F8> :w<CR>:!g++ -std=c++17 -O2 -Wall -Wextra %:p:S -o %:p:r:S<CR>
autocmd FileType cpp nnoremap <buffer> <F9> :w<CR>:!g++ -std=c++17 -O2 -Wall -Wextra %:p:S -o %:p:r:S && %:p:r:S<CR>
autocmd FileType cpp nnoremap <buffer> <F10> :w<CR>:!g++ -std=c++17 -O2 -Wall -Wextra %:p:S -o %:p:r:S && %:p:r:S < input.txt<CR>

set termguicolors
set background=dark
colorscheme catppuccin_mocha
