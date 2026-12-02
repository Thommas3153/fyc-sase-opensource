# Plan d'adressage des labs

## Lab M3 : ZTNA

| Machine | Adresse | Remarque |
|---|---|---|
| idp | IP publique, `keycloak.<domaine>` | Keycloak, PostgreSQL, Caddy |
| netbird | IP publique, `netbird.<domaine>` | Serveur NetBird |
| app-rh | Adresse LAN quelconque + IP NetBird `100.x.y.z` | Groupe NetBird `srv-rh` |
| Postes alice et bob | Adresse quelconque + IP NetBird | Groupes `rh` et `compta` |

## Lab M4 : SD-WAN

| Bridge Proxmox | Réseau | Rôle |
|---|---|---|
| vmbr41 | 203.0.113.0/24 | Underlay fibre côté Paris |
| vmbr42 | 198.51.100.0/24 | Underlay fibre côté Lyon |
| vmbr43 | 192.0.2.0/30 | Underlay 4G de secours (lien direct) |
| vmbr44 | 10.10.0.0/16 | LAN Paris |
| vmbr45 | 10.20.0.0/16 | LAN Lyon |

| Machine | Interface | Adresse |
|---|---|---|
| wan-sim | eth0 / eth1 | 203.0.113.254/24 / 198.51.100.254/24 |
| edge-paris (AS 65001) | eth0 / eth1 / eth2 | 203.0.113.1/24 / 10.10.0.1/16 / 192.0.2.1/30 |
| edge-lyon (AS 65002) | eth0 / eth1 / eth2 | 198.51.100.1/24 / 10.20.0.1/16 / 192.0.2.2/30 |
| edge-paris | vxlan100 / vxlan200 | 172.16.100.1/24 / 172.16.200.1/24 |
| edge-lyon | vxlan100 / vxlan200 | 172.16.100.2/24 / 172.16.200.2/24 |
| client-paris | eth0 | 10.10.0.10/16, passerelle 10.10.0.1 |
| client-lyon | eth0 | 10.20.0.10/16, passerelle 10.20.0.1 |

## Lab M5 : SWG + FWaaS

| Bridge Proxmox | Réseau | Rôle |
|---|---|---|
| vmbr0 | Réseau de la salle (DHCP) | WAN d'OPNsense |
| vmbr51 | 10.10.10.0/24 | Postes du siège |
| vmbr52 | 10.10.20.0/24 | Serveurs du siège |

| Machine | Adresse | Rôle |
|---|---|---|
| opnsense | WAN DHCP, LAN_POSTES 10.10.10.1, LAN_SERVEURS 10.10.20.1 | FWaaS + Suricata |
| swg | 10.10.20.30 | mitmproxy, port 8080 |
| srv-intranet | 10.10.20.10 | Intranet (nginx) |
| srv-ad | 10.10.20.5 | Contrôleur de domaine (facultatif) |
| poste | 10.10.10.50 | Poste de test |
| Gestion Proxmox simulée | 10.10.20.2 | Doit rester inaccessible depuis les postes |
| Poste admin | 10.10.20.100 | Seul poste autorisé à administrer OPNsense |
