# Tests étape 4 : réserve d'énergie occulte

À faire après `TESTS_PHASE1.md`, `TESTS_PHASE2.md` et `TESTS_PHASE3.md`.

Statut : **vérifié à la relecture uniquement**, jamais lancé dans Garry's Mod.

## Préparation
- Copier à nouveau `gamemodes/jjkrp/` dans `garrysmod/gamemodes/`.
- Lancer en mode `jjkrp`. Il faut être superadmin pour les commandes de test (c'est le cas de l'hôte d'une partie locale).
- Les commandes se tapent dans la console du jeu (touche `²` ou `~`).

## Checklist
1. [ ] Console serveur : `migration v3 appliquée` au premier lancement, puis `schéma à jour (v3)`.
2. [ ] Console serveur : `3 module(s) chargé(s)` (character, energy, example), aucune erreur rouge.
3. [ ] Avec un personnage, une barre bleue « Énergie occulte : 100 / 100 » s'affiche en bas à gauche, sous le nom.
4. [ ] Sans personnage (formulaire ouvert), la barre ne s'affiche pas.
5. [ ] `jjkrp_energy_use 30` -> la barre passe à 70 et le chat confirme.
6. [ ] Pendant 3 secondes rien ne remonte, puis la barre remonte d'environ 2 points par seconde jusqu'à 100.
7. [ ] `jjkrp_energy_use 500` -> refusé (« Énergie insuffisante »), la barre ne bouge pas.
8. [ ] `jjkrp_energy_use -10` et `jjkrp_energy_use abc` -> refusés, la barre ne bouge pas.
9. [ ] `jjkrp_energy_setmax 200` puis attendre -> la barre monte jusqu'à 200.
10. [ ] `jjkrp_energy_set 50`, puis déconnexion / reconnexion immédiate -> la barre revient autour de 50 (et non 200).
11. [ ] Redémarrage du serveur -> le maximum est toujours 200.
12. [ ] Mort puis réapparition -> la réserve est conservée, pas de régénération pendant la mort.
13. [ ] La barre ne recouvre ni le nom du personnage ni la vie. Si ça se chevauche, dis-moi ta résolution d'écran.
14. [ ] (À 2 joueurs) Un joueur non superadmin tape `jjkrp_energy_set 100` -> rien ne se passe.
15. [ ] (À 2 joueurs) Chaque joueur voit uniquement sa propre barre, avec sa propre valeur.

## Réseau (points en attente depuis la Phase 1)
16. [ ] Console client : `lua_run_cl for i = 1, 10 do JJKRP.Net.Start("energy_request") net.SendToServer() end` (nécessite `sv_allowcslua 1`) -> la console serveur affiche `limite de fréquence dépassée : jjkrp_energy_request`.

## Remise à zéro
Console serveur : `lua_run sql.Query("UPDATE jjkrp_characters SET energy = 100, energy_max = 100")` puis reconnexion.

## À me renvoyer
Les lignes rouges de la console (serveur et client) et le numéro des points qui échouent.
