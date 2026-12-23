-- JJK RP : techniques occultes (serveur)
-- Vérifie : joueur vivant, personnage chargé, technique existante, classe, cooldown, énergie.

local T = JJKRP.Technique

JJKRP.Net.Declare("technique_feedback")
JJKRP.Net.Declare("technique_cooldown")
JJKRP.Net.Declare("technique_reset")

local function Feedback(ply, ok, msg)
	JJKRP.Net.Start("technique_feedback")
	net.WriteBool(ok)
	net.WriteString(msg)
	net.Send(ply)
end

-- Informe le client qu'une technique est en recharge (affichage uniquement).
local function SendCooldown(ply, id, duration)
	JJKRP.Net.Start("technique_cooldown")
	net.WriteString(id)
	net.WriteFloat(duration)
	net.Send(ply)
end

function T.Use(ply, id)
	if not IsValid(ply) or not ply:Alive() then return false end
	if not ply.JJKRP_Energy then return false end
	local tech = T.Get(id)
	if not tech or not tech.OnUse then return false end

	local unlocked, reqName = T.IsUnlocked(ply, tech)
	if not unlocked then
		Feedback(ply, false, tech.name .. " : nécessite " .. tostring(reqName) .. " ou plus")
		return false
	end

	ply.JJKRP_TechCD = ply.JJKRP_TechCD or {}
	local now = CurTime()
	local ready = ply.JJKRP_TechCD[id] or 0
	if now < ready then
		Feedback(ply, false, string.format("%s : recharge (%.1f s)", tech.name, ready - now))
		return false
	end
	if not JJKRP.Energy.Consume(ply, tech.cost) then
		Feedback(ply, false, tech.name .. " : énergie insuffisante")
		return false
	end

	local okCall, result = pcall(tech.OnUse, ply, tech)
	if not okCall then
		ErrorNoHalt("[JJKRP] Erreur technique " .. id .. " : " .. tostring(result) .. "\n")
	end
	if not okCall or result == false then
		JJKRP.Energy.Add(ply, tech.cost) -- échec : on rend l'énergie, pas de cooldown
		return false
	end

	ply.JJKRP_TechCD[id] = now + tech.cooldown
	if tech.cooldown > 0 then SendCooldown(ply, id, tech.cooldown) end
	hook.Run("JJKRP_TechniqueUsed", ply, id)
	return true
end

JJKRP.Net.Register("technique_use", {
	rate = 10,
	maxLen = 64,
	handler = function(ply)
		local id = net.ReadString()
		if not isstring(id) or #id == 0 or #id > 32 then return end
		T.Use(ply, id)
	end,
})

-- Les cooldowns et le renforcement sont remis à zéro à la mort.
hook.Add("PlayerDeath", "JJKRP.Technique.Reset", function(ply)
	ply.JJKRP_TechCD = nil
	if ply.JJKRP_Boosted then
		timer.Remove("JJKRP.Tech.Boost." .. ply:EntIndex())
		ply.JJKRP_Boosted = nil
	end
	JJKRP.Net.Start("technique_reset")
	net.Send(ply)
end)
