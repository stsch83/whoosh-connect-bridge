# AGENTS.md — whoosh-connect-bridge

## Zweck

Docker-Image und Compose-Stack für whoosh-connect (Zwift Click -> MyWhoosh/OpenBikeControl) mit automatischem Upstream-Build.

## Pfade

- Projekt: `/Users/stefanschlegel/Documents/projekte/opencode/infrastruktur/whoosh-connect-bridge`
- Dokumentation: `/Users/stefanschlegel/Documents/projekte/opencode/infrastruktur/whoosh-connect-bridge/docs`
- Status: `/Users/stefanschlegel/Documents/projekte/opencode/infrastruktur/whoosh-connect-bridge/STATUS.md`

## Befehle

```sh
# …
```

## Regeln

- Keine Secrets, Tokens oder Zugangsdaten im Repository. Nur Verweise auf
  `~/.config/opencode/secrets/` oder Umgebungsvariablen.
- Keine Änderung an produktiven Diensten ohne ausdrückliche Freigabe.
- Vor Änderungen den aktuellen Stand in `STATUS.md` lesen und danach
  fortschreiben.
- Nur die in `opencode.json` freigegebenen MCP-Server verwenden.
- Ergebnisse als Fakt, Schlussfolgerung oder Unsicherheit kennzeichnen.

## MCP-Server

Keine MCP-Server freigegeben. Bei Bedarf in `opencode.json` ergänzen.

## Dokumentation

- `README.md` — Einstieg für Menschen
- `STATUS.md` — offene Punkte
- `docs/` — Details
