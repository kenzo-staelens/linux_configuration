#!/usr/bin/bash
# Work setup: only links config into place. Nothing in work/ is executed
# (work/extra_config and work/unfuck_db.sh stay manual).
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

ask_flag SETUP_WORK "Also set up work config (odoo/infra aliases, work git config)?"
if [ "$SETUP_WORK" != 1 ]; then
    echo "skipping work setup"
    exit 0
fi

link "$CONFIG_ROOT/aliases/odoo"         "$ZALIAS/odoo"
link "$CONFIG_ROOT/aliases/infra"        "$ZALIAS/infra"
link "$CONFIG_ROOT/work/.gitconfig_work" "$HOME/.gitconfig_work"
