#!/usr/bin/bash
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

sudo install -D -o root -g root -m 644 "$CONFIG_ROOT/install/files/microsoft.gpg" /usr/share/keyrings/microsoft.gpg
sudo cp "$CONFIG_ROOT/install/files/vscode.sources" /etc/apt/sources.list.d/vscode.sources
sudo apt-get update
apt_install code

while IFS= read -r ext || [ -n "$ext" ]; do
    [ -n "$ext" ] && code --install-extension "$ext" --force
done < "$CONFIG_ROOT/vsc_extensions.txt"

link "$CONFIG_ROOT/vsc_config/vscode/settings.json" "$HOME/Code/User/settings.json"
