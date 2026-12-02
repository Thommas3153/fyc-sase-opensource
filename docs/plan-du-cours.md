# Plan du cours

Cours de 15 h en ligne, découpé en 7 modules. Chaque module mêle texte, vidéo et exercices, et fait avancer la transformation de SRC Corp.

| Module | Durée | Objectifs | Activités |
|---|---|---|---|
| M1, Genèse du SASE | 1 h | Comprendre le modèle périmétrique, les limites du VPN et le cadre SASE (Gartner, 2019) | Cas pratique « l'incident chez SRC Corp », QCM |
| M2, Architecture SASE, les 5 piliers | 2 h | Connaître le rôle de ZTNA, SD-WAN, SWG, FWaaS et CASB, et leur articulation | Cas pratique « la réponse de SRC Corp », QCM |
| M3, ZTNA | 3 h | Déployer un accès Zero Trust avec Keycloak (OIDC, MFA) et NetBird (politiques, posture) | TP [`labs/m3-ztna`](../labs/m3-ztna), QCM |
| M4, SD-WAN | 2 h 30 | Relier deux sites avec VyOS, VXLAN et BGP, maîtriser la MTU | Quiz d'entrée, exercice MTU, TP [`labs/m4-sdwan`](../labs/m4-sdwan) |
| M5, SWG + FWaaS | 2 h 30 | Segmenter et filtrer avec OPNsense et Suricata, inspecter le web avec mitmproxy et une CA interne | TP [`labs/m5-swg-fwaas`](../labs/m5-swg-fwaas) |
| M6, CASB | 1 h 30 | Comprendre la gouvernance des usages cloud et le shadow IT | Étude comparative [`ressources/m6-casb`](../ressources/m6-casb) |
| M7, Cas pratique fil rouge | 2 h | Assembler toutes les briques et rédiger la politique d'accès de SRC Corp | TP [`labs/m7-integrateur`](../labs/m7-integrateur) |

Prérequis apprenants : bases Linux, adressage IP, routage (OSPF, BGP), notions de pare-feu et de VPN.
