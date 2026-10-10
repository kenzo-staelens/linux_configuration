# linux_configuration

Personal dotfiles and install scripts for a fresh Ubuntu machine (zsh, git, ssh, vim, VS Code).

## Install

1. Install Ubuntu with `autoinstall.yaml` (set the password hash first: `mkpasswd -m sha-512`), or install manually.
2. Clone this repo and run `./install.sh`. It asks for the sudo password and the few yes/no questions (work setup, overwrite an existing ssh key) up front, then runs every step in `install/` unattended and logs out at the end so the new shell and docker group apply.

`./install.sh 30-shell 50` runs only the named steps (prefix match). Failed steps are listed at the end; the full log is `~/install.log`.

| step | does |
| --- | --- |
| `10-packages` | apt packages from `packages.txt`, `thefuck` + the `imp` shim for python 3.12+ |
| `20-vscode` | microsoft apt repo, VS Code, extensions, `settings.json` link |
| `30-shell` | oh-my-zsh (into `~/zsh/ohmyzsh`), zsh config, aliases, plugins, theme |
| `35-root-shell` | zsh, oh-my-zsh and the same prompt for root (`sudo -i`); root-owned copies, not symlinks. Re-run with `./install.sh 35` after changing zsh config |
| `40-dotfiles` | git / vim / ssh config, `.sshrc`, `~/tools`, ssh key (asks before overwriting an existing one) |
| `50-apps` | docker, postgres, discord, slack, spotx |
| `60-system` | default editor, terminal profile, lvm resize, upgrade, login shell, origin -> ssh |
| `70-work` | only if you answer yes: links `aliases/odoo`, `aliases/infra` and `work/.gitconfig_work` |

Nothing in `work/` is ever executed (`extra_config`, `unfuck_db.sh` stay manual). Alias files that aren't linked are skipped silently at shell start.

## Keeping things in sync

| when you... | run | effect |
| --- | --- | --- |
| add/remove an apt package | edit `install/packages.txt`, then `install/sync_autoinstall.sh` | `10-packages` installs from the list; the script rewrites only the `packages:` block in `autoinstall.yaml` from it |
| add/remove a VS Code extension | `install/sync_vscode.sh` | rewrites `vsc_extensions.txt` from `code --list-extensions` and prints what changed |

VS Code `settings.json` is symlinked, so it never needs syncing. Both scripts leave the file untouched when nothing changed or when their input is empty.

## Layout

| path | purpose |
| --- | --- |
| `install.sh`, `install/` | install pipeline (`lib.sh` helpers, numbered steps, `packages.txt`, sync scripts, `files/` data) |
| `.gitconfig`, `.vimrc`, `.ssh/config` | base git / vim / ssh configuration |
| `.sshrc` | rc file copied to remote hosts on login (see `.ssh/config`); remote shell, so deliberately separate from the zsh config |
| `zsh_config/` | `.zshenv` (alias/plugin load lists, `WORK` toggle), `.zshrc`, completion, theme |
| `aliases/` | `base`, `system`, `templates`, `odoo`, `infra` |
| `plugins/` | oh-my-zsh plugins (`alias-finder`, `git`, `python`, `ssh`, `thefuck`, `extract`) |
| `imp/` | `imp` shim so `thefuck` works on python 3.12+ |
| `vsc_config/` | VS Code settings, snippets, file templates (`fttemplates`) per Odoo version |
| `vsc_extensions.txt` | extensions installed by `20-vscode` (kept current by `install/sync_vscode.sh`) |
| `tools/` | `autocommit.py`, multitool scripts, multitool builder (see `tools/README.md`) |
| `work/` | work-only git config, odoo config, local DB reset script |
| `online_tools/` | tampermonkey scripts, cyberchef notes |
| `autoinstall.yaml` | Ubuntu autoinstall answer file (`packages:` kept current by `install/sync_autoinstall.sh`) |

## Notes

- System-specific aliases go in `~/zsh/alias/.aliases` (not tracked).
- for a later time:
  - <https://thevaluable.dev/zsh-install-configure-mouseless/>
  - <https://github.com/oh-my-ssh/zsh>
