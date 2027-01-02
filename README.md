# whoosh-connect-bridge

**Zweck:** Docker-Image und Compose-Stack für [whoosh-connect](https://github.com/tusharpandey13/whoosh-connect) – Zwift Click v2 → MyWhoosh über OpenBikeControl. Einmal wöchentlich (und bei Bedarf manuell) wird der aktuelle Upstream-Code gebaut und als Image nach GHCR geschoben, damit Dockhand neue Versionen erkennen kann.

**Bereich:** infrastruktur

## Image

```text
ghcr.io/stsch83/whoosh-connect-bridge:latest
ghcr.io/stsch83/whoosh-connect-bridge:upstream-<commit>
```

- Basis: `python:3.12-slim-bookworm`
- Upstream-Quelle: `tusharpandey13/whoosh-connect` (MIT), jeweils `main`
- Build: GitHub Actions `.github/workflows/build.yml`
  - wöchentlich montags 04:00 UTC
  - bei Push auf `main`
  - manuell per `workflow_dispatch`
- Das Image wird öffentlich nach GHCR veröffentlicht; für den Pull auf `vm-docker` ist kein Registry-Login nötig.
- Lokale Patches unter `patches/*.patch` werden in der CI nach dem Upstream-Checkout angewendet.

Aktueller Patch `patches/ble-robustness.patch`:

- `--require-left`: wartet auf den linken Puck (Anker für beide Seiten) statt nach 10 s auf „nur rechter Puck“ zurückzufallen.
- BLE-Fehler werden mit Versuchsnummer, Ausnahmetyp und Wartezeit geloggt; der Reconnect-Backoff ist auf 30 s gedeckelt.
- Der Compose-Stack startet mit `whoosh-connect run --require-left`.

## Betrieb auf `vm-docker`

Stack-Verzeichnis: `/opt/data/stacks/vm-docker/whoosh-connect/`

```sh
cd /opt/data/stacks/vm-docker/whoosh-connect
docker compose pull
docker compose up -d
docker logs -f whoosh-connect
```

Die Compose-Datei nutzt `ghcr.io/stsch83/whoosh-connect-bridge:latest` und braucht:

- `network_mode: host` für mDNS (`_openbikecontrol._tcp.local.`) und TCP `36867`
- `/run/dbus:/run/dbus` für BlueZ
- `./config:/root/.config/whoosh-connect` für optionale `config.toml`

## Voraussetzungen auf dem Host

- BlueZ (`bluetoothd`) läuft auf dem Docker-Host.
- Der Bluetooth-Adapter ist an den Docker-Host durchgereicht (auf `vm-docker`: CSR8510 per Proxmox-USB-Passthrough).
- MyWhoosh läuft im selben LAN (VLAN 1) wie `vm-docker`; der MyWhoosh-Trainer (z. B. Wahoo KICKR CORE) muss in MyWhoosh als Power, Cadence und Controllable verbunden sein.
- MyWhoosh: `Settings → Connectivity → Virtual Shifting` und `Direct Connect` aktivieren.

## Button-Mapping

Standardmäßig (Upstream):

| Click | Taste | Aktion |
|---|---|---|
| rechts | `+` | Gang hoch (`Shift Up`) |
| links | `−` | Gang runter (`Shift Down`) |
| links | D-Pad | Navigation / Lenken |
| rechts | `A` / `B` / `Y` / `Z` | Select / Back / Kamera / Menü |

Eigene Zuordnung in `config/config.toml` (Format siehe Upstream-README).

## Struktur

| Pfad | Inhalt |
|---|---|
| `Dockerfile` | baut das Image aus dem zur Build-Zeit geklonten Upstream-Code |
| `compose.yaml` | Beispiel-/Produktiv-Stack (GHCR-Image, Host-Netzwerk, D-Bus) |
| `.github/workflows/build.yml` | wöchentlicher Build + Push nach GHCR |
| `docs/` | Runbook und Betriebsnotizen |
| `STATUS.md` | aktueller Stand |

## Grenzen

- `whoosh-connect` ist ein Upstream-Projekt von Tushar Pandey (MIT); hier wird nur das Docker-Packaging und die Pipeline betrieben.
- Die Brücke stellt keine eigene Ganganzeige oder kein eigenes UI; die Ganganzeige kommt aus MyWhoosh.
- Zwift Click v2 schläft nach ca. 50 Sekunden ohne Tastendruck und braucht dann einen Knopfdruck zum Aufwecken.
- Mit `--require-left` verbindet die Bridge bewusst nicht nur den rechten Puck; ohne verbundenen linken Puck bleiben Gänge und Steering unvollständig.
- Lokaler Build: Upstream nach `src/` klonen, `for p in patches/*.patch; do git -C src apply "$p"; done`, dann `docker build -t whoosh-connect-bridge:local .`.
