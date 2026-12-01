# FreeLLMAPI Tray

Tray GTK 3 per avviare e fermare il gateway FreeLLMAPI su Linux. Il gateway e la dashboard sono forniti dall’immagine Docker ufficiale. [Progetto FreeLLMAPI](https://github.com/tashfeenahmed/freellmapi)

Con un clic sull’icona si apre una finestra con lo stato del container e tre pulsanti.

- **Start** avvia il servizio systemd utente `freellmapi.service`.
- **Stop** ferma il container e conserva i dati nel volume Docker.
- **Dashboard** apre `http://127.0.0.1:3001/` in una finestra Chrome in modalità app.

## Installazione

Servono una sessione Linux X11 con tray compatibile con le icone GTK, systemd utente, Docker Compose v2 e accesso a Docker dal proprio account. Su Debian e derivate servono i pacchetti `python3-gi`, `python3-gi-cairo`, `gir1.2-gtk-3.0` e `openssl`. Per Dashboard serve il comando `google-chrome`.

```bash
git clone https://github.com/vroby65/freellmapi-tray.git
cd freellmapi-tray
./install.sh
```

Il tray parte al prossimo accesso grafico se la sessione supporta l’autostart XDG e `~/.local/bin` è nel suo `PATH`. Per provarlo subito, esegui `~/.local/bin/freellmapi-tray`. Fai clic su **Start** per avviare il gateway e, quando è operativo, apri **Dashboard**.

L’installazione crea `~/freellmapi/.env` con una chiave generata localmente. Conserva la chiave insieme ai backup del volume Docker per recuperare i dati cifrati. Se hai già configurato FreeLLMAPI, l’installer mantiene il file Compose, la chiave e l’unità systemd esistenti. Il tray si aspetta la dashboard sulla porta locale 3001 e usa `ExecStop` dell’unità per fermare il container.

## Verifica

```bash
/usr/bin/python3 -m py_compile freellmapi-tray
shellcheck install.sh
desktop-file-validate freellmapi-tray.desktop
systemd-analyze --user verify freellmapi.service
docker compose --project-directory "$HOME/freellmapi" config --quiet
```
