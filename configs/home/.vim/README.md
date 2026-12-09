# Vim setup (2026-12-10)

Plain Vim 9.1 + vim-plug. Entry point `~/.vimrc` sources `~/.vim/config/*.vim`.

| File | Purpose |
|---|---|
| `~/.vimrc` | leader = Space, loads config files in order |
| `config/options.vim` | editor options (undo, search, indent, mouse, clipboard, splits) |
| `config/plugins.vim` | plugin list + plugin settings |
| `config/appearance.vim` | truecolor, colorscheme, airline theme |
| `config/mappings.vim` | Space mappings |
| `config/languages.vim` | filetype indentation, coc.nvim (LSP) |
| `config/project.vim` | git-root cwd, project picker, sessions |
| `colors/desktop.vim` | colorscheme (generated from configs/theme/palette.conf) |
| `autoload/airline/themes/desktop.vim` | statusline theme (generated) |
| `coc-settings.json` | coc.nvim settings (`:CocConfig`) |
| `ripgreprc` | ripgrep excludes used only inside Vim |

## Keys (leader = Space; `<Space>?` lists all)

| Keys | Action |
|---|---|
| `Space e` / `Space E` | toggle NERDTree / reveal current file |
| NERDTree `m` | menu: add, move/rename, delete, copy |
| `Space ff` | find files (fzf) |
| `Space fg` / `Space fw` | ripgrep project / word under cursor |
| `Space fb` / `Space fr` | buffers / recent files |
| `Space fl` `fc` `fh` `fm` | lines in buffer, commands, help, marks |
| `Space w` / `Space q` / `Space x` | save / close buffer (keeps layout) / close window |
| `Space h` | clear search highlight |
| `]b` `[b` / `Space Tab` | next/prev buffer / alternate buffer |
| `Space gs` `gd` `gb` `gl` `gc` `gf` | git status, diff, blame, log, commits (fzf), changed files |
| `]c` `[c` / `Space gp` `ga` `gu` | next/prev hunk / preview, stage, undo hunk |
| `Space sv` `sh` `s=` | vertical split, horizontal split, equalize |
| `Space tn` `tc` `to` | new tab, close tab, only tab (`gt`/`gT` native) |
| `Space tt` / `Space tv` | terminal bottom / right; `Esc Esc` leaves terminal mode |
| `Space pp` / `Space pr` | open project from ~/Projects / cd tab to git root |
| `Space ss` / `Space sl` | save / load session for current project |
| `gd` `K` | definition / hover (LSP, falls back to native Vim) |
| `gy` `[g` `]g` | type definition, prev/next diagnostic |
| `Space ld` `lr` `li` `ln` `la` `lq` `lf` | definition, references, implementation, rename, code action, quick fix, format |
| `Space ll` `ls` `lS` `lo` | diagnostics list, outline, workspace symbols, organize imports |
| insert `Tab`/`S-Tab`/`Enter`/`C-Space` | completion next/prev/accept/trigger |
| `ys` `cs` `ds` / `gc` | surround / comment (vim-surround, vim-commentary) |

## Update

    :PlugUpgrade    " vim-plug itself
    :PlugUpdate     " plugins
    :CocUpdate      " language extensions

## Restore previous configuration

Backup: `~/.config/desktop-backups/2026-12-10-vim/` (`.vimrc`, `.vim/`, `.zshrc`)

    mv ~/.vim ~/.vim.new && mv ~/.vimrc ~/.vimrc.new
    cp -a ~/.config/desktop-backups/2026-12-10-vim/.vimrc ~/.vimrc
    cp -a ~/.config/desktop-backups/2026-12-10-vim/.vim ~/.vim
    rm -rf ~/.config/coc                     # coc extensions + data
    cp ~/.config/desktop-backups/2026-12-10-vim/.zshrc ~/.zshrc   # EDITOR back to nvim
    rm ~/.config/environment.d/60-editor.conf
