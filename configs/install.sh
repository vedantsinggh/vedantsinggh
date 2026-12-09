#!/usr/bin/env bash
# install.sh — restore this desktop setup on a fresh Linux install.
#
#   ./install.sh                 link configs, apply theme, set up Vim plugins
#   ./install.sh --packages      also install packages (asks for sudo)
#   ./install.sh --kde           also restore KDE/GTK/htop settings (copies)
#   ./install.sh --dry-run       print what would happen, change nothing
#   ./install.sh --help
#
# Anything already in $HOME that would be replaced is moved to
# ~/.dotfiles-backup/<timestamp>/ first. Nothing is deleted.

set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP="$HOME/.dotfiles-backup/$STAMP"

DO_PACKAGES=0 DO_KDE=0 DO_THEME=1 DO_VIM=1 DRY=0
for arg in "$@"; do
  case "$arg" in
    --packages) DO_PACKAGES=1 ;;
    --kde)      DO_KDE=1 ;;
    --no-theme) DO_THEME=0 ;;
    --no-vim)   DO_VIM=0 ;;
    --dry-run)  DRY=1 ;;
    -h|--help)  sed -n '2,12p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "unknown option: $arg" >&2; exit 1 ;;
  esac
done

say()  { printf '\033[1;35m==>\033[0m %s\n' "$*"; }
info() { printf '    %s\n' "$*"; }
run()  { if ((DRY)); then info "[dry-run] $*"; else "$@"; fi; }

backup_path() {                       # move an existing path into the backup dir
  local target="$1" rel="${1#"$HOME"/}"
  run mkdir -p "$BACKUP/$(dirname "$rel")"
  run mv "$target" "$BACKUP/$rel"
  info "backed up $rel"
}

# ------------------------------------------------------------------ 1. links
# Files edited by hand. Symlinked, so editing ~/.vimrc edits this repo.
# Not linked on purpose:
#   ~/.gitconfig  git writes your email/credentials into it; it gets an
#                 [include] of home/.gitconfig instead (step 2).
#   KDE files     KDE rewrites them and would replace the symlink (use --kde).
LINKS=(
  .zshrc
  .zshenv
  .vimrc
  .vim/config
  .vim/coc-settings.json
  .vim/ripgreprc
  .vim/README.md
  .config/kitty/kitty.conf
  .config/kitty/themes/tokyo-night.conf
  .config/ranger
  .config/nvim
  .config/environment.d/60-editor.conf
)

say "Linking configs from $REPO/home"
for rel in "${LINKS[@]}"; do
  src="$REPO/home/$rel" dst="$HOME/$rel"
  [[ -e "$src" ]] || { info "missing in repo, skipped: $rel"; continue; }
  if [[ -L "$dst" && "$(readlink -f "$dst")" == "$(readlink -f "$src")" ]]; then
    info "ok        $rel"; continue
  fi
  [[ -e "$dst" || -L "$dst" ]] && backup_path "$dst"
  run mkdir -p "$(dirname "$dst")"
  run ln -s "$src" "$dst"
  info "linked    $rel"
done

# ------------------------------------------------------------------ 2. git
say "Git: include shared settings from home/.gitconfig"
if git config --global --get-all include.path 2>/dev/null | grep -qxF "$REPO/home/.gitconfig"; then
  info "ok"
else
  run git config --global --add include.path "$REPO/home/.gitconfig"
  info "added include (your email stays in ~/.gitconfig, which is not in the repo)"
fi
git config --global --get user.email >/dev/null 2>&1 || \
  info "set your email: git config --global user.email you@example.com"

