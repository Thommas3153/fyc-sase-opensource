# Lab M3 : ZTNA avec Keycloak et NetBird

Remplacer le VPN de SRC Corp par un accès Zero Trust : Keycloak authentifie (mot de passe + OTP), NetBird décide qui peut joindre quoi, groupe par groupe, et vérifie la posture du poste.

![Architecture du lab](../../schemas/archi_tp_m3.png)

## Fichiers

| Chemin | Rôle |
|---|---|
| [`vm-idp/docker-compose.yml`](vm-idp/docker-compose.yml) | Keycloak 26 + PostgreSQL + Caddy (HTTPS Let's Encrypt automatique) |
| [`vm-idp/Caddyfile`](vm-idp/Caddyfile) | Reverse proxy HTTPS vers Keycloak |
| [`vm-idp/.env.example`](vm-idp/.env.example) | Variables à renseigner (domaine, mots de passe) |
| [`vm-app-rh/install-app-rh.sh`](vm-app-rh/install-app-rh.sh) | Intranet RH factice (nginx) + agent NetBird |

Le serveur NetBird s'installe avec le script officiel `getting-started.sh` (étape 3 ci-dessous).

## Déroulé

| Étape | Où | Action |
|---|---|---|
| 1 | VM idp | `cp .env.example .env`, renseigner, puis `docker compose up -d` |
| 2 | Console Keycloak | Realm `netbird`, action requise « Configure OTP » par défaut, groupes `rh` et `compta`, utilisateurs `alice` et `bob`, client scope `groups` |
| 3 | VM netbird | `curl -fsSL https://github.com/netbirdio/netbird/releases/latest/download/getting-started.sh \| bash` |
| 4 | Dashboard NetBird | Keycloak déclaré comme fournisseur d'identité, synchronisation des groupes JWT (`groups`) |
| 5 | VM app-rh | `sudo ./install-app-rh.sh https://netbird.<domaine> <SETUP_KEY>` (clé avec le groupe `srv-rh`) |
| 6 | Postes | `netbird up --management-url https://netbird.<domaine>` puis connexion Keycloak |
| 7 | Dashboard NetBird | Politique `rh` vers `srv-rh` en TCP 80, puis suppression de la politique Default |
| 8 | Dashboard NetBird | Posture check `poste-conforme` attachée à la politique |

## Résultat attendu

| Test | Attendu |
|---|---|
| alice vers app-rh, TCP 80 | Page « Intranet RH » |
| alice vers app-rh, TCP 22 | Refusé |
| bob vers app-rh, TCP 80 | Refusé |
| Posture rendue impossible | alice perd l'accès |

## Pour aller plus loin

- Ajouter une vérification de processus (antivirus) dans la posture.
- Enregistrer une passkey WebAuthn pour alice.
- Remplacer l'agent de app-rh par un routing peer qui publie tout le sous-réseau RH.
