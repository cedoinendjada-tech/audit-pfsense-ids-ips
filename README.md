# Projet 11 — Audit du filtrage réseau et des capacités IDS/IPS de pfSense

**Module :** Audit de sécurité — iSMAGi
**Réalisé par :** NDJADA PETENG Prisca Cedoine
**Encadré par :** M. Saad MAHMOUDI
**Année universitaire :** 2026-2027 (décembre 2026)

## Objet

Audit d'un pare-feu **pfSense CE 2.8.1** protégeant une infrastructure multi-zones
(WAN, LAN, DMZ, SERVEURS, sortie INTERNET), et des capacités IDS/IPS ajoutées avec
**Suricata** et les règles **Emerging Threats Open**.

L'audit couvre les six contrôles de l'énoncé et les tests 31, 32 et 33 :

| Contrôle | Thème | Constats |
|---|---|---|
| 1 | Règles : ordre, objets, règles trop permissives, inutilisées | C1, C4, C5, C7, C8, C12 |
| 2 | Séparation des zones, exposition de l'administration | C2, C10 |
| 3 | NAT et services publiés | C3, C6 |
| 4 | IDS/IPS : interfaces surveillées, sources de règles, mises à jour, paramètres | C13, C14 |
| 5 | Visibilité du capteur, chiffrement, chemins alternatifs | C15, C16 |
| 6 | Faux positifs / négatifs, conservation des journaux | C9, C11, C17 |

**Résultat :** 17 constats — 12 corrigés et vérifiés par un test avant/après,
1 réfuté (C9), 4 en recommandation (C10, C11, C12, C16).

## Contenu du dépôt

| Dossier | Contenu |
|---|---|
| `rapport/` | Rapport d'audit complet au format PDF |
| `architecture/` | Plan d'adressage et description du laboratoire |
| `configurations/pfsense/` | Règles, alias et NAT après correction ; export `config.xml` **nettoyé** |
| `configurations/suricata/` | Paramètres Suricata : instances, catégories, Pass List, liste de suppression, journaux |
| `scripts/` | Code source : script de nettoyage de la configuration pfSense |
| `tests/` | Scripts des tests 31 (connectivité), 32 (alertes IDS) et 33 (blocage IPS) |
| `journaux/` | Extraits des alertes, blocages et journaux du pare-feu |
| `captures/` | Captures d'écran des preuves (avant / après) |

## Sécurité du dépôt

Le fichier `config.xml` brut de pfSense contient des hash de mots de passe, des clés
privées et des certificats : **il n'est jamais publié**. Seule la version produite par
`scripts/sanitize_pfsense_config.py` (secrets remplacés par `REDACTED`) figure dans le dépôt.

## Environnement

- VMware Workstation ; pfSense CE 2.8.1 (2 Go RAM, 18 Go disque)
- Kali Linux 2025.4 (attaquant, WAN 192.168.10.10)
- Ubuntu FTP01 (poste d'administration, LAN 10.0.2.20)
- Metasploitable2 (serveur web, DMZ 10.0.1.10)
- Suricata (pfSense-pkg-suricata), règles ET Open
