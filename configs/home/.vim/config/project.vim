" project.vim — project root detection, project picker, sessions.
"
" Each window's working directory follows the Git root of the file it shows
" (window-local :lcd), so :Files, :Rg, :Git and :terminal act on the project.
" Files outside a Git repo leave the cwd alone.
"   :ProjectRoot        cd the current tab to the Git root
"   <Space>pp / :Projects   pick a Git project under ~/Projects, open in new tab
"   <Space>ss / <Space>sl   save / load a session for the current project

let g:project_dirs = get(g:, 'project_dirs', [expand('~/Projects')])

function! ProjectRootFor(path) abort
  let l:dir = isdirectory(a:path) ? a:path : fnamemodify(a:path, ':p:h')
  if !isdirectory(l:dir) | return '' | endif
  let l:git = finddir('.git', fnameescape(l:dir) . ';')
  if empty(l:git)
    let l:git = findfile('.git', fnameescape(l:dir) . ';')   " worktrees/submodules
  endif
  return empty(l:git) ? '' : fnamemodify(l:git, ':p:h:h')
endfunction

function! s:AutoRoot() abort
  if &buftype !=# '' || empty(expand('%')) | return | endif
  let l:root = ProjectRootFor(expand('%:p'))
  if !empty(l:root) && getcwd() !=# l:root
    execute 'lcd' fnameescape(l:root)
  endif
endfunction

augroup user_project_root
  autocmd!
  autocmd BufEnter * call s:AutoRoot()
augroup END

function! s:SetTabRoot() abort
  let l:root = ProjectRootFor(empty(expand('%')) ? getcwd() : expand('%:p'))
  if empty(l:root)
    echo 'Not inside a Git repository'
    return
  endif
  execute 'tcd' fnameescape(l:root)
  echo 'Project root: ' . l:root
endfunction
command! ProjectRoot call s:SetTabRoot()

" ------------------------------------------------------------ Project picker
function! s:OpenProject(dir) abort
  tabnew
  execute 'tcd' fnameescape(a:dir)
  if exists(':NERDTree') | execute 'NERDTree' fnameescape(a:dir) | wincmd p | endif
  if exists(':Files') | Files | endif
endfunction

function! s:Projects() abort
  let l:roots = filter(copy(g:project_dirs), 'isdirectory(v:val)')
  let l:cmd = 'find ' . join(map(l:roots, 'shellescape(v:val)'))
        \ . ' -maxdepth 3 -name .git -prune -printf "%h\n" 2>/dev/null | sort'
  call fzf#run(fzf#wrap({'source': l:cmd, 'sink': function('s:OpenProject'),
        \ 'options': ['--prompt', 'Project> ']}))
endfunction
command! Projects call s:Projects()
nnoremap <silent> <leader>pp :Projects<CR>
nnoremap <silent> <leader>pr :ProjectRoot<CR>

" ------------------------------------------------------------ Sessions
" One session per project, stored in ~/.vim/sessions/<project-name>.vim
function! s:SessionFile() abort
  let l:root = ProjectRootFor(empty(expand('%')) ? getcwd() : expand('%:p'))
  let l:name = empty(l:root) ? 'default' : substitute(l:root, '[/ ]', '%', 'g')
  return expand('~/.vim/sessions/') . l:name . '.vim'
endfunction

function! s:SaveSession() abort
  let l:file = s:SessionFile()
  " NERDTree windows do not restore cleanly; close them before saving
  if exists('*g:NERDTree.IsOpen') && g:NERDTree.IsOpen() | NERDTreeClose | endif
  execute 'mksession!' fnameescape(l:file)
  echo 'Session saved: ' . fnamemodify(l:file, ':t')
endfunction

function! s:LoadSession() abort
  let l:file = s:SessionFile()
  if filereadable(l:file)
    execute 'source' fnameescape(l:file)
  else
    echo 'No session for this project'
  endif
endfunction

command! SessionSave call s:SaveSession()
command! SessionLoad call s:LoadSession()
nnoremap <silent> <leader>ss :SessionSave<CR>
nnoremap <silent> <leader>sl :SessionLoad<CR>
