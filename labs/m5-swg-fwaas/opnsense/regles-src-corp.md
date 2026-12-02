# Lab M5 : règles OPNsense de SRC Corp (FWaaS)

OPNsense filtre **par interface**, à l'entrée du trafic, et applique la **première règle qui correspond**. Tout ce qui n'est pas autorisé est bloqué.

## 1. Interfaces

| Interface OPNsense | Bridge | Adresse | Rôle |
|---|---|---|---|
| WAN | vmbr0 | DHCP | Sortie Internet |
| LAN_SERVEURS (assignée comme LAN) | vmbr52 | 10.10.20.1/24 | Serveurs et administration |
| LAN_POSTES (OPT1) | vmbr51 | 10.10.10.1/24 | Postes des salariés |

Assignez **LAN_SERVEURS comme interface LAN** : la règle anti-verrouillage (accès à l'interface web) s'applique alors côté serveurs, et pas côté postes.

## 2. Alias (Firewall, Aliases)

| Nom | Type | Contenu |
|---|---|---|
| `SRV_INTRANET` | Host | 10.10.20.10 |
| `SRV_AD` | Host | 10.10.20.5 |
| `SWG` | Host | 10.10.20.30 |
| `GESTION_PROXMOX` | Host | 10.10.20.2 |
| `PORTS_WEB` | Port | 80, 443 |
| `PORTS_AD` | Port | 53, 88, 135, 389, 445, 464, 636 |

## 3. Règles de LAN_POSTES (Firewall, Rules, LAN_POSTES)

| # | Action | Proto | Source | Destination | Port | Journal | Rôle |
|---|---|---|---|---|---|---|---|
| 1 | Pass | TCP | LAN_POSTES net | `SRV_INTRANET` | `PORTS_WEB` | Non | Accès à l'intranet |
| 2 | Pass | TCP/UDP | LAN_POSTES net | `SRV_AD` | `PORTS_AD` | Non | Authentification et DNS Active Directory (si présent) |
| 3 | Pass | TCP/UDP | LAN_POSTES net | This Firewall | 53 | Non | DNS (si pas d'AD) |
| 4 | Pass | TCP | LAN_POSTES net | `SWG` | 8080 | Non | Navigation via le SWG |
| 5 | Block | any | LAN_POSTES net | `GESTION_PROXMOX` | any | Oui | La faille de l'incident : plus d'accès à Proxmox depuis les postes |
| 6 | Block | TCP | LAN_POSTES net | any | `PORTS_WEB` | Oui | Interdit le web direct : tout passe par le SWG |
| 7 | Block | any | LAN_POSTES net | any | any | Oui | Refus explicite du reste, journalisé |

## 4. Règles de LAN_SERVEURS (Firewall, Rules, LAN)

| # | Action | Proto | Source | Destination | Port | Journal | Rôle |
|---|---|---|---|---|---|---|---|
| 1 | Pass | TCP | 10.10.20.100 | This Firewall | 443 | Non | Administration d'OPNsense depuis le poste admin uniquement (puis désactiver l'anti-verrouillage) |
| 2 | Pass | TCP | `SWG` | any | `PORTS_WEB` | Non | Le SWG sort sur Internet pour les postes |
| 3 | Pass | TCP/UDP | LAN_SERVEURS net | This Firewall | 53, 123 | Non | DNS et heure |
| 4 | Pass | TCP | LAN_SERVEURS net | any | `PORTS_WEB` | Non | Mises à jour des serveurs |
| 5 | Block | any | LAN_SERVEURS net | LAN_POSTES net | any | Oui | Un serveur n'initie pas de connexion vers les postes |
| 6 | Block | any | LAN_SERVEURS net | any | any | Oui | Refus explicite du reste |

Les réponses aux connexions autorisées passent automatiquement : OPNsense est un pare-feu à états (stateful).

## 5. Export

Une fois les règles validées : System, Configuration, Backups, **Download configuration**. Déposer le fichier dans [`../exports/`](../exports) sous le nom `opnsense-config-src-corp.xml`, après avoir retiré les mots de passe s'il doit être publié.
