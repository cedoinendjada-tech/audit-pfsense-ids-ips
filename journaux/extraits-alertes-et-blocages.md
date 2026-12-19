# Extraits des journaux Suricata (heure pfSense, UTC+01)

## Instance WAN — test 32 (mode IDS)

| Date | Pri | Src | Dst | GID:SID | Description |
|---|---|---|---|---|---|
| 12/18/2026 22:25:14 | 1 | 192.168.10.10:40912 | 10.0.1.10:80 | 1:2009358 | ET SCAN Nmap Scripting Engine User-Agent Detected |
| 12/18/2026 22:24:05 | 2 | 192.168.10.10:40886 | 10.0.1.10:80 | 1:2008538 | ET SCAN Sqlmap SQL Injection Scan |
| 12/18/2026 22:23:52 | 2 | 192.168.10.10:39596 | 10.0.1.10:80 | 1:2049400 | ET WEB_SERVER /etc/passwd Detected in URI |

(5 alertes 2009358 au total entre 22:25:13 et 22:25:14 : une par script Nmap.)

## Instance WAN — C14 avant correction (alerte sans blocage)

| Date | Src | Dst | GID:SID | Description | Onglet Blocks |
|---|---|---|---|---|---|
| 12/18/2026 22:36:44 | 192.168.10.10:43010 | 10.0.1.10:80 | 1:2008538 | ET SCAN Sqlmap SQL Injection Scan | vide |

## Instance WAN — test 33 (mode IPS)

| Date | Src | Dst | GID:SID | Description |
|---|---|---|---|---|
| 12/18/2026 22:48:03 | 192.168.10.10:40996 | 10.0.1.10:80 | 1:2008538 | ET SCAN Sqlmap SQL Injection Scan |

Blocks : `192.168.10.10  12/18/2026 22:48:03  ET SCAN Sqlmap SQL Injection Scan  1:2008538`

## Instance LAN — C15 après correction

| Date | Src | Dst | GID:SID | Description |
|---|---|---|---|---|
| 12/18/2026 23:41:09 | 10.0.1.10:80 | 10.0.2.20:49654 | 1:2100498 | GPL ATTACK_RESPONSE id check returned root |
| 12/19/2026 00:08:41 | 10.0.1.10:80 | 10.0.2.20:53136 | 1:2100498 | GPL ATTACK_RESPONSE id check returned root |

## Journaux du pare-feu (exemples relevés le 16 décembre)

- deny-all WAN : scans de Kali 192.168.10.10
- Config B - deny-all DMZ : 10.0.1.10 -> 192.168.10.10:4444 (tentative de reverse shell)
- Config A/B - DMZ vers LAN bloque : 10.0.1.10 -> 10.0.2.20:22
- Default deny rule IPv4 (INTERFACE INTERNET) : 192.168.18.134
- Bruit : NetBIOS 137/138, link-local 169.254.0.0/16 (C12)
