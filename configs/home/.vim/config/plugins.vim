" plugins.vim — vim-plug plugin list and plugin settings.
" Update:  :PlugUpdate   (plugins)   :CocUpdate  (coc extensions)
" Clean:   :PlugClean    (removes plugins no longer listed)

call plug#begin('~/.vim/plugged')

" Project navigation
Plug 'preservim/nerdtree'
Plug 'junegunn/fzf'            " uses the system fzf binary (/usr/bin/fzf)
Plug 'junegunn/fzf.vim'

" Code intelligence
Plug 'neoclide/coc.nvim', {'branch': 'release'}

" Git
Plug 'tpope/vim-fugitive'
Plug 'airblade/vim-gitgutter'

" Editing
Plug 'tpope/vim-surround'
Plug 'tpope/vim-commentary'
Plug 'tpope/vim-repeat'
Plug 'tpope/vim-eunuch'

" Appearance
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'

call plug#end()

" ---------------------------------------------------------------- NERDTree
let g:NERDTreeShowHidden = 1
let g:NERDTreeMinimalUI = 1
let g:NERDTreeWinSize = 32
let g:NERDTreeIgnore = ['^\.git$', '^node_modules$', '^__pycache__$', '\.pyc$', '^\.cache$']
let g:NERDTreeChDirMode = 0         " project.vim manages the cwd
let g:NERDTreeQuitOnOpen = 0
" File operations inside the tree: press  m  (add / move-rename / delete / copy)

augroup user_nerdtree
  autocmd!
  " Close Vim if NERDTree is the last window left
  autocmd BufEnter * if winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree() | quit | endif
augroup END

" ---------------------------------------------------------------- FZF
" ripgrep settings for Vim only (hidden files, skip .git/node_modules/venv/dist/build…)
let $RIPGREP_CONFIG_PATH = expand('~/.vim/ripgreprc')
" rg --files respects .gitignore + the excludes in ~/.vim/ripgreprc
let $FZF_DEFAULT_COMMAND = 'rg --files'
let g:fzf_layout = { 'window': { 'width': 0.9, 'height': 0.8, 'border': 'rounded' } }
let g:fzf_vim = {}
let g:fzf_vim.preview_window = ['right,50%', 'ctrl-/']
let g:fzf_history_dir = expand('~/.vim/fzf-history')
let g:fzf_colors = {
      \ 'fg':      ['fg', 'Normal'],
      \ 'bg':      ['bg', 'Normal'],
      \ 'hl':      ['fg', 'Statement'],
      \ 'fg+':     ['fg', 'CursorLine', 'Normal'],
      \ 'bg+':     ['bg', 'CursorLine'],
      \ 'hl+':     ['fg', 'Statement'],
      \ 'info':    ['fg', 'Comment'],
      \ 'border':  ['fg', 'VertSplit'],
      \ 'prompt':  ['fg', 'Function'],
      \ 'pointer': ['fg', 'Statement'],
      \ 'marker':  ['fg', 'String'],
      \ 'spinner': ['fg', 'Statement'],
      \ 'header':  ['fg', 'Comment'] }

" ---------------------------------------------------------------- GitGutter
" Default <leader>h* maps would clash with <Space>h; hunk maps are in mappings.vim.
let g:gitgutter_map_keys = 0
let g:gitgutter_sign_added = '▎'
let g:gitgutter_sign_modified = '▎'
let g:gitgutter_sign_removed = '▁'
let g:gitgutter_sign_modified_removed = '▎'

" ---------------------------------------------------------------- Airline
let g:airline_powerline_fonts = 1   " Kitty bundles Nerd/powerline symbols
let g:airline#extensions#tabline#enabled = 1
let g:airline#extensions#tabline#formatter = 'unique_tail_improved'
let g:airline#extensions#tabline#buffer_nr_show = 1
let g:airline#extensions#coc#enabled = 1
let g:airline#extensions#hunks#enabled = 1
