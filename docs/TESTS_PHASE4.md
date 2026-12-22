# Tests étape 4 : réserve d'énergie occulte

À faire après `TESTS_PHASE1.md`, `TESTS_PHASE2.md` et `TESTS_PHASE3.md`.

Statut : **vérifié à la relecture uniquement**, jamais lancé dans Garry's Mod. Depuis la phase 5, l'énergie maximale est définie par le grade (grade 4 : 600).

## Préparation
- Copier à nouveau `gamemodes/jjkrp/` dans `garrysmod/gamemodes/`.
- Lancer en mode `jjkrp`. Il faut être superadmin pour les commandes de test.
- Les commandes se tapent dans la console du jeu (touche `²` ou `~`).

## Checklist
1. [ ] Console serveur : `migration v3 appliquée` au premier lancement, puis `schéma à jour (v3)`.
2. [ ] Console serveur : modules character, energy, example et grade chargés, aucune erreur rouge.
3. [ ] Avec un nouveau personnage grade 4, la barre affiche `600 / 600` sous le nom et le grade personnel est visible.
4. [ ] Sans personnage (formulaire ouvert), la barre ne s'affiche pas.
5. [ ] `jjkrp_energy_use 30` -> la barre passe à 570 et le chat confirme.
6. [ ] Pendant le délai de régénération rien ne remonte, puis l'énergie remonte au rythme configuré jusqu'à 600.
7. [ ] `jjkrp_energy_use 700` -> refusé (« Énergie insuffisante »), la barre ne bouge pas.
8. [ ] `jjkrp_energy_use -10` et `jjkrp_energy_use abc` -> refusés, la barre ne bouge pas.
9. [ ] `jjkrp_energy_set 50`, puis déconnexion / reconnexion immédiate -> la barre revient autour de 50, maximum 600.
10. [ ] Mort puis réapparition -> la réserve est conservée, pas de régénération pendant la mort.
11. [ ] La barre ne recouvre ni le nom du personnage ni la vie. Si ça se chevauche, noter la résolution d'écran.
12. [ ] (À 2 joueurs) Un joueur non superadmin tape `jjkrp_energy_set 100` -> la commande ne modifie rien.
13. [ ] (À 2 joueurs) Chaque joueur voit uniquement sa propre barre, avec sa propre valeur.
14. [ ] Réseau : envoi répété de `energy_request` par un client -> la console serveur signale le dépassement de fréquence.

## Remarque
Le maximum n'est plus fixé à 100 et ne doit pas être modifié indépendamment du grade : le grade 4 fournit 600, les grades supérieurs définissent leurs propres maxima. Pour tester le changement des maxima, utiliser `jjkrp_grade_set <id joueur> <gradeId>` et consulter `docs/TESTS_PHASE5.md`.

## À me renvoyer
Les lignes rouges de la console (serveur et client) et le numéro des points qui échouent.