# ------------------------------------------------------------------ 3. secret hook
say "Installing pre-commit secret scanner"
if gitdir="$(git -C "$REPO" rev-parse --git-common-dir 2>/dev/null)"; then
  [[ "$gitdir" = /* ]] || gitdir="$REPO/$gitdir"
  run mkdir -p "$gitdir/hooks"
  run ln -sf "$REPO/hooks/pre-commit" "$gitdir/hooks/pre-commit"
  info "$gitdir/hooks/pre-commit -> configs/hooks/pre-commit"
else
  info "not a git checkout, skipped"
fi

# ------------------------------------------------------------------ 4. packages
if ((DO_PACKAGES)); then
  say "Installing packages"
  if command -v apt-get >/dev/null; then
    mapfile -t pkgs < <(grep -vE '^\s*(#|$)' "$REPO/packages/apt.txt")
    run sudo apt-get update
    run sudo apt-get install -y "${pkgs[@]}"
  elif command -v pacman >/dev/null; then
    mapfile -t pkgs < <(grep -vE '^\s*(#|$)' "$REPO/packages/pacman.txt")
    run sudo pacman -S --needed "${pkgs[@]}"
  elif command -v dnf >/dev/null; then
    mapfile -t pkgs < <(grep -vE '^\s*(#|$)' "$REPO/packages/dnf.txt")
    run sudo dnf install -y "${pkgs[@]}"
  else
    info "unknown package manager: install packages/apt.txt equivalents by hand"
  fi
  if command -v flatpak >/dev/null; then
    run flatpak remote-add --user --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
    while read -r app; do
      [[ -z "$app" || "$app" == \#* ]] && continue
      run flatpak install --user -y flathub "$app"
    done < "$REPO/packages/flatpak.txt"
  fi
  if ! command -v node >/dev/null && [[ ! -d "$HOME/.nvm" ]]; then
    info "Node.js (needed by coc.nvim) is not installed. Install nvm, then: nvm install --lts"
    info "  https://github.com/nvm-sh/nvm#installing-and-updating"
  fi
  command -v starship >/dev/null || info "starship not packaged here: https://starship.rs/#quick-install"
fi

# ------------------------------------------------------------------ 5. KDE
if ((DO_KDE)); then
  say "Restoring KDE / GTK / htop settings (copies)"
  while IFS= read -r -d '' f; do
    rel="${f#"$REPO/kde/"}" dst="$HOME/.config/$rel"
    if [[ -e "$dst" ]] && cmp -s <(sed "s#@HOME@#$HOME#g" "$f") "$dst"; then
      info "ok        $rel"; continue
    fi
    [[ -e "$dst" ]] && backup_path "$dst"
    run mkdir -p "$(dirname "$dst")"
    if ((DRY)); then info "[dry-run] write $dst"; else sed "s#@HOME@#$HOME#g" "$f" > "$dst"; fi
    info "restored  $rel"
  done < <(find "$REPO/kde" -type f -print0 | sort -z)
  info "Log out and back in so Plasma picks up panels and shortcuts."
fi

# ------------------------------------------------------------------ 6. theme
if ((DO_THEME)); then
  say "Applying colour theme from theme/palette.conf"
  if ((DRY)); then run python3 "$REPO/theme/apply" --dry-run
  else python3 "$REPO/theme/apply"; fi
fi

# ------------------------------------------------------------------ 7. Vim
if ((DO_VIM)) && command -v vim >/dev/null; then
  say "Vim plugins"
  plug="$HOME/.vim/autoload/plug.vim"
  if [[ ! -f "$plug" ]]; then
    run curl -fsSLo "$plug" --create-dirs \
      https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
  fi
  run mkdir -p "$HOME/.vim/undo" "$HOME/.vim/swap" "$HOME/.vim/sessions"
  run vim -E -s -u "$HOME/.vimrc" -i NONE +'PlugInstall --sync' +'qa!' </dev/null || true
  info "plugins in ~/.vim/plugged"

  # coc language extensions (list lives in home/.vim/config/languages.vim)
  NODE="$(command -v node || ls -1 "$HOME"/.nvm/versions/node/*/bin/node 2>/dev/null | tail -1 || true)"
  if [[ -n "$NODE" ]]; then
    exts=$(grep -oE "'coc-[a-z0-9-]+'" "$REPO/home/.vim/config/languages.vim" | tr -d "'" | tr '\n' ' ')
    ext_dir="$HOME/.config/coc/extensions"
    run mkdir -p "$ext_dir"
    [[ -f "$ext_dir/package.json" ]] || run sh -c "echo '{\"dependencies\":{}}' > '$ext_dir/package.json'"
    NPM="$(dirname "$NODE")/npm"
    # shellcheck disable=SC2086
    run sh -c "cd '$ext_dir' && PATH='$(dirname "$NODE")':\$PATH '$NPM' install $exts --global-style --ignore-scripts --no-bin-links --no-package-lock --omit=dev --no-audit --no-fund >/dev/null"
    info "coc extensions: $exts"
  else
    info "Node.js missing: coc extensions will install on first Vim start once Node exists"
  fi
fi

say "Done."
((DRY)) || [[ ! -d "$BACKUP" ]] || info "Replaced files are in $BACKUP"
info "Change colours: edit $REPO/theme/palette.conf, then run $REPO/theme/apply"
