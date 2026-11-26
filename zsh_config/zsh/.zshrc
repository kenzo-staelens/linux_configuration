source ~/.zshenv
setopt histignorealldups sharehistory

source ~/.zshenv
ZSH="$ZDOTDIR/ohmyzsh"

HISTSIZE=1000
SAVEHIST=1000
HISTFILE=~/.zsh_history

autoload -Uz compinit; compinit

_comp_options+=(globdots) # With hidden files
source $ZDOTDIR/zsh_completion
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

bindkey "^[[1;5C" forward-word
bindkey "^[[1;5D" backward-word

ZSH_THEME='kali-like'
source $ZSH/oh-my-zsh.sh

for z_alias in "${ZALIAS_LOAD[@]}"; do
    [[ -r "$ZALIAS/$z_alias" ]] && source "$ZALIAS/$z_alias"
done

for z_plugin in "$ZPLUGIN_LOAD[@]"; do
    source "$ZPLUGIN/$z_plugin"
done

if [[ $WORK -eq 1 ]]; then
    for z_alias_work in "$ZALIAS_LOAD_WORK[@]"; do
        [[ -r "$ZALIAS/$z_alias_work" ]] && source "$ZALIAS/$z_alias_work"
    done
fi

# load system specific alias/config (vs aliases/system for generic)
source $ZALIAS/z_private_config

export PATH="${KREW_ROOT:-$HOME/.krew}/bin:$PATH"


[[ -r "$HOME/.local/bin/env" ]] && . "$HOME/.local/bin/env"

#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"
