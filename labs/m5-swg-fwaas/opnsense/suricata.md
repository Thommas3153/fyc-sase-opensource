# Lab M5 : IDS/IPS Suricata intégré à OPNsense

## 1. Préparer les interfaces

Interfaces, Settings : cocher **Disable hardware CRC**, **Disable hardware TSO** et **Disable hardware LRO**, puis appliquer. Sans ça, le mode IPS peut perdre des paquets.

## 2. Activer Suricata (Services, Intrusion Detection, Administration)

| Paramètre | Valeur |
|---|---|
| Enabled | Coché |
| IPS mode | Coché (pour bloquer, pas seulement alerter) |
| Pattern matcher | Hyperscan si le processeur le permet, sinon Aho-Corasick |
| Interfaces | WAN et LAN_POSTES |
| Home networks | 10.10.0.0/16 |

## 3. Télécharger les règles (onglet Download)

Sélectionner les jeux **ET open** (emerging-*), puis **Download & Update Rules**. Dans l'onglet Policy, créer une politique qui passe les règles de votre choix en action « Drop » pour tester le mode IPS.

## 4. Déclencher une alerte de test

Depuis le poste, à travers le SWG :

```
curl -x http://10.10.20.30:8080 http://testmynids.org/uid/index.html
```

La page renvoie une ligne qui ressemble à la sortie de la commande `id` pour root. Suricata la reconnaît : l'onglet **Alerts** affiche l'alerte « GPL ATTACK_RESPONSE id check returned root » (SID 2100498).

## 5. Récupérer les journaux

Les alertes sont dans `/var/log/suricata/eve.json` sur OPNsense (format JSON, une ligne par événement). Copier un extrait contenant l'alerte de test dans [`../exports/`](../exports) sous le nom `suricata-alerte-test.json`.
