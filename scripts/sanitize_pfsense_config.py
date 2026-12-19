#!/usr/bin/env python3
"""
sanitize_pfsense_config.py
Projet 11 - Audit pfSense / Suricata (NDJADA PETENG Prisca Cedoine)

Produit une copie publiable d'un export config.xml de pfSense en remplaçant
tous les secrets par "REDACTED" : hash de mots de passe, clés privées,
certificats, clés API, secrets VPN, clés SSH, communautés SNMP, etc.

Usage :
    python3 sanitize_pfsense_config.py config-routerPFS-xxxx.xml config-sanitized.xml

Le fichier original n'est jamais modifié. Ne publier QUE le fichier de sortie.
"""
import re
import sys
import xml.etree.ElementTree as ET

# Balises dont le contenu est toujours secret
SECRET_TAGS = {
    "bcrypt-hash", "sha512-hash", "md5-hash", "nt-hash", "password", "passwd",
    "prv", "crt", "csr", "key", "tls", "shared_key", "pre-shared-key", "psk",
    "authorizedkeys", "ipsecpsk", "secret", "radius_secret", "radius_secret2",
    "ldap_bindpw", "apikey", "api_key", "oinkmastercode", "etpro_code",
    "snort_rules_code", "rocommunity", "community", "ddnspassword",
    "auth_pass", "encryption_password", "privatekey", "presharedkey",
    "otp_seed", "lb_password", "hashedpassword",
}

# Motifs supplémentaires dans le nom de balise
SECRET_PATTERNS = re.compile(r"(pass|secret|key|token|hash|cred)", re.IGNORECASE)

# Balises contenant "key" mais non secrètes (à conserver pour la lisibilité)
SAFE_TAGS = {"keyname", "keylen", "keytype", "monkey", "hotkey"}


def is_secret(tag: str) -> bool:
    t = tag.lower()
    if t in SAFE_TAGS:
        return False
    return t in SECRET_TAGS or bool(SECRET_PATTERNS.search(t))


def sanitize(root: ET.Element) -> int:
    count = 0
    for elem in root.iter():
        if is_secret(elem.tag) and elem.text and elem.text.strip():
            elem.text = "REDACTED"
            count += 1
    return count


def main() -> None:
    if len(sys.argv) != 3:
        print(__doc__)
        sys.exit(1)
    src, dst = sys.argv[1], sys.argv[2]
    if src == dst:
        sys.exit("Erreur : le fichier de sortie doit être différent de l'original.")
    tree = ET.parse(src)
    n = sanitize(tree.getroot())
    tree.write(dst, encoding="utf-8", xml_declaration=True)

    # Contrôle final : aucune trace de hash bcrypt ou de bloc PEM ne doit subsister
    with open(dst, encoding="utf-8") as f:
        data = f.read()
    leaks = re.findall(r"\$2[aby]\$\d\d\$|BEGIN [A-Z ]*PRIVATE KEY|LS0tLS1CRUdJTi", data)
    print(f"{n} valeurs secrètes remplacées par REDACTED -> {dst}")
    if leaks:
        sys.exit(f"ATTENTION : {len(leaks)} motif(s) sensible(s) encore présent(s). Ne pas publier.")
    print("Contrôle final OK : aucun hash ni clé privée détecté.")


if __name__ == "__main__":
    main()
