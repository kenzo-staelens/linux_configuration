#!/usr/bin/bash
# Full machine setup. Run it and walk away:
#
#   ./install.sh                 run every step in install/ in order
#   ./install.sh 30-shell 50     run only the named steps (prefix match)
#
# Steps never abort the run; failures are listed at the end. Log: ~/install.log
# Work setup is a separate step (70-work) and is asked about up front; nothing in work/ is ever executed.

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$ROOT/install/lib.sh"

exec > >(tee -a "$HOME/install.log") 2>&1

# ask for the sudo password once and keep the ticket alive for the whole run
sudo -v || exit 1
( while kill -0 "$$" 2>/dev/null; do sudo -n true; sleep 50; done ) &

# questions are asked now (full run only) so the rest can run unattended;
# a step run on its own asks for itself
if [ $# -eq 0 ]; then
    ask_flag SETUP_WORK "Also set up work config (odoo/infra aliases, work git config)?"
    [ -f "$HOME/.ssh/id_ed25519" ] && ask_flag OVERWRITE_SSH_KEY "~/.ssh/id_ed25519 already exists, overwrite it?"
fi

# pick steps
steps=()
if [ $# -eq 0 ]; then
    steps=("$ROOT"/install/[0-9][0-9]-*.sh)
else
    for want in "$@"; do
        match=("$ROOT"/install/"$want"*.sh)
        [ -e "${match[0]}" ] && steps+=("${match[@]}") || echo "no step matches '$want'"
    done
fi

failed=()
for step in "${steps[@]}"; do
    log "$(basename "$step" .sh)"
    bash "$step" || failed+=("$(basename "$step" .sh)")
done

log "done"
if [ ${#failed[@]} -gt 0 ]; then
    echo "steps with errors: ${failed[*]}  (see ~/install.log)"
fi

# a full run ends by logging out so the new login shell and docker group apply
if [ $# -eq 0 ]; then
    echo "logging out in 10s to apply the shell change (ctrl-c to cancel)"
    sleep 10
    pkill -KILL -u "$USER"
fi
