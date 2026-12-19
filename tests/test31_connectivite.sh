#!/usr/bin/env bash
# Test 31 - Connectivité des flux permis et interdits
# Projet 11 - Audit pfSense / Suricata
# Usage : ./test31_connectivite.sh kali|ftp01|dmz
# Lecture nmap : filtered = bloqué par le pare-feu ; closed = autorisé mais sans service ; open = joignable

ZONE="$1"

case "$ZONE" in
  kali)   # Depuis le WAN (Kali 192.168.10.10)
    echo "== Pare-feu (administration doit être invisible) =="
    sudo nmap -Pn -sT --reason -p 22,80,443 192.168.10.1
    echo "== Serveur web DMZ (seul 80 doit être open) =="
    sudo nmap -Pn -sT --reason -p 22,80,443 10.0.1.10
    echo "== Poste LAN (tout doit être filtered) =="
    sudo nmap -Pn -sT --reason -p 21,22,3306 10.0.2.20
    ;;
  ftp01)  # Depuis le LAN (FTP01 10.0.2.20 = ADMIN_PC)
    echo "== Internet : DNS / HTTP / HTTPS autorisés =="
    nslookup google.com
    nc -zv -w 3 example.com 80
    nc -zv -w 3 www.google.com 443
    echo "== Internet : SSH et ICMP interdits =="
    nc -zv -w 3 www.google.com 22
    ping -c 3 8.8.8.8
    echo "== Administration : uniquement sur l'adresse LAN =="
    for ip in 10.0.2.1 10.0.1.1 10.0.3.1 192.168.10.1; do nc -zv -w 3 "$ip" 443; done
    nc -zv -w 3 10.0.2.1 22
    ;;
  dmz)    # Depuis la DMZ (Metasploitable2 10.0.1.10)
    echo "== Pare-feu et internet interdits =="
    ping -c 2 10.0.1.1
    ping -c 3 8.8.8.8
    echo "== LAN interdit =="
    nc -zv -w 3 10.0.2.20 22
    ;;
  *)
    echo "Usage : $0 kali|ftp01|dmz"; exit 1 ;;
esac
