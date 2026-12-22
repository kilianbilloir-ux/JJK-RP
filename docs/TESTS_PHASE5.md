# Tests étape 5 : grades et capacités

À exécuter après les tests des phases précédentes. Cette checklist décrit des vérifications à faire dans Garry's Mod ; la relecture du code ne constitue pas une validation en jeu.

## Préparation
- Déployer `gamemodes/jjkrp/` sur un serveur de test et démarrer pour appliquer les migrations jusqu'à v4.
- Utiliser un compte superadmin. La commande temporaire `jjkrp_grade_set <id joueur> <gradeId>` prend l'identifiant numérique visible avec `status`.

## Checklist
1. [ ] Au premier démarrage, le journal indique `migration v4 appliquée`, puis `schéma à jour (v4)` aux démarrages suivants.
2. [ ] Créer un personnage : il commence au Grade 4, avec 450 PV maximum/courants et énergie 600/600.
3. [ ] Le HUD affiche le grade du joueur local près de sa barre d'énergie ; le grade des autres joueurs n'est pas exposé comme une information de HUD.
4. [ ] `jjkrp_grade_set <id> grade_3` : le grade est appliqué sans délai, PV maximum 600 et énergie maximum 800.
5. [ ] Vérifier aussi les grades `grade_2`, `grade_1` et `grade_special` (PV/énergie maximum : 800/1100, 1050/1500 et 1400/2000).
6. [ ] Tester une rétrogradation lorsque la santé ou l'énergie dépasse le nouveau plafond : les réserves sont plafonnées et l'état reste cohérent.
7. [ ] Un grade inconnu ou un joueur cible invalide ne modifie rien ; la commande par un joueur non-superadmin est refusée.
8. [ ] Après une déconnexion/reconnexion, le grade est conservé et les maxima correspondent au grade enregistré.
9. [ ] Après une mort/réapparition, le joueur retrouve la santé maximale associée à son grade.
10. [ ] Une base antérieure conserve ses personnages ; après migration, un grade absent/inconnu retombe sur Grade 4.
11. [ ] Vérifier les consoles serveur/client pour l'absence d'erreurs Lua et le bon fonctionnement de la régénération d'énergie.

## Valeurs configurées (modifiables dans `core/sh_config.lua`)

| Grade | Identifiant de test | PV max | Énergie max |
|---|---|---:|---:|
| Grade 4 | `grade_4` | 450 | 600 |
| Grade 3 | `grade_3` | 600 | 800 |
| Grade 2 | `grade_2` | 800 | 1 100 |
| Grade 1 | `grade_1` | 1 050 | 1 500 |
| Grade spécial | `grade_special` | 1 400 | 2 000 |
