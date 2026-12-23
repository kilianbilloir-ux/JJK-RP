# Tests Phase 6 : techniques occultes

Prérequis : personnage chargé, énergie visible dans le HUD.

| # | Action | Résultat attendu |
|---|--------|------------------|
| 1 | `jjkrp_tech_list` dans la console | Affiche `renforcement` (80, 15 s) et `frappe` (40, 3 s) |
| 2 | `bind g "jjkrp_tech frappe"` puis G face à un joueur/PNJ | Cible touchée, 40 énergie retirées |
| 3 | G dans le vide | Rien ne se passe, aucune énergie perdue |
| 4 | G deux fois en moins de 3 s | Message « recharge » en rouge |
| 5 | `jjkrp_energy_set 10` puis G | Message « énergie insuffisante » |
| 6 | `jjkrp_tech renforcement` | Vitesse augmentée 6 s, puis retour normal |
| 7 | Mourir pendant le renforcement | Vitesse normale au respawn |
| 8 | `jjkrp_tech inexistant` | Message « Technique inconnue » |
| 9 | Après une technique | Régénération reprend après 3 s |
