# Tests Phase 1 — Socle technique

Statut : **vérifié statiquement uniquement**. Aucune case de la roadmap n'est cochée avant ces tests.

## Démarrage
- [ ] Copier `gamemodes/jjkrp/` dans `garrysmod/gamemodes/`.
- [ ] Lancer un serveur avec `+gamemode jjkrp` (ou le choisir dans le menu).
- [ ] Console serveur : `JJK RP v0.1.0 chargé (serveur)` et `1 module(s) chargé(s)`.
- [ ] Console client : `JJK RP v0.1.0 chargé (client)`.
- [ ] Aucune erreur Lua rouge.

## Configuration et logs
- [ ] `lua_run JJKRP.Config.Set("Debug", true)` puis `lua_run JJKRP.Loader.LoadModule("example")` : le message DEBUG apparaît.
- [ ] `lua_run JJKRP.Config.Set("Debug", "oui")` : refusé (type invalide).

## Base de données
- [ ] Premier démarrage : `migration v1 appliquée`.
- [ ] Redémarrage : `schéma à jour (v1)` (pas de double migration).
- [ ] `lua_run PrintTable(sql.Query("SELECT * FROM jjkrp_schema"))` : une seule ligne `1`.

## Réseau (à tester quand le premier vrai message existera)
- [ ] Message valide accepté.
- [ ] Spam au-delà de `rate` : avertissement dans la console, message ignoré.
- [ ] Permission refusée : avertissement, aucun effet.

## Multijoueur
- [ ] Deux joueurs connectés, aucune erreur ; déconnexion propre.
