" mappings.vim — leader is <Space> (set in ~/.vimrc).
" Rule: native Vim keys are not overridden. New behaviour lives under <Space>,
" or on keys Vim leaves unused ([g ]g, gy). gd and K fall back to native Vim
" when no language server answers (see languages.vim).
" Press <Space>? to list all leader mappings.

" <Space> alone does nothing (default is 'move right', same as l)
nnoremap <Space> <Nop>
xnoremap <Space> <Nop>

" ------------------------------------------------------------ Files / buffers
nnoremap <silent> <leader>w  :update<CR>
nnoremap <silent> <leader>q  :call <SID>CloseBuffer()<CR>
nnoremap <silent> <leader>h  :nohlsearch<CR>
nnoremap <silent> <leader>x  :close<CR>
nnoremap <silent> ]b :bnext<CR>
nnoremap <silent> [b :bprevious<CR>
nnoremap <leader><Tab> <C-^>

" Close buffer but keep the window layout (NERDTree, splits stay)
function! s:CloseBuffer() abort
  if &modified
    echohl WarningMsg | echo 'Unsaved changes: <Space>w to save, or :bd! to discard' | echohl None
    return
  endif
  let l:buf = bufnr('%')
  if len(getbufinfo({'buflisted': 1})) > 1
    bprevious
  else
    enew
  endif
  if buflisted(l:buf)
    execute 'bdelete' l:buf
  endif
endfunction

" ------------------------------------------------------------ Explorer
nnoremap <silent> <leader>e  :NERDTreeToggle<CR>
nnoremap <silent> <leader>E  :NERDTreeFind<CR>

" ------------------------------------------------------------ Find (FZF + ripgrep)
nnoremap <silent> <leader>ff :Files<CR>
nnoremap <silent> <leader>fg :Rg<CR>
nnoremap <silent> <leader>fw :Rg <C-R><C-W><CR>
nnoremap <silent> <leader>fb :Buffers<CR>
nnoremap <silent> <leader>fr :History<CR>
nnoremap <silent> <leader>fl :BLines<CR>
nnoremap <silent> <leader>fc :Commands<CR>
nnoremap <silent> <leader>fh :Helptags<CR>
nnoremap <silent> <leader>fm :Marks<CR>
nnoremap <silent> <leader>gf :GFiles?<CR>
nnoremap <silent> <leader>?  :Maps<CR>

" ------------------------------------------------------------ Git
nnoremap <silent> <leader>gs :Git<CR>
nnoremap <silent> <leader>gd :Gdiffsplit<CR>
nnoremap <silent> <leader>gb :Git blame<CR>
nnoremap <silent> <leader>gl :Git log --oneline --graph --decorate -30<CR>
nnoremap <silent> <leader>gc :Commits<CR>
nmap <silent> <leader>gp <Plug>(GitGutterPreviewHunk)
nmap <silent> <leader>ga <Plug>(GitGutterStageHunk)
nmap <silent> <leader>gu <Plug>(GitGutterUndoHunk)
" Hunk navigation; in diff mode ]c / [c keep their native meaning
nmap <expr> ]c &diff ? ']c' : '<Plug>(GitGutterNextHunk)'
nmap <expr> [c &diff ? '[c' : '<Plug>(GitGutterPrevHunk)'

" ------------------------------------------------------------ Splits / tabs
nnoremap <silent> <leader>sv :vsplit<CR>
nnoremap <silent> <leader>sh :split<CR>
nnoremap <silent> <leader>s= <C-w>=
nnoremap <silent> <leader>tn :tabnew<CR>
nnoremap <silent> <leader>tc :tabclose<CR>
nnoremap <silent> <leader>to :tabonly<CR>
" gt / gT / <C-w>hjkl stay native

" ------------------------------------------------------------ Terminal
nnoremap <silent> <leader>tt :botright terminal ++rows=12<CR>
nnoremap <silent> <leader>tv :vertical botright terminal<CR>
" Double <Esc> leaves terminal-job mode (single <Esc> still reaches the shell)
tnoremap <Esc><Esc> <C-\><C-n>

" ------------------------------------------------------------ System clipboard
" With +clipboard (vim-gtk3) y/p already use it via clipboard=unnamedplus.
" Without it, fall back to wl-copy / wl-paste: <Space>y (visual), <Space>Y (line), <Space>P (paste).
if !has('clipboard') && executable('wl-copy')
  xnoremap <silent> <leader>y y:call system('wl-copy', @")<CR>
  nnoremap <silent> <leader>Y :call system('wl-copy', getline('.') . "\n")<CR>
  nnoremap <silent> <leader>P :let @" = system('wl-paste --no-newline')<CR>p
endif
