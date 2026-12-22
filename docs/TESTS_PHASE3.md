# Checklist de tests — spawn du personnage (Phase 3)

À réaliser après les tests de `TESTS_PHASE1.md` et `TESTS_PHASE2.md`, dans Garry's Mod (les contrôles statiques ne remplacent pas les tests en jeu).

## Préparation
- [ ] Déployer à nouveau `gamemodes/jjkrp/` dans `garrysmod/gamemodes/`.
- [ ] Vérifier que la carte comporte au moins un point `info_player_start` ou autre classe configurée dans `JJKRP.Config.SpawnClasses`.
- [ ] Lancer le serveur sur le gamemode `jjkrp`.

## Checklist
1. [ ] Un joueur sans personnage reste en spectateur, immobile et non solide ; aucune apparition jouable n'est permise.
2. [ ] Une demande de spawn manuelle avant création ne permet pas de jouer.
3. [ ] Après chargement d'un personnage existant, le joueur réapparaît et peut bouger.
4. [ ] Après création valide, le joueur apparaît immédiatement sur un point de spawn de la carte.
5. [ ] Le modèle est `models/player/group01/male_02.mdl` par défaut.
6. [ ] Un modèle configuré n'est utilisé que s'il figure dans `AllowedPlayerModels` et est valide.
7. [ ] Le joueur n'a que ses mains/aucune arme ni munition après le spawn.
8. [ ] À la mort, le joueur réapparaît avec le personnage, le modèle prévu et sans arme.
9. [ ] Une carte sans point parmi les classes configurées retombe sur le choix de spawn standard de Garry's Mod.
10. [ ] À deux joueurs, chacun apparaît à un point valide ; aucun ne peut contourner le contrôle en se suicidant ou en demandant un respawn.
11. [ ] Console serveur et client : aucune erreur Lua au chargement, à la création, au respawn ou au changement de carte.

## À remonter
Noter les numéros de contrôles échoués et joindre les erreurs serveur/client. Les tests en jeu restent à faire avant fusion.