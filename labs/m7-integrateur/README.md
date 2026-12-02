# Lab M7 : architecture SASE unifiée de SRC Corp

Dernier TP du cours : assembler les briques des labs précédents sur une même maquette, vérifier qu'elles fonctionnent ensemble, puis rédiger la politique de sécurité des accès de SRC Corp.

## Architecture cible

| Faiblesse de départ | Brique | Lab d'origine |
|---|---|---|
| VPN vérifié une seule fois, sans MFA | Keycloak (OIDC, MFA) + NetBird (politiques, posture) | [`m3-ztna`](../m3-ztna) |
| Liaison MPLS « de confiance » | VyOS : VXLAN + BGP, politique de chemin | [`m4-sdwan`](../m4-sdwan) |
| Réseau à plat, Lyon sans pare-feu | OPNsense + Suricata | [`m5-swg-fwaas`](../m5-swg-fwaas) |
| Navigation web sans contrôle | mitmproxy + CA interne | [`m5-swg-fwaas`](../m5-swg-fwaas) |
| Partage de fichiers non recensé | Blocage au SWG + analyse CASB | [`ressources/m6-casb`](../../ressources/m6-casb) |

## Ordre de déploiement

L'ordre compte : chaque brique s'appuie sur la précédente.

1. **Sites et interconnexion (M4)** : edge-paris et edge-lyon, overlay VXLAN, BGP. Vérifier que les deux LAN se joignent.
2. **Segmentation du siège (M5)** : OPNsense derrière edge-paris, LAN_POSTES et LAN_SERVEURS. Annoncer 10.10.10.0/24 et 10.10.20.0/24 dans BGP à la place de 10.10.0.0/16.
3. **Filtrage de Lyon (M5)** : appliquer les mêmes règles au trafic qui arrive de Lyon (règles sur l'interface d'OPNsense côté edge-paris).
4. **SWG (M5)** : CA installée sur les postes des deux sites, proxy obligatoire.
5. **Accès distant (M3)** : Keycloak et NetBird, avec un routing peer dans LAN_SERVEURS qui publie l'intranet aux nomades du groupe `rh`.

## Tests de bout en bout

| # | Scénario | Résultat attendu |
|---|---|---|
| 1 | Poste de Lyon vers l'intranet du siège | Autorisé, par la fibre |
| 2 | Coupure de la fibre pendant le test 1 | Bascule sur la 4G en moins de 10 s |
| 3 | Poste de Lyon vers la gestion Proxmox | Bloqué et journalisé par OPNsense |
| 4 | Poste du siège vers un site web, sans proxy | Bloqué |
| 5 | Poste du siège vers `example.net` via le SWG | Page de blocage SRC Corp (403) |
| 6 | alice en télétravail, via NetBird | Intranet RH accessible après mot de passe et OTP |
| 7 | bob en télétravail, via NetBird | Intranet RH refusé |
| 8 | Requête de test `testmynids.org` | Alerte Suricata SID 2100498 |
| 9 | Rejouer l'incident du Module 1 : compte nomade volé, sans OTP | Connexion refusée par Keycloak |

## Livrable

Compléter [`politique-acces-src-corp.md`](politique-acces-src-corp.md) : c'est la politique de sécurité des accès de SRC Corp, à rédiger à partir de ce que vous avez construit.
