# Manutenzione di FreeLLMAPI Tray

Il progetto integra l’immagine Docker ufficiale di FreeLLMAPI con il tray GTK 3 di un desktop Linux X11.

- `freellmapi-tray` implementa l’icona, la finestra, il polling di Docker Compose e le azioni Start, Stop e Dashboard. Avvio, arresto e polling usano subprocessi asincroni.
- `docker-compose.yml` espone il gateway in loopback sulla porta 3001, usa `/api/ping` per l’health check e conserva i dati in un volume Docker.
- `freellmapi.service` controlla il container come servizio systemd utente. `ExecStop` ferma il container e conserva il volume.
- `install.sh` installa il tray e il launcher XDG da `freellmapi-tray.desktop`. Conserva i file Compose, `.env` e l’unità già installati. La chiave cifrante è generata al primo setup e resta nel file `.env` locale.

Per verificare le modifiche esegui i comandi della sezione Verifica nel [README](../README.md). In una sessione con tray, controlla il ciclo Start e Stop, lo stato della finestra, la risposta di `/api/ping` e l’apertura di Dashboard in Chrome app. Usa un’installazione di prova per esercitare modifiche al setup senza toccare dati già configurati.

Aggiorna il README quando cambiano requisiti, installazione, azioni del tray o verifica. Controlla prima del commit che `.env`, credenziali e dati del servizio restino locali.
