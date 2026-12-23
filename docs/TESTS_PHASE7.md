# Tests Phase 7 : recharges à l'écran et techniques par classe

Prérequis : superadmin, personnage chargé, un bot ou PNJ à proximité (`bot` dans la console).

## Recharges à l'écran
- [ ] `jjkrp_tech frappe` sur une cible : une barre bleue de 3 s apparaît en bas à droite.
- [ ] `jjkrp_tech renforcement` : une seconde barre de 15 s s'empile au-dessus.
- [ ] Mourir pendant une recharge : toutes les barres disparaissent.
- [ ] Frappe dans le vide : énergie rendue, aucune barre.

## Techniques par classe
- [ ] En Classe 4 : `jjkrp_tech_list` affiche `onde` avec `[verrouillé : Classe 2]`.
- [ ] En Classe 4 : `jjkrp_tech onde` → message rouge « nécessite Classe 2 ou plus », énergie inchangée.
- [ ] `jjkrp_grade_set <id> grade_2` puis `jjkrp_tech onde` près d'un bot : dégâts + recul, 150 énergie dépensée, barre de 20 s.
- [ ] En Classe 1 ou supérieure : `onde` fonctionne aussi.
- [ ] `onde` sans personne autour : énergie rendue, pas de recharge.
- [ ] Repasser en `grade_4` : `onde` redevient verrouillée.
- [ ] Aucune erreur Lua en console serveur ni client.
