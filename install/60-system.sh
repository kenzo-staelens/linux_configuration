#!/usr/bin/bash
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

sudo update-alternatives --set editor /usr/bin/vim.basic
sudo update-alternatives --set vi /usr/bin/vim.basic

dconf load /org/gnome/terminal/legacy/profiles:/:b1dcc9dd-5262-4d8d-a863-c897e6d979b9/ < "$CONFIG_ROOT/install/files/terminal_dconf.ini"

# use all free space on the default ubuntu lvm layout
if [ -e /dev/ubuntu-vg/ubuntu-lv ]; then
    sudo lvm lvextend -l +100%FREE /dev/ubuntu-vg/ubuntu-lv
    sudo resize2fs /dev/ubuntu-vg/ubuntu-lv
fi

sudo env DEBIAN_FRONTEND=noninteractive apt-get upgrade -y
sudo env DEBIAN_FRONTEND=noninteractive apt-get autoremove -y

# default login shell -> zsh (applies from the next login, i.e. after the logout at the end of install.sh)
sudo usermod --shell "$(which zsh)" "$USER"
echo "login shell for $USER: $(getent passwd "$USER" | cut -d: -f7)"
git -C "$CONFIG_ROOT" remote set-url origin git@github.com:kenzo-staelens/linux_configuration.git
