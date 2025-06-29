#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles-backup/$(date +%Y%m%d%H%M%S)"

link_file() {
    local src="$1" dest="$HOME/.$(basename "$1" .conf)"
    if [ -e "$dest" ] && [ ! -L "$dest" ]; then
        mkdir -p "$BACKUP_DIR"
        mv "$dest" "$BACKUP_DIR/"
        echo "backed up: $dest -> $BACKUP_DIR/"
    fi
    ln -sfn "$src" "$dest"
    echo "linked: $dest -> $src"
}

echo "Installing dotfiles from $DOTFILES_DIR ..."

for f in "$DOTFILES_DIR"/*.conf; do
    [ -f "$f" ] && link_file "$f"
done

echo ""
echo "Done. Restart your shell or run: source ~/.bashrc"
# Added 2025-01-02
# Added 2025-01-05
# Added 2025-01-10
# Added 2025-01-15
# Added 2025-01-20
# Added 2025-01-22
# Added 2025-01-25
# Added 2025-01-30
# Added 2025-02-01
# Added 2025-02-04
# Added 2025-02-09
# Added 2025-02-11
# Added 2025-02-14
# Added 2025-02-16
# Added 2025-02-19
# Added 2025-02-24
# Added 2025-03-01
# Added 2025-03-06
# Added 2025-03-11
# Added 2025-03-16
# Added 2025-03-18
# Added 2025-03-21
# Added 2025-03-26
# Added 2025-03-31
# Added 2025-04-05
# Added 2025-04-10
# Added 2025-04-15
# Added 2025-04-20
# Added 2025-04-22
# Added 2025-04-25
# Added 2025-04-27
# Added 2025-04-30
# Added 2025-05-05
# Added 2025-05-10
# Added 2025-05-15
# Added 2025-05-20
# Added 2025-05-25
# Added 2025-05-27
# Added 2025-05-30
# Added 2025-06-04
# Added 2025-06-06
# Added 2025-06-09
# Added 2025-06-11
# Added 2025-06-14
# Added 2025-06-19
# Added 2025-06-21
# Added 2025-06-24
# Added 2025-06-26
# Added 2025-06-29
