" options.vim — core editor behaviour. Plugin-independent.

set nocompatible
filetype plugin indent on
syntax enable
set encoding=utf-8
set hidden                      " switch buffers without saving
set backspace=indent,eol,start
set belloff=all
set history=1000
set updatetime=300              " faster gitgutter/coc feedback
set timeoutlen=600 ttimeoutlen=20

" --- Line numbers (hybrid: absolute on cursor line, relative elsewhere)
set number relativenumber

" --- Search
set hlsearch incsearch
set ignorecase smartcase

" --- Indentation (filetype overrides in languages.vim)
set autoindent smartindent
set expandtab shiftwidth=4 tabstop=4 softtabstop=4 shiftround

" --- Splits open where you expect them
set splitright splitbelow

" --- Mouse: optional, everything works from keyboard.
" mouse=a: click, scroll, resize splits. Hold Shift in Kitty for native
" terminal selection/copy. (Previous setting was mouse=c.)
set mouse=a
if has('mouse_sgr')
  set ttymouse=sgr
endif

" --- System clipboard (only when Vim is built with +clipboard, e.g. vim-gtk3)
if has('clipboard')
  set clipboard=unnamedplus
endif

" --- Persistent undo, swap and backup kept out of project folders
set undofile
set undodir=~/.vim/undo//
set directory=~/.vim/swap//
set nobackup nowritebackup      " coc.nvim recommendation

" --- Completion / command-line
set wildmenu
set wildmode=longest:full,full
set wildoptions=pum
set wildignore+=*/node_modules/*,*/.git/*,*/dist/*,*/build/*,*/__pycache__/*,*.pyc,*.o
set completeopt=menuone,noinsert,popup
set shortmess+=c

" --- Display
set scrolloff=5 sidescrolloff=5
set laststatus=2
set noshowmode                  " airline shows the mode
set showcmd
set cursorline
set signcolumn=yes
set nowrap
set list listchars=tab:»\ ,trail:·,nbsp:␣
set fillchars=vert:│,fold:─,eob:\

" --- Sessions: what :mksession stores
set sessionoptions=buffers,curdir,folds,help,tabpages,winsize,terminal

" --- Return to last cursor position when reopening a file
augroup user_restore_cursor
  autocmd!
  autocmd BufReadPost *
        \ if line("'\"") >= 1 && line("'\"") <= line('$') && &ft !~# 'commit'
        \ | execute 'normal! g`"'
        \ | endif
augroup END
