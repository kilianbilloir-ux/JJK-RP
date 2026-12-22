-- JJK RP - couche reseau securisee (serveur)
-- Le client envoie des intentions ; le serveur valide identite, parametres, permissions, frequence.

JJK.Net = JJK.Net or {}
JJK.Net.Handlers = JJK.Net.Handlers or {}
JJK.Net.LastCall = JJK.Net.LastCall or {}

-- Declare un message et son gestionnaire.
-- opts = { validate = function(ply, ...) -> bool, minInterval = number }
function JJK.Net.Register(name, handler, opts)
	assert(isstring(name) and isfunction(handler), "JJK.Net.Register: arguments invalides")
	local id = "JJK_" .. name
	util.AddNetworkString(id)
	JJK.Net.Handlers[id] = { fn = handler, opts = opts or {} }

	net.Receive(id, function(len, ply)
		if not IsValid(ply) then return end
		local h = JJK.Net.Handlers[id]
		local interval = h.opts.minInterval or JJK.Config.Get("NetMinInterval")
		local key = ply:SteamID64() .. id
		local now = CurTime()
		if (JJK.Net.LastCall[key] or 0) + interval > now then
			JJK.Log.Warn("net", "%s: frequence excessive sur %s", ply:Nick(), id)
			return
		end
		JJK.Net.LastCall[key] = now

		if h.opts.validate and not h.opts.validate(ply, len) then
			JJK.Log.Warn("net", "%s: message rejete (%s)", ply:Nick(), id)
			return
		end

		local ok, err = pcall(h.fn, ply, len)
		if not ok then
			JJK.Log.Error("net", "erreur dans %s : %s", id, tostring(err))
		end
	end)
end

hook.Add("PlayerDisconnected", "JJK_NetCleanup", function(ply)
	local sid = ply:SteamID64() or ""
	for k in pairs(JJK.Net.LastCall) do
		if string.sub(k, 1, #sid) == sid then JJK.Net.LastCall[k] = nil end
	end
end)
