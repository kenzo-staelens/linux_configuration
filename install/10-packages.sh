#!/usr/bin/bash
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

sudo apt-get update
# should realistically be idempotent after using autoinstall.yaml
mapfile -t pkgs < <(read_list "$CONFIG_ROOT/install/packages.txt")
apt_install "${pkgs[@]}"

# thefuck needs the `imp` module, which python 3.12 removed
PYVER=$(python3 -c 'import sys; print(f"{sys.version_info.major}.{sys.version_info.minor}")')
link "$CONFIG_ROOT/imp" "$HOME/.local/lib/python$PYVER/site-packages/imp"
python3 -m pip install thefuck==2.5.6 --break-system-packages
