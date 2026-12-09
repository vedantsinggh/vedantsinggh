" languages.vim — filetype indentation + coc.nvim (language servers).
"
" coc extensions (installed automatically on first start, update with :CocUpdate):
"   coc-pyright      Python (bundled pyright)
"   coc-tsserver     JavaScript / TypeScript (bundled typescript)
"   coc-json         JSON (+ schemas)
"   coc-sh           Bash (bundled bash-language-server)
"   coc-html         HTML
"   coc-css          CSS / SCSS / Less
"   coc-clangd       C / C++ (needs clangd: :CocCommand clangd.install)
"   coc-sumneko-lua  Lua (downloads lua-language-server on first Lua file)
" coc settings: ~/.vim/coc-settings.json  (:CocConfig)

" ------------------------------------------------------------ Indentation
augroup user_filetype_indent
  autocmd!
  autocmd FileType javascript,typescript,javascriptreact,typescriptreact,json,jsonc,html,css,scss,less,lua,yaml,vim,sh,bash,zsh
        \ setlocal shiftwidth=2 tabstop=2 softtabstop=2 expandtab
  autocmd FileType python,c,cpp,rust,java
        \ setlocal shiftwidth=4 tabstop=4 softtabstop=4 expandtab
  autocmd FileType make,go
        \ setlocal noexpandtab shiftwidth=8 tabstop=8 softtabstop=0
  autocmd FileType markdown,text,gitcommit
        \ setlocal wrap linebreak spell
augroup END

" ------------------------------------------------------------ coc.nvim
" Node comes from nvm, which only exists inside zsh. Vim started from the
" KDE menu or ranger may not have it on PATH, so locate it explicitly.
if !executable('node')
  let s:nvm_nodes = sort(glob('~/.nvm/versions/node/*/bin/node', 0, 1))
  if !empty(s:nvm_nodes)
    let g:coc_node_path = s:nvm_nodes[-1]
  endif
endif

let g:coc_config_home = expand('~/.vim')
let g:coc_global_extensions = [
      \ 'coc-pyright', 'coc-tsserver', 'coc-json', 'coc-sh',
      \ 'coc-html', 'coc-css', 'coc-clangd', 'coc-sumneko-lua' ]

" Stop here if coc is not installed yet (first start before :PlugInstall)
if !exists('g:plugs') || !has_key(g:plugs, 'coc.nvim') || !isdirectory(g:plugs['coc.nvim'].dir)
  finish
endif

" --- Completion popup
" <Tab>/<S-Tab> move through the popup when it is open, else behave natively.
" <CR> accepts the selected item, else inserts a newline.
" <C-Space> opens completion manually.
inoremap <silent><expr> <Tab>   coc#pum#visible() ? coc#pum#next(1) : "\<Tab>"
inoremap <silent><expr> <S-Tab> coc#pum#visible() ? coc#pum#prev(1) : "\<S-Tab>"
inoremap <silent><expr> <CR>    coc#pum#visible() ? coc#pum#confirm() : "\<C-g>u\<CR>"
inoremap <silent><expr> <C-@>   coc#refresh()

" --- Navigation. gd and K use the language server when one is attached,
"     otherwise behave exactly like native Vim.
function! s:SmartDefinition() abort
  if exists('*CocAction') && CocAction('hasProvider', 'definition')
        \ && CocAction('jumpDefinition')
    return
  endif
  normal! gd
endfunction

function! s:SmartHover() abort
  if exists('*CocAction') && CocAction('hasProvider', 'hover')
    call CocActionAsync('doHover')
  else
    execute 'normal! K'
  endif
endfunction

nnoremap <silent> gd :call <SID>SmartDefinition()<CR>
nnoremap <silent> K  :call <SID>SmartHover()<CR>
nmap <silent> gy <Plug>(coc-type-definition)
nmap <silent> [g <Plug>(coc-diagnostic-prev)
nmap <silent> ]g <Plug>(coc-diagnostic-next)

" --- <Space>l… : language / LSP actions
nmap <silent> <leader>ld <Plug>(coc-definition)
nmap <silent> <leader>lr <Plug>(coc-references)
nmap <silent> <leader>li <Plug>(coc-implementation)
nmap <silent> <leader>ln <Plug>(coc-rename)
nmap <silent> <leader>la <Plug>(coc-codeaction-cursor)
xmap <silent> <leader>la <Plug>(coc-codeaction-selected)
nmap <silent> <leader>lq <Plug>(coc-fix-current)
nmap <silent> <leader>lf <Plug>(coc-format)
xmap <silent> <leader>lf <Plug>(coc-format-selected)
nnoremap <silent> <leader>ll :CocList diagnostics<CR>
nnoremap <silent> <leader>ls :CocList outline<CR>
nnoremap <silent> <leader>lS :CocList -I symbols<CR>
nnoremap <silent> <leader>lo :call CocActionAsync('runCommand', 'editor.action.organizeImport')<CR>

" Scroll hover/doc floats
nnoremap <silent><nowait><expr> <C-f> coc#float#has_scroll() ? coc#float#scroll(1) : "\<C-f>"
nnoremap <silent><nowait><expr> <C-b> coc#float#has_scroll() ? coc#float#scroll(0) : "\<C-b>"

" Highlight symbol under cursor on CursorHold
augroup user_coc
  autocmd!
  autocmd CursorHold * silent! call CocActionAsync('highlight')
augroup END

command! -nargs=0 Format :call CocActionAsync('format')
command! -nargs=0 OR     :call CocActionAsync('runCommand', 'editor.action.organizeImport')
