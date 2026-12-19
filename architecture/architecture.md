# Architecture du laboratoire

```
                        Internet (NAT VMware)
                                 |
                          em4  INTERNET (OPT3)  192.168.18.137 (DHCP)
                                 |
  Kali 192.168.10.10 --- em0 WAN 192.168.10.1 [ pfSense 2.8.1 ] em1 LAN 10.0.2.1 --- FTP01 10.0.2.20 (ADMIN_PC)
  (attaquant)                    |        |                                         (Suricata IDS LAN)
  (Suricata IPS WAN)             |        |
                    em2 DMZ 10.0.1.1    em3 SERVEURS 10.0.3.1
                         |                     |
           Metasploitable2 10.0.1.10      (non démarré)
           Apache 2.2.8 (WEB_DMZ)
```

| Interface | Nom | Réseau | Rôle | Machine |
|---|---|---|---|---|
| em0 | WAN | 192.168.10.0/24 | Extérieur simulé | Kali 192.168.10.10 |
| em1 | LAN | 10.0.2.0/24 | Postes internes | FTP01 10.0.2.20 |
| em2 | DMZ (OPT1) | 10.0.1.0/24 | Services publiés | Metasploitable2 10.0.1.10 |
| em3 | SERVEURS (OPT2) | 10.0.3.0/24 | Serveurs internes | — |
| em4 | INTERNET (OPT3) | DHCP 192.168.18.137 | Sortie internet | — |

Administration : `https://10.0.2.1` depuis FTP01 uniquement.

## Flux autorisés après correction

| Source | Destination | Service |
|---|---|---|
| ADMIN_PC 10.0.2.20 | LAN address 10.0.2.1 | TCP 443 (administration) |
| LAN | WEB_DMZ | TCP 80 |
| LAN | DB_SRV | TCP 22 |
| LAN | WIN_SRV | TCP 3389 |
| LAN | !RFC1918 (internet) | TCP/UDP 53, 80, 443 |
| any (WAN) | WEB_DMZ | TCP 80 |
| NET_DMZ | DB_SRV | TCP 3306 |

Tout autre flux est bloqué et journalisé (deny-all WAN, Deny-all LAN, Config B - deny-all DMZ).
