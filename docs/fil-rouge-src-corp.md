# Fil rouge : SRC Corp

SRC Corp est une PME fictive d'environ 50 salariés.

## Situation de départ

| Élément | Situation |
|---|---|
| Siège, Paris | ~35 salariés : direction, commerciaux, DSI |
| Agence, Lyon | ~15 salariés : équipe commerciale régionale et support |
| Interconnexion | Liaison MPLS opérateur (20 Mbit/s), considérée comme sûre et non filtrée |
| Virtualisation | Cluster Proxmox VE de 2 nœuds au siège : ERP, fichiers, Active Directory, messagerie |
| Accès distant | Boîtier VPN SSL en DMZ, 11 utilisateurs nomades, MFA non activé partout |
| Pare-feu | Un seul pare-feu périmétrique au siège, aucun à Lyon |
| Réseau interne | Réseau à plat au siège : les postes voient l'interface de gestion Proxmox |

## L'incident (Module 1)

Un compte VPN sans MFA est utilisé depuis une adresse inconnue. L'attaquant rebondit sur plusieurs postes, atteint l'interface de gestion Proxmox, puis l'agence de Lyon par la liaison MPLS.

## La transformation, module par module

| Module | Faiblesse traitée | Réponse |
|---|---|---|
| M3 | VPN vérifié une seule fois, sans MFA | Keycloak (MFA) + NetBird (accès par application, refus par défaut) |
| M4 | Liaison MPLS « de confiance » | Overlay SD-WAN VyOS, chemin choisi par politique BGP |
| M5 | Réseau à plat, Lyon sans pare-feu, web non inspecté | OPNsense + Suricata (segmentation, IDS), mitmproxy (SWG) |
| M6 | Partage de fichiers non recensé | Analyse CASB |
| M7 | Briques isolées | Architecture unifiée et politique d'accès rédigée |
