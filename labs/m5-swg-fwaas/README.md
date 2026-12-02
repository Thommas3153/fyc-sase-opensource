# Lab M5 : SWG et FWaaS avec OPNsense, Suricata et mitmproxy

Corriger trois faiblesses de SRC Corp : le réseau à plat du siège (les postes voyaient l'interface Proxmox), l'absence de filtrage interne, et une navigation web sans contrôle.

- **FWaaS** : OPNsense sépare les postes et les serveurs, n'autorise que les flux utiles et journalise le reste. Suricata détecte et bloque les attaques connues.
- **SWG** : mitmproxy inspecte le web, y compris en HTTPS grâce à une autorité de certification interne, et applique la politique de navigation.

## Topologie

```
                     Internet (vmbr0)
                           │ WAN
                    ┌──────┴──────┐
                    │  OPNsense   │  Suricata sur WAN et LAN_POSTES
                    └──┬───────┬──┘
     LAN_POSTES 10.10.10.0/24   LAN_SERVEURS 10.10.20.0/24
          (vmbr51)                  (vmbr52)
             │                         │
     poste 10.10.10.50        srv-intranet 10.10.20.10
                              swg (mitmproxy) 10.10.20.30:8080
                              gestion Proxmox simulée 10.10.20.2 (adresse secondaire de srv-intranet)
                              poste admin 10.10.20.100
```

## Fichiers

| Chemin | Rôle |
|---|---|
| [`ca/creer-ca.sh`](ca/creer-ca.sh) | Crée la CA interne de SRC Corp et la dépose pour mitmproxy |
| [`swg/docker-compose.yml`](swg/docker-compose.yml) | Lance mitmproxy en proxy explicite (port 8080) |
| [`swg/addons/filtre_src_corp.py`](swg/addons/filtre_src_corp.py) | Politique web : blocage par domaine et journal des requêtes |
| [`swg/addons/domaines-bloques.txt`](swg/addons/domaines-bloques.txt) | Liste des domaines interdits |
| [`postes/`](postes) | Installation de la CA et du proxy sur Linux et Windows |
| [`opnsense/regles-src-corp.md`](opnsense/regles-src-corp.md) | Interfaces, alias et règles de filtrage |
| [`opnsense/suricata.md`](opnsense/suricata.md) | Activation de Suricata et alerte de test |
| [`tests/tests-poste.sh`](tests/tests-poste.sh) | Six tests automatiques depuis le poste |
| [`exports/`](exports) | Emplacement des exports produits pendant le TP |

## Déroulé

| Étape | Où | Action |
|---|---|---|
| 1 | Proxmox | Créer vmbr51 et vmbr52, la VM OPNsense (3 cartes) et les VM Ubuntu |
| 2 | OPNsense | Interfaces et alias, puis règles ([`regles-src-corp.md`](opnsense/regles-src-corp.md)) |
| 3 | VM swg | `cd ca && ./creer-ca.sh`, puis `cd ../swg && docker compose up -d` |
| 4 | Poste | Copier `ca-src-corp.crt`, puis `sudo ./installer-ca-linux.sh ca-src-corp.crt 10.10.20.30` |
| 5 | Poste | `./tests-poste.sh` : 6 tests attendus en OK |
| 6 | OPNsense | Suricata ([`suricata.md`](opnsense/suricata.md)) et alerte de test |
| 7 | Tous | Déposer les exports dans [`exports/`](exports) |

## Points d'attention

- **Testez la CA avant tout le reste** : c'est le point bloquant le plus fréquent. `openssl x509 -noout -text -in ca/sortie/ca-src-corp.crt` doit afficher `CA:TRUE` et `Certificate Sign`.
- **La clé de la CA ne doit jamais être publiée.** Le `.gitignore` du dépôt exclut `ca/sortie/` et `swg/conf/`.
- **Certaines applications refusent l'interception** (épinglage de certificat). On les ajoute alors à une liste d'exceptions plutôt que de les casser.
- **Inspecter le HTTPS a des conséquences juridiques** : en entreprise, les salariés doivent être informés et certaines catégories (banque, santé) sont exclues de l'inspection.
