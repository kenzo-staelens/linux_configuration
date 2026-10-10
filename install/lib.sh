#!/usr/bin/bash
# helpers shared by install.sh and every step (sourced, not run directly)

CONFIG_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export CONFIG_ROOT

export ZDOTDIR="$HOME/zsh"
export ZALIAS="$ZDOTDIR/alias"

log() { printf '\n==> %s\n' "$*"; }

# read_list FILE: print the entries of a list file (one per line, # comments and blank lines ignored)
read_list() { grep -vE '^[[:space:]]*(#|$)' "$1"; }

# non-interactive apt (sudo resets the environment, hence env)
apt_install() { sudo env DEBIAN_FRONTEND=noninteractive apt-get install -y "$@"; }

# link SRC DEST: replace whatever is at DEST with a symlink to SRC
link() {
    mkdir -p "$(dirname "$2")"
    rm -rf "$2"
    ln -s "$1" "$2"
}

# ask_flag VAR "question": unless $VAR is already set, ask (default no; no terminal = no)
# and export VAR=1/0. install.sh asks everything up front so a full run can be left alone.
ask_flag() {
    local var=$1 reply=
    [ -n "${!var:-}" ] && return 0
    if { printf '%s [y/N] ' "$2" >/dev/tty; } 2>/dev/null; then
        read -r reply </dev/tty
    fi
    case "$reply" in
        [yY]*) export "$var=1" ;;
        *)     export "$var=0" ;;
    esac
}
