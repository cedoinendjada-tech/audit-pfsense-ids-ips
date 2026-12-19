# Configuration Suricata (18 décembre 2026)

## Global Settings

| Paramètre | Valeur |
|---|---|
| Règles | Emerging Threats Open (ETOpen) |
| Mise à jour | toutes les 12 h — dernière : 17 déc. 2026, success, MD5 33f61bd4e3d18df7bc62305dc3c2de91 |
| Remove Blocked Hosts Interval | 1 heure |
| Log to System Log | activé |
| Keep Settings After Deinstall | activé |

## Instances

| Instance | Interface | Blocage | Pass List | Catégories ET |
|---|---|---|---|---|
| IDS WAN | WAN (em0) | Legacy Mode, Block SRC, Kill States | passlist_audit | attack_response, scan, web_server, exploit |
| IDS LAN | LAN (em1) | désactivé (IDS seul) | défaut | attack_response, scan, web_server |

Journalisation par instance : Send Alerts to System Log, HTTP log (extended), TLS log (extended).
EVE JSON, File-Store et Packet Log désactivés (ressources : 2 Go RAM).

## Pass List restreinte (C14)

`passlist_audit` — "Liste blanche restreinte - sans reseaux attaches"
Décochés : Local Networks, WAN Gateways, WAN DNS Servers, Virtual IP Addresses, VPN Addresses.
Les adresses du pare-feu restent toujours protégées.

## Liste de suppression (faux positif ciblé)

```
#GPL ATTACK_RESPONSE id check returned root
suppress gen_id 1, sig_id 2100498, track by_dst, ip 10.0.2.20
```

L'entrée globale `suppress gen_id 1, sig_id 2100498` créée par erreur a été supprimée.

## Gestion des journaux (C17)

| Journal | Taille max | Rétention |
|---|---|---|
| alert | 5 MB | 90 jours |
| block | 5 MB | 90 jours |
| http | 1 MB | 30 jours |
| tls | 500 KB | 30 jours |
| eve-json, stats | défaut | 7 jours |
| sid_changes | défaut | 14 jours |

Auto Log Management : activé. Log Directory Size Limit : 2999 Mo.
