# Status — whoosh-connect-bridge

**Stand:** 2027-01-02
**Bereich:** infrastruktur

## Stand

- [x] GitHub-Repo `stsch83/whoosh-connect-bridge` angelegt (öffentlich)
- [x] Dockerfile + Compose für `ghcr.io/stsch83/whoosh-connect-bridge` erstellt
- [x] GitHub-Actions-Pipeline: wöchentlich + Push + manuell, baut aktuellen Upstream-Code und pusht nach GHCR
- [x] Stack auf `vm-docker` auf GHCR-Image umgestellt; Dockhand-Eintrag (ID 37) bleibt bestehen
- [x] Erster Actions-Lauf erfolgreich: Upstream `1b4203f3`, Image `ghcr.io/stsch83/whoosh-connect-bridge:latest` öffentlich gepullt
- [x] End-to-End-Test auf Apple TV + KICKR CORE erfolgreich (Ganganzeige + Widerstand)
- [x] BLE-Robustheit (2027-01-02): Patch `patches/ble-robustness.patch` wird in der
      CI angewendet. `--require-left` verhindert den Rückfall auf „nur rechter Puck“;
      BLE-Fehler werden mit Versuchstyp und Wartezeit geloggt, Backoff max. 30 s.
      Image gebaut und auf `vm-docker` ausgerollt (Compose-Command mit
      `--require-left`).

## Offen

- [ ] Linken Click-Puck (01CE) nach Verbindungsabbrüchen prüfen: Batterie/Verbindung;
      er liefert derzeit Statusframes, aber keine Tastenframes. Rechter Puck (FB30)
      sendet nachweislich `SHIFT_UP`.
- [ ] Optional: automatischen Weekly-Run und Dockhand-Update-Hinweis beobachten
- [ ] Optional: Image zusätzlich für arm64 bauen, falls Raspberry Pi als Bridge genutzt wird

## Nächster Schritt

Weekly-Lauf am nächsten Montag prüfen; bei Upstream-Änderungen im GitHub-Actions-Log kontrollieren, ob ein neues `upstream-<sha>`-Tag entstanden ist.
