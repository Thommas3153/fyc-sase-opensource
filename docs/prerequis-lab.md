# Prérequis des labs

Les labs sont prévus pour un hyperviseur **Proxmox VE** (celui de la maquette SRC Corp). Ils fonctionnent aussi sur VMware ou VirtualBox en adaptant les bridges.

## Ressources par lab

| Lab | Machines | vCPU / RAM totale | Particularité |
|---|---|---|---|
| M3 ZTNA | idp, netbird, app-rh, 2 postes clients | 5 vCPU / 8 Go | 2 noms DNS publics et 2 IP joignables depuis Internet |
| M4 SD-WAN | edge-paris, edge-lyon, wan-sim, 2 clients | 5 vCPU / 3 Go | 4 bridges Proxmox isolés |
| M5 SWG + FWaaS | opnsense, swg, poste, srv-intranet | 5 vCPU / 8 Go | Bridges postes et serveurs isolés |
| M7 Intégrateur | Réutilise M3, M4 et M5 | 12 vCPU / 20 Go | Voir le README du lab |

## Images à télécharger

| Logiciel | Version conseillée | Où la trouver |
|---|---|---|
| Ubuntu Server | 22.04 ou 24.04 LTS | ubuntu.com/download/server |
| VyOS | 1.4 ou plus récent (image rolling ou stream, gratuite) | vyos.io (rubrique téléchargements) |
| OPNsense | Dernière version stable | opnsense.org/download |
| Docker Engine | Dernière version | docs.docker.com/engine/install |

## Noms DNS pour le lab M3

Keycloak et NetBird ont besoin de HTTPS avec un certificat reconnu. Il faut deux noms publics, par exemple :

- `keycloak.<votre-domaine>` vers la VM idp
- `netbird.<votre-domaine>` vers la VM netbird

Sans domaine, des sous-domaines gratuits (DuckDNS par exemple) suffisent. La variante avec une CA interne est décrite dans le corrigé du TP M3.

## Création des bridges Proxmox (exemple M4)

Dans `/etc/network/interfaces` du nœud Proxmox, un bridge isolé (sans port physique) par réseau :

```
auto vmbr41
iface vmbr41 inet manual
    bridge-ports none
    bridge-stp off
    bridge-fd 0
#M4 underlay fibre Paris
```

Puis `ifreload -a`. La liste complète des bridges est dans [`plan-adressage.md`](plan-adressage.md).
