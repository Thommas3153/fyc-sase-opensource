# SASE Open Source : fichiers des travaux pratiques

Dépôt des ressources techniques du cours **« SASE Open Source »** (15 h, 7 modules), réalisé dans le cadre du projet FYC 2026-2027 de l'ESGI Lyon, Mastère Systèmes, Réseaux et Cloud.

Tout le cours suit une entreprise fictive, **SRC Corp** (50 salariés, un siège à Paris, une agence à Lyon, un cluster Proxmox). Module après module, on remplace son modèle « pare-feu + VPN » par une architecture SASE construite uniquement avec des outils open source.

Équipe : BEKALE Haymard (chef de projet), DA COSTA Thomas, GIRONA Romain.

## Contenu du dépôt

```
fyc-sase-opensource/
├── docs/                      Plan du cours, fil rouge, prérequis, adressage, bibliographie
├── schemas/                   Schémas du cours (PNG) et leurs sources (SVG)
├── labs/
│   ├── m3-ztna/               Keycloak + NetBird : identité, MFA, accès par politique, posture
│   ├── m4-sdwan/              VyOS : VXLAN + BGP entre Paris et Lyon, politique de chemin
│   ├── m5-swg-fwaas/          OPNsense + Suricata (FWaaS) et mitmproxy avec CA interne (SWG)
│   └── m7-integrateur/        Assemblage complet et tests de bout en bout
└── ressources/
    └── m6-casb/               Module théorique : grille d'analyse des solutions CASB
```

## Les modules du cours

| Module | Sujet | Durée | Lab dans ce dépôt |
|---|---|---|---|
| M1 | Genèse du SASE | 1 h | Non (cours et cas pratique) |
| M2 | Architecture SASE, les 5 piliers | 2 h | Non (cours et cas pratique) |
| M3 | ZTNA : identité et accès granulaire | 3 h | [`labs/m3-ztna`](labs/m3-ztna) |
| M4 | SD-WAN : interconnexion multi-site | 2 h 30 | [`labs/m4-sdwan`](labs/m4-sdwan) |
| M5 | SWG + FWaaS : inspection et filtrage | 2 h 30 | [`labs/m5-swg-fwaas`](labs/m5-swg-fwaas) |
| M6 | CASB : gouvernance cloud | 1 h 30 | [`ressources/m6-casb`](ressources/m6-casb) (théorique) |
| M7 | Cas pratique fil rouge, architecture SASE unifiée | 2 h | [`labs/m7-integrateur`](labs/m7-integrateur) |

## Avant de commencer

1. Lire [`docs/prerequis-lab.md`](docs/prerequis-lab.md) : ressources Proxmox, images à télécharger, noms DNS.
2. Garder [`docs/plan-adressage.md`](docs/plan-adressage.md) ouvert pendant les TP.
3. Récupérer le dépôt :

```bash
git clone https://github.com/Thommas3153/fyc-sase-opensource.git
cd fyc-sase-opensource
```

## Licence

Les scripts et fichiers de configuration sont publiés sous licence MIT (voir [`LICENSE`](LICENSE)). Les textes et schémas sont publiés sous licence Creative Commons CC BY-SA 4.0.
