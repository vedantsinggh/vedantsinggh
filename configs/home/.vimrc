" ~/.vimrc — entry point. Real configuration lives in ~/.vim/config/.
" Load order matters:
"   options.vim     editor behaviour (no plugins needed)
"   plugins.vim     vim-plug plugin list + plugin settings
"   appearance.vim  colorscheme, statusline, gutter
"   mappings.vim    leader (Space) mappings
"   languages.vim   per-filetype indentation + coc.nvim (LSP)
"   project.vim     git root detection, project picker, sessions
"
" Previous .vimrc backed up to ~/.config/desktop-backups/2026-12-10-vim/.vimrc

let mapleader = ' '
let maplocalleader = ' '

for s:part in ['options', 'plugins', 'appearance', 'mappings', 'languages', 'project']
  let s:file = expand('~/.vim/config/' . s:part . '.vim')
  if filereadable(s:file)
    execute 'source' fnameescape(s:file)
  endif
endfor
