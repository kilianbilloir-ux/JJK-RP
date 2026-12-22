-- JJK RP : énergie occulte (serveur)
-- État par joueur : ply.JJKRP_Energy = { charId, current, max, lastUse, dirty }
-- Chargé à l'événement JJKRP_CharacterLoaded, sauvegardé à la déconnexion,
-- à l'arrêt du serveur et à intervalle régulier.

local E = JJKRP.Energy
local TICK = 0.5 -- secondes entre deux passes de régénération

JJKRP.Net.Declare("energy_sync")

local function State(ply)
	return IsValid(ply) and ply.JJKRP_Energy or nil
end

local function ValidAmount(n)
	return isnumber(n) and n == n and n >= 0 and n ~= math.huge
end

-- Envoie la valeur au joueur concerné uniquement, et seulement si elle a changé.
local function Sync(ply, force)
	local s = State(ply)
	if not s then return end
	local cur = math.floor(s.current)
	if not force and s.sentCur == cur and s.sentMax == s.max then return end
	s.sentCur, s.sentMax = cur, s.max
	JJKRP.Net.Start("energy_sync")
	net.WriteUInt(cur, 16)
	net.WriteUInt(s.max, 16)
	net.Send(ply)
end

-- Lecture --------------------------------------------------------------

function E.Get(ply)
	local s = State(ply)
	return s and s.current or 0
end

function E.GetMax(ply)
	local s = State(ply)
	return s and s.max or 0
end

function E.Has(ply, amount)
	local s = State(ply)
	return s ~= nil and ValidAmount(amount) and s.current >= amount
end

-- Écriture -------------------------------------------------------------

function E.Set(ply, amount)
	local s = State(ply)
	if not s or not ValidAmount(amount) then return false end
	s.current = math.Clamp(amount, 0, s.max)
	s.dirty = true
	Sync(ply)
	return true
end

function E.Add(ply, amount)
	local s = State(ply)
	if not s or not ValidAmount(amount) then return false end
	return E.Set(ply, s.current + amount)
end

-- Dépense tout ou rien : si la réserve est insuffisante, rien n'est retiré.
function E.Consume(ply, amount)
	local s = State(ply)
	if not s or not ValidAmount(amount) or amount == 0 then return false end
	if s.current < amount then return false end
	s.current = s.current - amount
	s.lastUse = CurTime()
	s.dirty = true
	Sync(ply)
	return true
end

function E.SetMax(ply, amount)
	local s = State(ply)
	if not s or not ValidAmount(amount) then return false end
	s.max = math.Clamp(math.floor(amount), 1, E.MAX_LIMIT)
	s.current = math.min(s.current, s.max)
	s.dirty = true
	Sync(ply)
	return true
end

-- Persistance ----------------------------------------------------------

function E.Save(ply)
	local s = State(ply)
	if not s or not s.dirty then return true end
	local res = JJKRP.DB.Query(
		"UPDATE jjkrp_characters SET energy = ?, energy_max = ?, updated_at = ? WHERE id = ?",
		math.floor(s.current), s.max, os.time(), s.charId
	)
	if not res then return false end
	s.dirty = false
	return true
end

local function SaveAll()
	for _, ply in ipairs(player.GetAll()) do
		E.Save(ply)
	end
end

hook.Add("JJKRP_CharacterLoaded", "JJKRP.Energy.Load", function(ply, char)
	local row = JJKRP.DB.QueryRow(
		"SELECT energy, energy_max FROM jjkrp_characters WHERE id = ? LIMIT 1",
		char.id
	)
	local max = math.Clamp(math.floor(tonumber(row and row.energy_max) or 100), 1, E.MAX_LIMIT)
	local cur = math.Clamp(tonumber(row and row.energy) or max, 0, max)
	ply.JJKRP_Energy = {
		charId = char.id,
		current = cur,
		max = max,
		lastUse = 0,
		dirty = false,
	}
	Sync(ply, true)
	JJKRP.Log.Debug("energy", ply:SteamID64() .. " -> énergie chargée : " .. cur .. "/" .. max)
end)

hook.Add("PlayerDisconnected", "JJKRP.Energy.Save", function(ply)
	E.Save(ply)
end)

hook.Add("ShutDown", "JJKRP.Energy.SaveAll", SaveAll)

timer.Create("JJKRP.Energy.AutoSave", math.max(10, JJKRP.Config.Get("EnergySaveInterval")), 0, SaveAll)

-- Régénération ---------------------------------------------------------

timer.Create("JJKRP.Energy.Regen", TICK, 0, function()
	local rate = JJKRP.Config.Get("EnergyRegenPerSecond")
	local delay = JJKRP.Config.Get("EnergyRegenDelay")
	if rate <= 0 then return end
	local now = CurTime()
	for _, ply in ipairs(player.GetAll()) do
		local s = ply.JJKRP_Energy
		if s and s.current < s.max and ply:Alive() and now - s.lastUse >= delay then
			s.current = math.min(s.max, s.current + rate * TICK)
			s.dirty = true
			Sync(ply)
		end
	end
end)

-- Réseau ---------------------------------------------------------------

-- Le client demande sa valeur quand il a fini de charger (au cas où le premier envoi serait arrivé trop tôt).
JJKRP.Net.Register("energy_request", {
	rate = 2,
	maxLen = 0,
	handler = function(ply)
		Sync(ply, true) -- sans effet si le joueur n'a pas encore de personnage
	end,
})

-- Commandes de test (superadmin, en jeu) ---------------------------------
-- Provisoires : elles servent à tester la réserve tant qu'aucune technique n'existe.

local function TestAccess(ply)
	if not IsValid(ply) then
		print("[JJKRP] Commande à utiliser en jeu.")
		return false
	end
	if not ply:IsSuperAdmin() then return false end
	if not ply.JJKRP_Energy then
		ply:ChatPrint("[JJK RP] Aucun personnage chargé.")
		return false
	end
	return true
end

concommand.Add("jjkrp_energy_use", function(ply, _, args)
	if not TestAccess(ply) then return end
	local n = tonumber(args[1])
	if not n then ply:ChatPrint("[JJK RP] Usage : jjkrp_energy_use <quantité>") return end
	if E.Consume(ply, n) then
		ply:ChatPrint("[JJK RP] Énergie dépensée : " .. n)
	else
		ply:ChatPrint("[JJK RP] Énergie insuffisante ou quantité invalide.")
	end
end)

concommand.Add("jjkrp_energy_set", function(ply, _, args)
	if not TestAccess(ply) then return end
	local n = tonumber(args[1])
	if not n or not E.Set(ply, n) then
		ply:ChatPrint("[JJK RP] Usage : jjkrp_energy_set <quantité>")
	end
end)

concommand.Add("jjkrp_energy_setmax", function(ply, _, args)
	if not TestAccess(ply) then return end
	local n = tonumber(args[1])
	if not n or not E.SetMax(ply, n) then
		ply:ChatPrint("[JJK RP] Usage : jjkrp_energy_setmax <quantité>")
	end
end)
