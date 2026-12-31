# Runbook — whoosh-connect-bridge

## Architektur

```text
Zwift Click v2 (BLE)
  → whoosh-connect im Container auf vm-docker (CSR8510, BlueZ)
  → mDNS/TCP OpenBikeControl (:36867)
  → MyWhoosh auf Apple TV / iPad / Mac im VLAN 1
  → KICKR CORE (BLE) für Widerstand
```

## Auf `vm-docker` aktualisieren

```sh
ssh root@192.168.0.106
cd /opt/data/stacks/vm-docker/whoosh-connect
docker compose pull
docker compose up -d
docker logs --tail 30 whoosh-connect
```

Im Log muss stehen:

```text
OpenBikeControl listening on 192.168.0.106:36867
Waiting for MyWhoosh: ...
Press a Click button to wake it
```

## MyWhoosh auf dem Apple TV

1. MyWhoosh öffnen → Device Connection.
2. KICKR CORE als Power, Cadence und Controllable koppeln; Herzfrequenzmesser als HR.
3. Oben rechts das OpenBikeControl-Symbol antippen → `whoosh-connect` bestätigen.
4. Settings → Connectivity: **Virtual Shifting** und **Direct Connect** an.
5. Freeride starten; unten rechts erscheint die Ganganzeige (Start: 15). `+`/`−` am Click ändert Gang und Widerstand.

## Fehlersuche

| Symptom | Prüfen |
|---|---|
| `whoosh-connect` erscheint nicht in MyWhoosh | Gleiches VLAN/LAN? `dns-sd -B _openbikecontrol._tcp` am Mac; Container läuft? |
| Clicks werden nicht gefunden | Linker Click-Pod muss zuerst geweckt werden; BikeControl/Zwift auf dem Mac geschlossen? `docker logs whoosh-connect` |
| Gänge werden im Log erkannt, MyWhoosh reagiert nicht | MyWhoosh-Log `MyWhoosh connected`; OpenBikeControl erneut verbinden |
| Ganganzeige fehlt | Settings → Connectivity → Virtual Shifting an; MyWhoosh neu starten |
| Ganganzeige da, Widerstand ändert sich nicht | KICKR CORE Firmware ≥ 1.3.17; Controllable in MyWhoosh „On“; kein ERG-Workout; `Gradient Feel` > 0; andere Trainer-Apps geschlossen |
| Nach ~50 s keine Schaltung | Click schläft; Tastendruck weckt ihn für ca. 50 s |

## Hardware-/Netzwerkgrundlagen

- `vm-docker` (VM 104): `usb0: host=0a12:0001` (CSR8510), BlueZ in der VM installiert.
- Proxmox: USB-Controller `00:14.0` gehört dem PVE-Host; HA-VM bekommt Coral (Port `1-5`) und Realtek-BT (Port `1-7`) einzeln.
- Apple TV: TL-SG2428P Port 11, VLAN 1 (`001 - Lan`), IP per DHCP (192.168.0.x).
- Dockhand: `stack_sources` ID 37, Compose-Pfad `/app/data/stacks/vm-docker/whoosh-connect/compose.yaml`.
