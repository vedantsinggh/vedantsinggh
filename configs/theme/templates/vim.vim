" Vim colorscheme template. Colours come from palette.conf.
" Designed for termguicolors (Kitty). cterm numbers are fixed 256-colour fallbacks.

set background=dark
highlight clear
if exists('syntax_on')
  syntax reset
endif
let g:colors_name = 'desktop'

function! s:hi(group, fg, bg, attr, ctermfg, ctermbg) abort
  let l:cmd = 'highlight ' . a:group
  let l:cmd .= ' guifg=' . (a:fg ==# '' ? 'NONE' : a:fg)
  let l:cmd .= ' guibg=' . (a:bg ==# '' ? 'NONE' : a:bg)
  let l:cmd .= ' gui=' . (a:attr ==# '' ? 'NONE' : a:attr)
  let l:cmd .= ' cterm=' . (a:attr ==# '' ? 'NONE' : a:attr)
  let l:cmd .= ' ctermfg=' . (a:ctermfg ==# '' ? 'NONE' : a:ctermfg)
  let l:cmd .= ' ctermbg=' . (a:ctermbg ==# '' ? 'NONE' : a:ctermbg)
  execute l:cmd
endfunction

" name         gui        cterm
let s:void     = ['{{void}}', '233']
let s:bg1      = ['{{surface}}', '234']   " window / floats
let s:bg2      = ['{{surface2}}', '235']   " cursorline (subtle)
let s:midnight = ['{{midnight}}', '17']
let s:indigo   = ['{{indigo}}', '54']
let s:electric = ['{{electric}}', '56']
let s:violet   = ['{{violet}}', '98']
let s:lavender = ['{{lavender}}', '141']
let s:light    = ['{{light}}', '189']
let s:white    = ['{{white}}', '255']
let s:muted    = ['{{muted}}', '103']
let s:dim      = ['{{dim}}', '60']
let s:green    = ['{{green}}', '79']
let s:yellow   = ['{{yellow}}', '179']
let s:blue     = ['{{blue}}', '147']
let s:cyan     = ['{{cyan}}', '81']
let s:pink     = ['{{pink}}', '211']
let s:red      = ['{{red}}', '204']

function! s:h(group, fg, bg, ...) abort
  let l:attr = a:0 ? a:1 : ''
  call s:hi(a:group,
        \ empty(a:fg) ? '' : a:fg[0], empty(a:bg) ? '' : a:bg[0], l:attr,
        \ empty(a:fg) ? '' : a:fg[1], empty(a:bg) ? '' : a:bg[1])
endfunction

" ------------------------------------------------------------------ UI
call s:h('Normal',       s:light,    s:void)
call s:h('NormalFloat',  s:light,    s:bg1)
call s:h('Cursor',       s:void,     s:lavender)
call s:h('CursorLine',   [],         s:bg2)
call s:h('CursorColumn', [],         s:bg2)
call s:h('ColorColumn',  [],         s:bg2)
call s:h('CursorLineNr', s:lavender, s:bg2, 'bold')
call s:h('LineNr',       s:dim,      [])
call s:h('SignColumn',   [],         s:void)
call s:h('FoldColumn',   s:dim,      s:void)
call s:h('Folded',       s:muted,    s:bg1, 'italic')
call s:h('VertSplit',    s:indigo,   s:void)
call s:h('WinSeparator', s:indigo,   s:void)
call s:h('EndOfBuffer',  s:void,     [])
call s:h('NonText',      s:dim,      [])
call s:h('SpecialKey',   s:dim,      [])
call s:h('Whitespace',   s:dim,      [])
call s:h('Conceal',      s:muted,    [])

call s:h('Visual',       [],         s:indigo)
call s:h('VisualNOS',    [],         s:indigo)
call s:h('Search',       s:white,    s:electric, 'bold')
call s:h('CurSearch',    s:void,     s:lavender, 'bold')
call s:h('IncSearch',    s:void,     s:lavender, 'bold')
call s:h('MatchParen',   s:white,    s:indigo,   'bold')

call s:h('StatusLine',   s:light,    s:midnight)
call s:h('StatusLineNC', s:muted,    s:bg1)
call s:h('StatusLineTerm',   s:light, s:midnight)
call s:h('StatusLineTermNC', s:muted, s:bg1)
call s:h('TabLine',      s:muted,    s:bg1)
call s:h('TabLineFill',  [],         s:void)
call s:h('TabLineSel',   s:white,    s:electric, 'bold')
call s:h('WildMenu',     s:white,    s:electric, 'bold')

call s:h('Pmenu',        s:light,    s:midnight)
call s:h('PmenuSel',     s:white,    s:electric, 'bold')
call s:h('PmenuSbar',    [],         s:bg1)
call s:h('PmenuThumb',   [],         s:violet)
call s:h('PmenuKind',    s:cyan,     s:midnight)
call s:h('PmenuExtra',   s:muted,    s:midnight)
call s:h('PmenuMatch',   s:lavender, s:midnight, 'bold')
call s:h('PmenuMatchSel', s:white,   s:electric, 'bold')
call s:h('Popup',        s:light,    s:bg1)

call s:h('Title',        s:lavender, [], 'bold')
call s:h('Directory',    s:blue,     [])
call s:h('Question',     s:green,    [])
call s:h('MoreMsg',      s:green,    [])
call s:h('ModeMsg',      s:lavender, [], 'bold')
call s:h('ErrorMsg',     s:red,      [], 'bold')
call s:h('WarningMsg',   s:yellow,   [])
call s:h('QuickFixLine', [],         s:midnight, 'bold')
call s:h('qfFileName',   s:blue,     [])
call s:h('qfLineNr',     s:muted,    [])

call s:h('DiffAdd',      [],         ['{{diffadd}}', '22'])
call s:h('DiffChange',   [],         ['{{diffchange}}', '17'])
call s:h('DiffDelete',   s:red,      ['{{diffdelete}}', '52'])
call s:h('DiffText',     [],         ['{{difftext}}', '55'], 'bold')
call s:h('diffAdded',    s:green,    [])
call s:h('diffRemoved',  s:red,      [])
call s:h('diffChanged',  s:yellow,   [])

call s:h('SpellBad',     s:red,      [], 'undercurl')
call s:h('SpellCap',     s:yellow,   [], 'undercurl')
call s:h('SpellLocal',   s:cyan,     [], 'undercurl')
call s:h('SpellRare',    s:lavender, [], 'undercurl')

" ------------------------------------------------------------------ Syntax
call s:h('Comment',      s:muted,    [], 'italic')
call s:h('Constant',     s:yellow,   [])
call s:h('String',       s:green,    [])
call s:h('Character',    s:green,    [])
call s:h('Number',       s:yellow,   [])
call s:h('Boolean',      s:yellow,   [])
call s:h('Float',        s:yellow,   [])
call s:h('Identifier',   s:light,    [])
call s:h('Function',     s:blue,     [], 'bold')
call s:h('Statement',    s:lavender, [], 'bold')
call s:h('Conditional',  s:lavender, [], 'bold')
call s:h('Repeat',       s:lavender, [], 'bold')
call s:h('Label',        s:lavender, [])
call s:h('Operator',     s:violet,   [])
call s:h('Keyword',      s:lavender, [], 'bold')
call s:h('Exception',    s:pink,     [], 'bold')
call s:h('PreProc',      s:pink,     [])
call s:h('Include',      s:pink,     [])
call s:h('Define',       s:pink,     [])
call s:h('Macro',        s:pink,     [])
call s:h('PreCondit',    s:pink,     [])
call s:h('Type',         s:cyan,     [])
call s:h('StorageClass', s:lavender, [])
call s:h('Structure',    s:cyan,     [])
call s:h('Typedef',      s:cyan,     [])
call s:h('Special',      s:pink,     [])
call s:h('SpecialChar',  s:pink,     [])
call s:h('Tag',          s:blue,     [])
call s:h('Delimiter',    s:muted,    [])
call s:h('SpecialComment', s:lavender, [], 'italic')
call s:h('Debug',        s:red,      [])
call s:h('Underlined',   s:blue,     [], 'underline')
call s:h('Ignore',       s:dim,      [])
call s:h('Error',        s:white,    ['{{errorbg}}', '89'], 'bold')
call s:h('Todo',         s:void,     s:yellow, 'bold')

" Terminal-buffer ANSI colors (match Kitty)
let g:terminal_ansi_colors = [
      \ '{{midnight}}', '{{red}}', '{{green}}', '{{yellow}}', '{{blue}}', '{{lavender}}', '{{cyan}}', '{{light}}',
      \ '{{muted}}', '{{pink}}', '{{greenb}}', '{{yellowb}}', '{{blue}}', '{{lavenderb}}', '{{cyanb}}', '{{white}}']
call s:h('Terminal',     s:light,    s:void)

" ------------------------------------------------------------------ Plugins
" GitGutter
call s:h('GitGutterAdd',          s:green,  s:void)
call s:h('GitGutterChange',       s:yellow, s:void)
call s:h('GitGutterDelete',       s:red,    s:void)
call s:h('GitGutterChangeDelete', s:pink,   s:void)

" coc.nvim
call s:h('CocErrorSign',     s:red,      s:void)
call s:h('CocWarningSign',   s:yellow,   s:void)
call s:h('CocInfoSign',      s:cyan,     s:void)
call s:h('CocHintSign',      s:muted,    s:void)
call s:h('CocErrorHighlight',   [], [], 'undercurl')
call s:h('CocWarningHighlight', [], [], 'undercurl')
call s:h('CocErrorVirtualText',   s:red,    [])
call s:h('CocWarningVirtualText', s:yellow, [])
call s:h('CocFloating',      s:light,    s:bg1)
call s:h('CocFloatBorder',   s:violet,   s:bg1)
call s:h('CocMenuSel',       s:white,    s:electric, 'bold')
call s:h('CocSearch',        s:lavender, [], 'bold')
call s:h('CocHighlightText', [],         s:midnight)
call s:h('CocInlayHint',     s:dim,      s:bg1)
call s:h('CocUnusedHighlight', s:muted,  [])

" NERDTree
call s:h('NERDTreeDir',      s:blue,     [], 'bold')
call s:h('NERDTreeDirSlash', s:violet,   [])
call s:h('NERDTreeOpenable', s:violet,   [])
call s:h('NERDTreeClosable', s:lavender, [])
call s:h('NERDTreeFile',     s:light,    [])
call s:h('NERDTreeExecFile', s:green,    [])
call s:h('NERDTreeUp',       s:muted,    [])
call s:h('NERDTreeCWD',      s:lavender, [], 'bold')
call s:h('NERDTreeHelp',     s:muted,    [])

" Fugitive
call s:h('fugitiveHeader',          s:lavender, [], 'bold')
call s:h('fugitiveStagedHeading',   s:green,    [], 'bold')
call s:h('fugitiveUnstagedHeading', s:yellow,   [], 'bold')
call s:h('fugitiveUntrackedHeading', s:pink,    [], 'bold')

delfunction s:h
delfunction s:hi
