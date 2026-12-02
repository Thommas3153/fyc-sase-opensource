# Module 6 : CASB (module théorique)

Il n'existe pas aujourd'hui de CASB open source assez complet pour construire un TP réaliste. Ce module est donc traité par l'analyse, et ce choix est expliqué aux apprenants plutôt que contourné.

## Les quatre fonctions d'un CASB

| Fonction | Question à laquelle elle répond |
|---|---|
| Visibilité | Quels services cloud sont utilisés, par qui, avec quel volume ? |
| Conformité | Ces services respectent-ils nos obligations (RGPD, localisation des données) ? |
| Protection des données | Quelles données sortent vers ces services, et faut-il les bloquer ou les chiffrer ? |
| Protection contre les menaces | Un compte cloud se comporte-t-il de façon anormale ? |

## Ce que l'on peut faire avec les outils du cours

Ce n'est pas un CASB, mais une partie de la visibilité est déjà accessible :

- les journaux du SWG (lab M5) montrent les services cloud consultés par chaque poste ;
- la liste `domaines-bloques.txt` du SWG permet d'interdire un service non validé ;
- les journaux NetBird et Keycloak (lab M3) montrent qui s'est connecté, quand et depuis quel appareil.

## Exercice : grille d'analyse

Complétez [`grille-analyse-casb.md`](grille-analyse-casb.md) pour deux solutions CASB du marché, à partir de leur documentation publique, puis concluez : laquelle conviendrait à SRC Corp, et pourquoi ?
