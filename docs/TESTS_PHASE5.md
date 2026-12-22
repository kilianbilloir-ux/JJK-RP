# Tests étape 5 : grades et capacités

À faire après les tests des phases précédentes. Checklist à exécuter dans Garry's Mod ; aucune étape ci-dessous n'est réputée validée par la simple relecture.

## Préparation
- Mettre à jour `gamemodes/jjkrp/` sur un serveur de test et démarrer une fois pour appliquer la migration v3.
- Utiliser un compte superadmin pour la commande de test `jjkrp_grade_set <id joueur> <gradeId>` (ID de joueur visible par `status`).

## Checklist
1. [ ] Premier lancement : journal `migration v3 appliquée`, puis aux démarrages suivants `schéma à jour (v3)`.
2. [ ] Créer un personnage neuf : grade 4, santé maximale et courante à 450, énergie 600/600.
3. [ ] Le HUD personnel affiche `Grade : Grade 4` et l'énergie sous le nom, sans afficher le grade des autres.
4. [ ] `jjkrp_grade_set <id> grade_3` : santé max/courante appropriée (600) et maximum énergie 800 ; vérifier l'état énergie/regen.
5. [ ] Tester successivement `grade_2`, `grade_1`, `grade_special` : valeurs attendues 750/1000, 900/1200 et 1100/1500 (santé/énergie max).
6. [ ] Grade inconnu, cible non valide et commande par un non-superadmin : aucun changement.
7. [ ] Se déconnecter/reconnecter après changement : grade et maxima sont conservés.
8. [ ] Réapparition après mort : santé max/courante remise selon le grade.
9. [ ] Personnage existant avant migration : grade 4 et énergie/max 600, migration appliquée une seule fois.
10. [ ] Vérifier la console serveur/client : aucune erreur Lua ; confirmer que baisse d'énergie ne peut pas excéder le nouveau maximum après rétrogradation.

## Valeurs configurées (éditables dans `core/sh_config.lua`)
- Grade 4 : 450 PV / 600 énergie
- Grade 3 : 600 PV / 800 énergie
- Grade 2 : 750 PV / 1 000 énergie
- Grade 1 : 900 PV / 1 200 énergie
- Grade spécial : 1 100 PV / 1 500 énergie
