#!/usr/bin/bash
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

mkdir -p "$ZDOTDIR" "$ZALIAS"

# honours $ZDOTDIR -> installs into $ZDOTDIR/ohmyzsh
if [ ! -d "$ZDOTDIR/ohmyzsh" ]; then
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

link "$CONFIG_ROOT/zsh_config/.zshenv"                "$HOME/.zshenv"
link "$CONFIG_ROOT/zsh_config/zsh/.zshrc"             "$ZDOTDIR/.zshrc"
link "$CONFIG_ROOT/zsh_config/zsh/zsh_completion"     "$ZDOTDIR/zsh_completion"
link "$CONFIG_ROOT/plugins"                           "$ZDOTDIR/plugins"
link "$CONFIG_ROOT/zsh_config/zsh/kali-like.zsh-theme" "$ZDOTDIR/ohmyzsh/custom/themes/kali-like.zsh-theme"

link "$CONFIG_ROOT/aliases/base"   "$ZALIAS/base"
link "$CONFIG_ROOT/aliases/system" "$ZALIAS/system"

# system specific/private config, not tracked
[ -f "$ZALIAS/z_private_config" ] || echo '#!/usr/bin/bash' > "$ZALIAS/z_private_config"
