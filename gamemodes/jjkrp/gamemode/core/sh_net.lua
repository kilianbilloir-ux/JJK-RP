-- JJK RP : couche réseau sécurisée
-- Tous les messages sont préfixés "jjkrp_".
-- Côté serveur, chaque message entrant passe par : joueur valide -> taille -> fréquence -> permission -> handler protégé.
--
-- Usage serveur :
--   JJKRP.Net.Register("exemple", {
--       rate = 5,            -- messages max par seconde et par joueur
--       maxLen = 1024,       -- taille max en bits
--       canUse = function(ply) return true end, -- permission/contexte (optionnel)
--       handler = function(ply, len) local x = net.ReadUInt(8) ... end,
--   })
-- Usage client : JJKRP.Net.Start("exemple") net.WriteUInt(3, 8) net.SendToServer()

JJKRP.Net = JJKRP.Net or {}
JJKRP.Net.Handlers = JJKRP.Net.Handlers or {}

local PREFIX = "jjkrp_"

function JJKRP.Net.Name(name)
	return PREFIX .. name
end

function JJKRP.Net.Start(name)
	net.Start(PREFIX .. name)
end

if SERVER then
	local buckets = {} -- [SteamID64][name] = { count, windowStart }

	local function RateOk(ply, name, rate)
		local id = ply:SteamID64() or "?"
		buckets[id] = buckets[id] or {}
		local b = buckets[id][name]
		local now = CurTime()
		if not b or now - b.start >= 1 then
			buckets[id][name] = { count = 1, start = now }
			return true
		end
		b.count = b.count + 1
		return b.count <= rate
	end

	hook.Add("PlayerDisconnected", "JJKRP.Net.Cleanup", function(ply)
		buckets[ply:SteamID64() or "?"] = nil
	end)

	function JJKRP.Net.Register(name, opts)
		assert(type(opts) == "table" and isfunction(opts.handler), "JJKRP.Net.Register : handler requis")
		local full = PREFIX .. name
		util.AddNetworkString(full)
		local rate   = opts.rate or 5
		local maxLen = opts.maxLen or 2048
		JJKRP.Net.Handlers[name] = opts

		net.Receive(full, function(len, ply)
			if not IsValid(ply) or not ply:IsPlayer() then return end
			if len > maxLen then
				JJKRP.Log.Warn("net", ply:SteamID64() .. " message trop long : " .. full)
				return
			end
			if not RateOk(ply, name, rate) then
				JJKRP.Log.Warn("net", ply:SteamID64() .. " limite de fréquence dépassée : " .. full)
				return
			end
			if opts.canUse and not opts.canUse(ply) then
				JJKRP.Log.Warn("net", ply:SteamID64() .. " refusé (permission/contexte) : " .. full)
				return
			end
			local ok, err = pcall(opts.handler, ply, len)
			if not ok then
				JJKRP.Log.Error("net", "erreur dans " .. full .. " : " .. tostring(err))
			end
		end)
	end

	-- Déclare un message serveur -> client (pas de réception serveur)
	function JJKRP.Net.Declare(name)
		util.AddNetworkString(PREFIX .. name)
	end
else
	function JJKRP.Net.Receive(name, fn)
		net.Receive(PREFIX .. name, fn)
	end
end
