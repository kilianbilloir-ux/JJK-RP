# Architecture technique

## Environnement
- Jeu : Garry's Mod.
- Langage : GLua.
- Gamemode personnalisé : `gamemodes/jjkrp/`.
- Persistance initiale : SQLite, avec couche d'accès isolée pour faciliter une migration MySQL.
- Réseau : messages déclarés et validés côté serveur.

## Modules logiques
- Core : configuration, utilitaires, permissions, logs et gestion des erreurs.
- Characters : identité, création, sélection et cycle de vie.
- Gameplay : clans, énergie, techniques, combat et progression.
- World : missions, PNJ, fléaux et événements.
- Persistence : schéma, requêtes, migrations et sauvegardes.
- Interface : HUD, menus et affichage client.
- Admin : commandes, permissions et modération.

## Autorité serveur
Le serveur est l'autorité sur les personnages, ressources, dégâts, récompenses, inventaire, progression et transitions. Le client transmet des intentions ; il ne décide pas du résultat. Chaque message réseau doit contrôler l'identité, les paramètres, les permissions, le contexte et la fréquence.

## Persistance
Prévoir identifiants stables, validation des données, migrations versionnées, sauvegardes et gestion des erreurs. Ne jamais enregistrer des données client non validées.

## Conventions
- Une responsabilité claire par module.
- Éviter les dépendances circulaires et la duplication.
- Préfixer les identifiants réseau avec le nom du projet.
- Documenter les interfaces publiques et événements.
- Toute modification de schéma inclut une migration.

## Tests
Tester fonctions, limites, permissions, messages réseau, sauvegardes/rechargements et scénarios multijoueurs. Distinguer tests automatisés et tests manuels dans Garry's Mod.
