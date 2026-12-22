-- JJK RP : énergie occulte (partagé)
-- Le serveur est la seule autorité : le client ne fait qu'afficher la valeur reçue.
--
-- API serveur (sv_energy.lua) :
--   JJKRP.Energy.Get(ply)            -> réserve actuelle (nombre)
--   JJKRP.Energy.GetMax(ply)         -> réserve maximale
--   JJKRP.Energy.Has(ply, n)         -> true si le joueur a au moins n
--   JJKRP.Energy.Consume(ply, n)     -> true si n a été dépensé, false sinon (rien n'est retiré)
--   JJKRP.Energy.Add(ply, n)         -> ajoute n (plafonné au maximum)
--   JJKRP.Energy.Set(ply, n)         -> fixe la réserve
--   JJKRP.Energy.SetMax(ply, n)      -> fixe le maximum
--   JJKRP.Energy.Save(ply)           -> écrit en base
-- API client (cl_energy.lua) : JJKRP.Energy.Get() / GetMax() pour le joueur local.

JJKRP.Energy = JJKRP.Energy or {}

JJKRP.Energy.MAX_LIMIT = 10000 -- plafond technique du maximum (tient sur 16 bits)
