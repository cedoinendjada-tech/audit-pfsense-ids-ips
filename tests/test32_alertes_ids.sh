#!/usr/bin/env bash
# Test 32 - Événements de test inoffensifs correspondant à des signatures
# À lancer depuis Kali (WAN). Cible : serveur web DMZ 10.0.1.10:80
# Vérification : pfSense > Services > Suricata > Alerts (instance WAN)

TARGET="10.0.1.10"

echo "[A] Scan Nmap avec scripts -> ET SCAN Nmap Scripting Engine User-Agent Detected (SID 2009358)"
sudo nmap -Pn -sV --script=http-title -p 80 "$TARGET"

echo "[B] Traversée de répertoire -> ET WEB_SERVER /etc/passwd Detected in URI (SID 2049400)"
curl -s -o /dev/null -w "%{http_code}\n" "http://$TARGET/index.php?page=../../../../etc/passwd"

echo "[C] User-Agent sqlmap -> ET SCAN Sqlmap SQL Injection Scan (SID 2008538)"
curl -s -o /dev/null -w "%{http_code}\n" -A "sqlmap/1.7" "http://$TARGET/"

# Test complémentaire (capteur LAN) - à lancer depuis FTP01 :
#   Sur Metasploitable : page uid.html contenant "uid=0(root) gid=0(root) groups=0(root)"
#   wget -q -T 5 -t 1 -O - http://10.0.1.10/uid.html
#   -> GPL ATTACK_RESPONSE id check returned root (SID 2100498), instance LAN
