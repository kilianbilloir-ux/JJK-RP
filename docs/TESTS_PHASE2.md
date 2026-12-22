# Tests Phase 2 minimale : personnage

À faire après les tests de `TESTS_PHASE1.md`.

## Préparation
- Copier à nouveau `gamemodes/jjkrp/` dans `garrysmod/gamemodes/`.
- Lancer en mode `jjkrp` (serveur local ou dédié).

## Checklist
1. [ ] Console serveur : `migration v2 appliquée` (premier lancement) puis `schéma à jour (v2)` les fois suivantes.
2. [ ] Console : `module chargé : character`, aucune erreur rouge.
3. [ ] À la première connexion, le formulaire « Création de personnage » s'ouvre.
4. [ ] Nom trop court (`ab`) -> message d'erreur, rien n'est envoyé.
5. [ ] Nom avec chiffres (`Yuji42`) -> refusé.
6. [ ] Nom avec accents (`Gojō Satoru`, `Itadori Yūji`) -> accepté.
7. [ ] Nom valide -> formulaire fermé, message `[JJK RP] Personnage créé : ...` dans le chat.
8. [ ] Le nom s'affiche en bas à gauche de l'écran.
9. [ ] Déconnexion / reconnexion -> le formulaire NE s'ouvre PAS, le nom est retrouvé.
10. [ ] Changement de map / redémarrage serveur -> le perso est toujours là.
11. [ ] (À 2 joueurs) Le nom apparaît au-dessus de l'autre joueur quand on le regarde de près.
12. [ ] (À 2 joueurs) Le second joueur ne peut pas prendre le même nom -> « Ce nom est déjà pris. »

## Remise à zéro (si besoin pour retester)
Dans la console serveur : `lua_run sql.Query("DELETE FROM jjkrp_characters")` puis reconnexion.

## À me renvoyer
Les lignes rouges de la console (serveur et client) et le numéro des points qui échouent.
