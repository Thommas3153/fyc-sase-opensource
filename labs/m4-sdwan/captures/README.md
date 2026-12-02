# Captures Wireshark du lab M4

Ce dossier accueille les captures faites pendant le TP. Elles servent à la correction (analyse de l'encapsulation VXLAN).

## Fichiers attendus

| Fichier | Comment l'obtenir |
|---|---|
| `vxlan-ping.pcap` | Sur edge-paris, pendant un ping de client-paris vers client-lyon |
| `vxlan-bascule-4g.pcap` | Même capture sur eth2, pendant la coupure de la fibre |

## Commande de capture (sur edge-paris)

```
sudo tcpdump -i eth0 -w /tmp/vxlan-ping.pcap udp port 4789
```

Arrêter avec Ctrl+C, récupérer le fichier avec `scp`, puis l'ouvrir dans Wireshark. Si Wireshark n'affiche pas le détail VXLAN : clic droit sur le paquet, « Decode As », UDP 4789, VXLAN.

## Ce qu'il faut retrouver dans la capture

1. En-tête IP externe : 203.0.113.1 vers 198.51.100.1
2. En-tête UDP : port de destination 4789
3. En-tête VXLAN : VNI 100
4. Trame d'origine : 10.10.0.10 vers 10.20.0.10, ICMP
