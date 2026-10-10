#!/usr/bin/bash
# Rewrites vsc_extensions.txt from the extensions installed on this machine,
# which is what 20-vscode.sh installs on a fresh one. (settings.json is symlinked, so it needs no sync.)
# Run after adding/removing extensions in VS Code:   install/sync_vscode.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

list="$CONFIG_ROOT/vsc_extensions.txt"
command -v code >/dev/null || { echo "'code' not found" >&2; exit 1; }

tmp=$(mktemp)
code --list-extensions | LC_ALL=C sort -fu > "$tmp"
if [ ! -s "$tmp" ]; then
    echo "'code --list-extensions' returned nothing, leaving $list alone" >&2
    rm -f "$tmp"
    exit 1
fi

if cmp -s "$tmp" "$list"; then
    echo "vsc_extensions.txt already up to date"
else
    diff "$list" "$tmp" | grep '^[<>]' | sed 's/^< /- /; s/^> /+ /'
    cat "$tmp" > "$list"
    echo "vsc_extensions.txt updated"
fi
rm -f "$tmp"
