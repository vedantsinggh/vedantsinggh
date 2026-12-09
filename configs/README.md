# configs — my Linux desktop, restorable in one command

Kubuntu / KDE Plasma · Kitty · Zsh + Starship · Vim 9 (vim-plug + coc.nvim) · ranger · Zen browser.
One palette file colours all of it.

## Fresh install

```sh
git clone https://github.com/vedantsinggh/vedantsinggh ~/Projects/vedantsinggh
cd ~/Projects/vedantsinggh/configs
./install.sh --packages --kde     # packages (sudo), links, KDE settings, theme, Vim plugins
```

| Flag | Does |
|---|---|
| *(none)* | link configs, git include, secret hook, apply theme, Vim plugins + coc extensions |
| `--packages` | install `packages/apt.txt` (or `pacman.txt` / `dnf.txt`) and `packages/flatpak.txt` |
| `--kde` | copy `kde/` into `~/.config` (panels, shortcuts, KRunner, Baloo, GTK, htop, file associations) |
| `--no-theme` / `--no-vim` | skip those steps |
| `--dry-run` | print every action, change nothing |

Every file the installer would replace is first moved to `~/.dotfiles-backup/<timestamp>/`.
Node.js for coc.nvim comes from nvm (not packaged): `nvm install --lts`, then re-run `./install.sh`.

## Change colours (new wallpaper)

1. Edit **`theme/palette.conf`** — 7 core colours, 6 syntax colours, wallpaper path.
2. Run **`theme/apply`**.

That regenerates and reloads:

| App | Generated file |
|---|---|
| KDE colour scheme + accent | `~/.local/share/color-schemes/<name>.colors` |
| Wallpaper + lock screen | from `wallpaper =` |
| Kitty | `~/.config/kitty/themes/desktop.conf` (running Kitty reloads) |
| Vim | `~/.vim/colors/desktop.vim` |
| Vim statusline | `~/.vim/autoload/airline/themes/desktop.vim` |
| Starship prompt | `~/.config/starship.toml` |
| Zen browser | `<profile>/chrome/userChrome.css`, `userContent.css`, `user.js` (restart Zen) |

`theme/apply --dry-run` previews, `--only kitty,vim` limits, `--list` shows targets.
It warns when a colour is too low-contrast to read. Templates are in `theme/templates/`
(`{{violet}}`, `{{violet.rgb}}`, `{{violet/0.22}}`).

## Layout

```
configs/
├── install.sh          restore everything
├── home/               linked into $HOME (edit either side, same file)
│   ├── .zshrc .zshenv .vimrc .gitconfig
│   ├── .vim/           config/*.vim, coc-settings.json, ripgreprc, README.md
│   └── .config/        kitty/, ranger/, nvim/, environment.d/
├── kde/                copied into ~/.config (KDE rewrites these; see capture)
├── theme/              palette.conf, apply, templates/
├── wallpapers/
├── packages/           apt / pacman / dnf / flatpak lists
├── bin/capture.sh      copy current KDE settings back into kde/
└── hooks/pre-commit    secret scanner
```

**Linked vs copied.** Files in `home/` are symlinks, so changes are already in the repo.
KDE replaces its own files on save, so `kde/` holds copies: after changing System Settings,
run `bin/capture.sh` and commit.

## Secrets stay out

- Never stored: SSH/GPG keys, browser profile data (cookies, passwords, history, sessions),
  shell history, `gh` tokens, KWallet, Vim undo/viminfo. Zen's theme files are generated,
  never copied from the profile.
- `.gitignore` blocks those names; `hooks/pre-commit` scans staged content for private keys,
  API tokens (GitHub, OpenAI, Anthropic, AWS, Google, Slack, GitLab), `password=` style lines and
  personal email addresses, and stops the commit.
- Put secrets in `~/.zshrc.local` (sourced by `.zshrc`, never committed).
- Your git email lives in `~/.gitconfig` (not in the repo); `home/.gitconfig` is included from it.
- Full scan any time: `hooks/pre-commit --all`.

## Restore a previous state

- Files replaced by the installer: `~/.dotfiles-backup/<timestamp>/` (same relative paths).
- Generated theme files overwrite only files they generated before; anything else is backed up there first.
- Undo a link: `rm ~/.vimrc && cp ~/.dotfiles-backup/<timestamp>/.vimrc ~/`.
