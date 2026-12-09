" Airline theme template. Colours come from palette.conf.
" Section format: [guifg, guibg, ctermfg, ctermbg, opts]

let g:airline#themes#desktop#palette = {}

let s:void     = ['{{void}}', 233]
let s:bg1      = ['{{surface}}', 234]
let s:midnight = ['{{midnight}}', 17]
let s:indigo   = ['{{indigo}}', 54]
let s:electric = ['{{electric}}', 56]
let s:violet   = ['{{violet}}', 98]
let s:lavender = ['{{lavender}}', 141]
let s:light    = ['{{light}}', 189]
let s:white    = ['{{white}}', 255]
let s:muted    = ['{{muted}}', 103]
let s:green    = ['{{green}}', 79]
let s:yellow   = ['{{yellow}}', 179]
let s:pink     = ['{{pink}}', 211]
let s:red      = ['{{red}}', 204]

function! s:sec(fg, bg, ...) abort
  return [a:fg[0], a:bg[0], a:fg[1], a:bg[1]] + (a:0 ? [a:1] : [])
endfunction

function! s:mode(accent) abort
  return airline#themes#generate_color_map(
        \ s:sec(s:void,  a:accent, 'bold'),
        \ s:sec(s:white, s:indigo),
        \ s:sec(s:light, s:midnight))
endfunction

let g:airline#themes#desktop#palette.normal  = s:mode(s:lavender)
let g:airline#themes#desktop#palette.insert  = s:mode(s:green)
let g:airline#themes#desktop#palette.replace = s:mode(s:pink)
let g:airline#themes#desktop#palette.visual  = s:mode(s:yellow)
let g:airline#themes#desktop#palette.commandline = s:mode(s:violet)
let g:airline#themes#desktop#palette.terminal = s:mode(s:green)

let g:airline#themes#desktop#palette.inactive = airline#themes#generate_color_map(
      \ s:sec(s:muted, s:bg1),
      \ s:sec(s:muted, s:bg1),
      \ s:sec(s:muted, s:void))

" Modified buffer: tint middle section
let s:modified = { 'airline_c': s:sec(s:lavender, s:midnight, 'bold') }
for s:m in ['normal', 'insert', 'replace', 'visual']
  let g:airline#themes#desktop#palette[s:m . '_modified'] = s:modified
endfor

" Warning / error sections (coc diagnostics, whitespace)
for s:m in ['normal', 'insert', 'replace', 'visual', 'commandline', 'terminal']
  let g:airline#themes#desktop#palette[s:m].airline_warning = s:sec(s:void, s:yellow)
  let g:airline#themes#desktop#palette[s:m].airline_error   = s:sec(s:white, s:red, 'bold')
endfor

" Tabline
let g:airline#themes#desktop#palette.tabline = {
      \ 'airline_tab':      s:sec(s:muted, s:bg1),
      \ 'airline_tabsel':   s:sec(s:white, s:electric, 'bold'),
      \ 'airline_tabtype':  s:sec(s:void,  s:lavender, 'bold'),
      \ 'airline_tabfill':  s:sec(s:light, s:void),
      \ 'airline_tabmod':   s:sec(s:void,  s:lavender, 'bold'),
      \ 'airline_tabhid':   s:sec(s:muted, s:void),
      \ }

let g:airline#themes#desktop#palette.accents = {
      \ 'red': [s:red[0], '', s:red[1], ''] }
