#!/usr/bin/bash
# zsh + oh-my-zsh + the same prompt for root (sudo -i / su -).
# Root gets root-owned COPIES, not symlinks: root must never source files your user can edit.
# Re-run after changing zsh config:  ./install.sh 35
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

R=/root
RZ=$R/zsh

sudo mkdir -p "$RZ/alias"

if ! sudo test -d "$RZ/ohmyzsh"; then
    sudo env HOME="$R" ZDOTDIR="$RZ" sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

sudo install -m 644 -o root -g root "$CONFIG_ROOT/zsh_config/.zshenv"                 "$R/.zshenv"
sudo install -m 644 -o root -g root "$CONFIG_ROOT/zsh_config/zsh/.zshrc"              "$RZ/.zshrc"
sudo install -m 644 -o root -g root "$CONFIG_ROOT/zsh_config/zsh/zsh_completion"      "$RZ/zsh_completion"
sudo install -m 644 -o root -g root "$CONFIG_ROOT/zsh_config/zsh/kali-like.zsh-theme" "$RZ/ohmyzsh/custom/themes/kali-like.zsh-theme"
sudo install -m 644 -o root -g root "$CONFIG_ROOT/aliases/base"                       "$RZ/alias/base"
sudo install -m 644 -o root -g root "$CONFIG_ROOT/aliases/system"                     "$RZ/alias/system"

sudo rm -rf "$RZ/plugins"
sudo cp -r "$CONFIG_ROOT/plugins" "$RZ/plugins"
sudo chown -R root:root "$RZ/plugins"

sudo test -f "$RZ/alias/.aliases" || echo '#!/usr/bin/bash' | sudo tee "$RZ/alias/.aliases" >/dev/null

# same `imp` shim as 10-packages, otherwise apt's thefuck crashes for root on python 3.12+
PYVER=$(python3 -c 'import sys; print(f"{sys.version_info.major}.{sys.version_info.minor}")')
sudo rm -rf "$R/.local/lib/python$PYVER/site-packages/imp"
sudo mkdir -p "$R/.local/lib/python$PYVER/site-packages"
sudo cp -r "$CONFIG_ROOT/imp" "$R/.local/lib/python$PYVER/site-packages/imp"
sudo chown -R root:root "$R/.local/lib/python$PYVER/site-packages/imp"

sudo chsh -s "$(command -v zsh)" root
