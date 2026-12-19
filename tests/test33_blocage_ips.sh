#!/usr/bin/env bash
# Test 33 - Validation du blocage en mode IPS sur un flux de labo non critique
# Prérequis instance WAN : Block Offenders, Legacy Mode, Block SRC, Kill States,
#                          Pass List restreinte "passlist_audit" (sans réseaux attachés)
# À lancer depuis Kali (WAN).

TARGET="http://10.0.1.10/"

echo "1. Accès normal (attendu : 200)"
curl -s -o /dev/null -w "%{http_code}\n" --max-time 5 "$TARGET"

echo "2. Événement de test sqlmap -> alerte 2008538 + blocage de la source"
curl -s -o /dev/null -w "%{http_code}\n" --max-time 5 -A "sqlmap/1.7" "$TARGET"

sleep 2
echo "3. Accès normal à nouveau (attendu : 000 = Kali bloqué)"
curl -s -o /dev/null -w "%{http_code}\n" --max-time 5 "$TARGET"

echo "Vérifier : Suricata > Blocks (192.168.10.10). Débloquer : bouton Remove Block (ou expiration 1 h)."
