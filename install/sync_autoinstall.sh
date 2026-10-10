#!/usr/bin/bash
# Rewrites the `packages:` list in autoinstall.yaml from install/packages.txt,
# the same list 10-packages.sh installs, so the two cannot drift apart.
# Run after editing packages.txt:   install/sync_autoinstall.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

yaml="$CONFIG_ROOT/autoinstall.yaml"
list="$CONFIG_ROOT/install/packages.txt"

grep -q '^  packages:' "$yaml" || { echo "no '  packages:' key in $yaml" >&2; exit 1; }
[ -n "$(read_list "$list")" ]  || { echo "$list has no packages, refusing to empty the yaml" >&2; exit 1; }

tmp=$(mktemp)
read_list "$list" | awk '
    NR == FNR { pkgs[++n] = $0; next }                       # 1st input: package list (stdin)
    /^  packages:/ { print; for (i = 1; i <= n; i++) print "    - " pkgs[i]; skip = 1; next }
    skip && /^    - / { next }                               # drop the old entries
    { skip = 0; print }
' - "$yaml" > "$tmp"

if cmp -s "$tmp" "$yaml"; then
    echo "autoinstall.yaml already up to date"
else
    diff "$yaml" "$tmp" | grep '^[<>]' | sed 's/^< /- /; s/^> /+ /'
    cat "$tmp" > "$yaml"
    echo "autoinstall.yaml updated"
fi
rm -f "$tmp"
