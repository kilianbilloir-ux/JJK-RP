# Tests étape 5 : classes et capacités

À exécuter après les tests des phases précédentes. Cette checklist décrit des vérifications à faire dans Garry's Mod ; la relecture du code ne constitue pas une validation en jeu.

> Note : les classes s'appellent « Classe X » à l'affichage, mais leurs identifiants internes restent `grade_*` (base de données et commande).

## Préparation
- Déployer `gamemodes/jjkrp/` sur un serveur de test et démarrer pour appliquer les migrations jusqu'à v5.
- Utiliser un compte superadmin. La commande temporaire `jjkrp_grade_set <id joueur> <identifiant>` prend l'identifiant numérique visible avec `status`.

## Checklist
1. [ ] Au premier démarrage, le journal indique les migrations appliquées, puis `schéma à jour (v5)` aux démarrages suivants.
2. [ ] Créer un personnage : il commence en Classe 4, avec 450 PV maximum/courants et énergie 600/600.
3. [ ] Le HUD affiche « Classe : … » pour le joueur local près de sa barre d'énergie ; la classe des autres joueurs n'est pas exposée comme une information de HUD.
4. [ ] `jjkrp_grade_set <id> grade_3` : la Classe 3 est appliquée sans délai, PV maximum 600 et énergie maximum 800.
5. [ ] Vérifier aussi toutes les autres classes et semi-classes (valeurs dans le tableau ci-dessous).
6. [ ] Tester une rétrogradation lorsque la santé ou l'énergie dépasse le nouveau plafond : les réserves sont plafonnées et l'état reste cohérent.
7. [ ] Une classe inconnue ou un joueur cible invalide ne modifie rien ; la commande par un joueur non-superadmin est refusée.
8. [ ] Après une déconnexion/reconnexion, la classe est conservée et les maxima correspondent à la classe enregistrée.
9. [ ] Après une mort/réapparition, le joueur retrouve la santé maximale associée à sa classe.
10. [ ] Une base antérieure conserve ses personnages ; après migration, une classe absente/inconnue retombe sur Classe 4.
11. [ ] Vérifier les consoles serveur/client pour l'absence d'erreurs Lua et le bon fonctionnement de la régénération d'énergie.

## Valeurs configurées (modifiables dans `core/sh_config.lua`)

| Classe | Identifiant de test | PV max | Énergie max |
|---|---|---:|---:|
| Classe 4 | `grade_4` | 450 | 600 |
| Classe 3 | `grade_3` | 600 | 800 |
| Classe 2 | `grade_2` | 800 | 1 100 |
| Semi classe 2 | `grade_2_demi` | 925 | 1 300 |
| Classe 1 | `grade_1` | 1 050 | 1 500 |
| Semi classe 1 | `grade_1_demi` | 1 225 | 1 750 |
| Classe spéciale | `grade_special` | 1 400 | 2 000 |
