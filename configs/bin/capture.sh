#!/usr/bin/env bash
# capture.sh — copy the current KDE / GTK / htop settings back into kde/.
#
# Linked files (Vim, Kitty, Zsh, ranger, …) need no capture: they already
# live in this repo. KDE rewrites its own files, so they are copies and must
# be captured after you change settings in System Settings.
#
#   bin/capture.sh        copy, then show what changed (git diff --stat)
#
# Your home path is stored as @HOME@ so the files work for any user name.

set -euo pipefail
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

while IFS= read -r -d '' f; do
  rel="${f#"$REPO/kde/"}" src="$HOME/.config/$rel"
  if [[ -f "$src" ]]; then
    sed "s#$HOME#@HOME@#g" "$src" > "$f"
  else
    echo "not found, kept repo copy: ~/.config/$rel"
  fi
done < <(find "$REPO/kde" -type f -print0)

# Lines KDE regenerates on its own; dropping them avoids noisy diffs.
sed -i '/^ColorSchemeHash=/d' "$REPO/kde/kdeglobals"

git -C "$REPO" diff --stat -- kde/ || true
echo "Review with: git -C '$REPO' diff -- kde/"
