# JJK RP — Cahier des charges officiel
Version 0.2 — base de conception

## Objectif
Développer un gamemode RP multijoueur personnalisé pour Garry's Mod, stable, persistant et extensible, sans utiliser DarkRP comme base.

## Direction générale
- Univers mixte : inspiration Jujutsu Kaisen et créations originales.
- Combat hybride : corps-à-corps, techniques occultes et stratégie.
- Acquisition des techniques innées hybride : clan/famille, attribution aléatoire encadrée et événements.
- Progression moyenne et équilibrée.
- Mort mixte : blessures, coma et récupération ; mort définitive réservée à des circonstances contrôlées.
- Plusieurs cartes indépendantes avec transitions conservant les données du personnage.

## Systèmes requis
1. Personnages : création, identité, apparence, histoire, sélection et sauvegarde.
2. Clans et familles : affiliations, héritage et attribution.
3. Énergie occulte : réserve, consommation, régénération.
4. Techniques : innées, apprises, maîtrise et capacités avancées.
5. Combat : mêlée, techniques, enchaînements, défense et délais de récupération.
6. Progression : expérience, entraînement, maîtrise, grades, examens et récompenses.
7. RP et missions : écoles, organisations, missions et événements.
8. PNJ et fléaux : comportements et rencontres.
9. Inventaire et économie : objets, récompenses et échanges.
10. Interface : HUD, menus et création de personnage.
11. Administration : permissions, journaux et modération.
12. Persistance : sauvegardes fiables, migrations et évolution possible vers MySQL.

## Première version jouable
Créer et sauvegarder un personnage, utiliser l'énergie occulte et une technique de base, combattre, effectuer une mission simple et progresser. Tester ces fonctions en multijoueur.

## Qualité et sécurité
- Le serveur valide les actions critiques : dégâts, ressources, récompenses, inventaire et progression.
- Contrôler les messages réseau, paramètres, permissions et fréquences.
- Journaliser les erreurs et fiabiliser les sauvegardes.
- Séparer les systèmes en modules cohérents.
- Tester les performances en multijoueur.
- Ne déclarer aucune fonction terminée sans test documenté.

## Cartes et ressources
Cartes anime stylisées : école, ville, zones de mission, espaces naturels et cartes spéciales. Conserver les sources éditables et préserver les données lors des transitions.

Les ressources seront originales ou existantes avec licences et autorisations vérifiées. La présence sur le Workshop ne garantit pas un droit de réutilisation. Tenir un inventaire des auteurs, licences et sources. Vérifier les droits liés à JJK avant diffusion ou exploitation commerciale.

## Acceptation
Toute fonctionnalité doit avoir des tests adaptés, des limites connues documentées et, lorsque pertinent, une validation multijoueur.
