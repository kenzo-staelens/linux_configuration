#!/usr/bin/bash
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

log "docker"
apt_install docker.io docker-compose
getent group docker >/dev/null || sudo groupadd docker
sudo usermod -aG docker "$USER"      # active after the logout at the end of install.sh

log "postgres"
apt_install postgresql-client-common postgresql-16

log "discord"
curl -fL -o /tmp/discord.deb "https://discord.com/api/download?platform=linux&format=deb" \
    && apt_install /tmp/discord.deb
rm -f /tmp/discord.deb
# vencord is interactive, run by hand if wanted: sh -c "$(curl -sS https://vencord.dev/install.sh)"

log "slack"
# doesn't seem to work with .deb file yet
sudo snap install slack

log "spotx"
bash <(curl -sSL https://raw.githubusercontent.com/SpotX-Official/SpotX-Bash/main/spotx.sh) --installdeb -f -c --stable
