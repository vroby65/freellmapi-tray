#!/bin/sh
set -eu

cd -- "$(dirname -- "$0")"
config_dir=${XDG_CONFIG_HOME:-"$HOME/.config"}
stack_dir="$HOME/freellmapi"
unit="$config_dir/systemd/user/freellmapi.service"

install -d "$stack_dir"
if [ ! -e "$stack_dir/docker-compose.yml" ]; then
    install -m 644 docker-compose.yml "$stack_dir/docker-compose.yml"
fi
if [ ! -e "$stack_dir/.env" ]; then
    encryption_key=$(openssl rand -hex 32)
    (umask 077; printf 'ENCRYPTION_KEY=%s\n' "$encryption_key" > "$stack_dir/.env")
fi
if [ ! -e "$unit" ]; then
    install -Dm644 freellmapi.service "$unit"
fi

install -Dm755 freellmapi-tray "$HOME/.local/bin/freellmapi-tray"
install -Dm644 freellmapi-tray.desktop "$config_dir/autostart/freellmapi-tray.desktop"
systemctl --user daemon-reload
