#!/usr/bin/bash
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

mkdir -p -m 700 "$HOME/.ssh"

link "$CONFIG_ROOT/.gitconfig"  "$HOME/.gitconfig"
link "$CONFIG_ROOT/.vimrc"      "$HOME/.vimrc"
link "$CONFIG_ROOT/.ssh/config" "$HOME/.ssh/config"
link "$CONFIG_ROOT/.sshrc"      "$HOME/.sshrc"
link "$CONFIG_ROOT/tools"       "$HOME/tools"

key="$HOME/.ssh/id_ed25519"
if [ -f "$key" ]; then
    ask_flag OVERWRITE_SSH_KEY "$key already exists, overwrite it?"
else
    OVERWRITE_SSH_KEY=1
fi
if [ "$OVERWRITE_SSH_KEY" = 1 ]; then
    yes | ssh-keygen -t ed25519 -N '' -f "$key"
else
    echo "keeping existing ssh key"
fi
