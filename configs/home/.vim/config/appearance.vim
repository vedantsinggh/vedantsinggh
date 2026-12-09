" appearance.vim — truecolor, colorscheme, statusline theme.
" colors/desktop.vim + airline theme "desktop" are GENERATED from
" ~/Projects/vedantsinggh/configs/theme/palette.conf (run theme/apply).

" Truecolor in Kitty (and any terminal advertising it)
if has('termguicolors') && ($COLORTERM =~# 'truecolor\|24bit' || $TERM =~# 'kitty')
  " Needed when TERM is not xterm*/kitty-recognised
  let &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
  let &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"
  set termguicolors
endif

" Kitty: undercurl support for diagnostics
if $TERM =~# 'kitty'
  let &t_Cs = "\e[4:3m"
  let &t_Ce = "\e[4:0m"
endif

" Cursor shape: beam in insert, underline in replace, block in normal
let &t_SI = "\e[6 q"
let &t_SR = "\e[4 q"
let &t_EI = "\e[2 q"

try
  colorscheme desktop
catch /E185/
  colorscheme habamax
endtry

let g:airline_theme = 'desktop'
