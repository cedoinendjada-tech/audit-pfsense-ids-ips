# Configuration pfSense après correction (17 décembre 2026)

## Alias

| Alias | Type | Contenu | Description |
|---|---|---|---|
| RFC1918 | Network | 10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16 | Tous les reseaux prives |
| ADMIN_PC | Host | 10.0.2.20 | Poste d'administration du pare-feu |
| PORTS_INTERNET | Port | 53, 80, 443 | DNS et web vers internet |
| NET_LAN / NET_DMZ / NET_SRV | Network | 10.0.2.0/24 / 10.0.1.0/24 / 10.0.3.0/24 | Réseaux internes |
| WEB_DMZ / DB_SRV / WIN_SRV | Host | serveurs | Serveurs |
| ~~WEB_PORTS~~ | — | supprimé (inutilisé, C7) | — |

## Règles WAN

| # | Action | Proto | Source | Destination | Port | Log | Description |
|---|---|---|---|---|---|---|---|
| 1 | Pass | TCP | any | WEB_DMZ | 80 | Oui | Publication web DMZ (HTTP) - a migrer en HTTPS |
| 2 | Block | IPv4 * | any | any | * | Oui | Config B - deny-all WAN |

## Règles LAN (anti-lockout désactivé)

| # | Action | Proto | Source | Destination | Port | Log | Description |
|---|---|---|---|---|---|---|---|
| 1 | Pass | TCP | ADMIN_PC | LAN address | 443 | Oui | Admin pfSense depuis poste admin uniquement |
| 2 | Pass | TCP | LAN subnets | WEB_DMZ | 80 | Oui | LAN vers web DMZ |
| 3 | Pass | TCP | LAN subnets | DB_SRV | 22 | Oui | LAN vers serveur BD en SSH |
| 4 | Pass | TCP | LAN subnets | WIN_SRV | 3389 | Oui | LAN vers Windows en RDP |
| 5 | Pass | TCP/UDP | LAN subnets | !RFC1918 | PORTS_INTERNET | Non | LAN vers internet (web et DNS) |
| 6 | Block | IPv4 * | LAN subnets | any | * | Oui | Deny-all LAN |

## Règles DMZ

| # | Action | Proto | Source | Destination | Port | Description |
|---|---|---|---|---|---|---|
| 1 | Pass | TCP | NET_DMZ | DB_SRV | 3306 | Config B - DMZ vers DB MySQL |
| 2 | Block | IPv4 * | NET_DMZ | NET_SRV | * | Config B - DMZ vers Serveurs bloque |
| 3 | Block | IPv4 * | NET_DMZ | NET_LAN | * | Config B - DMZ vers LAN bloque |
| 4 | Block | IPv4 * | NET_DMZ | any | * | Config B - deny-all DMZ |

## Règles SERVEURS

| # | Action | Destination |
|---|---|---|
| 1 | Block | NET_DMZ |
| 2 | Block | NET_LAN |

## NAT sortant (mode Manual)

| Interface | Source | Traduction | Description |
|---|---|---|---|
| INTERNET | 127.0.0.0/8 | INTERNET address | Auto created rule - localhost to INTERNET |
| INTERNET | 10.0.2.0/24 | INTERNET address | NAT sortant LAN uniquement vers internet |

Port Forward : aucun.

## Paramètres système modifiés

- System > Advanced > Admin Access : anti-lockout désactivé (C2)
- System > Advanced > Networking : checksum offload, TSO et LRO désactivés (C13)
- Status > System Logs > Settings : rotation 5 Mo, 30 fichiers, compression bzip2 (C17)
