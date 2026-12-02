# Lab M4 : SD-WAN entre Paris et Lyon avec VyOS

Remplacer la liaison MPLS « de confiance » de SRC Corp par un overlay piloté par politique : deux tunnels VXLAN (fibre et 4G de secours), une session BGP dans chacun, et une politique qui préfère la fibre et bascule seule sur la 4G en cas de panne.

![Overlay et underlay](../../schemas/sdwan_overlay_underlay.png)

## Topologie

```
             vmbr41                      vmbr42
 edge-paris ───────── wan-sim (Internet) ───────── edge-lyon
  AS 65001   203.0.113.0/24        198.51.100.0/24   AS 65002
     │  └──────────────── vmbr43 : 4G de secours ───────┘  │
     │                     192.0.2.0/30                     │
  vmbr44 LAN Paris 10.10.0.0/16            vmbr45 LAN Lyon 10.20.0.0/16
     │                                                       │
 client-paris 10.10.0.10                         client-lyon 10.20.0.10

 Overlay : vxlan100 (VNI 100, via fibre) 172.16.100.0/24
           vxlan200 (VNI 200, via 4G)    172.16.200.0/24
```

Adresses détaillées : [`docs/plan-adressage.md`](../../docs/plan-adressage.md).

## Fichiers

| Chemin | Rôle |
|---|---|
| [`configs/wan-sim.vyos`](configs/wan-sim.vyos) | Routeur qui simule Internet entre les deux sites |
| [`configs/edge-paris.vyos`](configs/edge-paris.vyos) | Configuration de référence du siège (AS 65001) |
| [`configs/edge-lyon.vyos`](configs/edge-lyon.vyos) | Configuration de référence de l'agence (AS 65002) |
| [`clients/`](clients) | Configuration réseau des deux VM clientes (netplan) |
| [`bonus-chiffrement/`](bonus-chiffrement) | Bonus : chiffrer l'overlay fibre avec WireGuard (MTU 1390) |
| [`captures/`](captures) | Emplacement et méthode des captures Wireshark |

## Mise en place

1. Créer les bridges vmbr41 à vmbr45 sur Proxmox (voir [`docs/prerequis-lab.md`](../../docs/prerequis-lab.md)).
2. Créer 3 VM VyOS (1 vCPU, 512 Mo à 1 Go de RAM) : wan-sim (eth0 sur vmbr41, eth1 sur vmbr42), edge-paris (vmbr41, vmbr44, vmbr43), edge-lyon (vmbr42, vmbr45, vmbr43). L'ordre des cartes réseau donne eth0, eth1, eth2.
3. Installer VyOS (`install image`), redémarrer, puis sur chaque routeur : `configure`, coller le fichier correspondant, `commit`, `save`.
4. Créer les deux clients Ubuntu et appliquer leur fichier netplan.

Pendant le TP, construisez la configuration étape par étape : interfaces, puis VXLAN, puis BGP, puis politique. Les fichiers `configs/` servent de référence pour vérifier votre travail.

## Vérifications

| Où | Commande | Résultat attendu |
|---|---|---|
| edge-paris | `ping 198.51.100.1` | L'underlay fibre répond |
| edge-paris | `ping 172.16.100.2` et `ping 172.16.200.2` | Les deux overlays répondent |
| edge-paris | `show ip bgp summary` | 2 voisins établis, 1 préfixe reçu par chacun |
| edge-paris | `show ip bgp 10.20.0.0/16` | 2 chemins, celui via 172.16.100.2 est le meilleur (local-pref 200) |
| client-paris | `ping 10.20.0.10` | Réponse de client-lyon |
| client-paris | `ping -M do -s 1422 10.20.0.10` | Passe (1422 + 28 = 1450) |
| client-paris | `ping -M do -s 1423 10.20.0.10` | Échoue : MTU de l'overlay dépassée |

## Test de bascule

1. Lancer `ping 10.20.0.10` depuis client-paris et le laisser tourner.
2. Sur wan-sim : `configure`, `set interfaces ethernet eth1 disable`, `commit`.
3. Après une dizaine de secondes (holdtime BGP de 9 s), le ping reprend par la 4G. `show ip bgp 10.20.0.0/16` sur edge-paris ne montre plus que le chemin via 172.16.200.2.
4. Rétablir : `delete interfaces ethernet eth1 disable`, `commit`. Le trafic repasse par la fibre.

## Points d'attention

- **Port VXLAN** : VyOS utilise 8472 par défaut, on fixe 4789 des deux côtés.
- **MTU** : 1450 sur les interfaces VXLAN (1500 moins 50 octets d'en-têtes).
- **Chiffrement** : VXLAN ne chiffre rien. Sur un vrai lien Internet, il faut le bonus WireGuard ou IPsec.
- **Syntaxe** : à partir de VyOS 1.4, l'AS local se déclare avec `set protocols bgp system-as`.
