# AGENTS.md — whoosh-connect-bridge

## Zweck

Docker-Image, Compose-Stack und GitHub-Actions-Pipeline für
[`whoosh-connect`](https://github.com/tusharpandey13/whoosh-connect)
(Zwift Click v2 → MyWhoosh über OpenBikeControl).

## Pfade

- Projekt: `/Users/stefanschlegel/Documents/projekte/opencode/infrastruktur/whoosh-connect-bridge`
- Dokumentation: `…/docs`
- Status: `…/STATUS.md`
- GitHub: `https://github.com/stsch83/whoosh-connect-bridge`
- GHCR-Image: `ghcr.io/stsch83/whoosh-connect-bridge`
- Stack auf `vm-docker`: `/opt/data/stacks/vm-docker/whoosh-connect/`

## Befehle

```sh
# Image lokal bauen (Upstream-Quellen nach ./src klonen)
git clone --depth 1 https://github.com/tusharpandey13/whoosh-connect.git src
docker build -t whoosh-connect-bridge:local .

# Auf vm-docker aktualisieren
ssh root@192.168.0.106 'cd /opt/data/stacks/vm-docker/whoosh-connect && docker compose pull && docker compose up -d'

# Logs
ssh root@192.168.0.106 'docker logs -f whoosh-connect'
```

## Regeln

- Keine Secrets, Tokens oder Zugangsdaten im Repository.
- Keine Änderung an produktiven Diensten ohne ausdrückliche Freigabe.
- Upstream-Code nicht in dieses Repo kopieren: CI checkt `tusharpandey13/whoosh-connect` zur Build-Zeit aus.
- `latest` wird von der Pipeline gesetzt; Dockhand erkennt neue Digests über den täglichen Update-Check.
- Keine Änderungen an MyWhoosh- oder Trainer-Einstellungen ohne Rücksprache.

## MCP-Server

Keine MCP-Server freigegeben. Bei Bedarf in `opencode.json` ergänzen.

## Dokumentation

- `README.md` — Einstieg, Image, Betrieb
- `docs/runbook.md` — Betrieb und Fehlersuche
- `STATUS.md` — offene Punkte
