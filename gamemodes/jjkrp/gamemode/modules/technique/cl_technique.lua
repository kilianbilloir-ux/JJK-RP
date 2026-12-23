-- JJK RP : techniques occultes (client)
-- Utilisation : jjkrp_tech <id>   (ex. bind g "jjkrp_tech frappe")
-- Liste : jjkrp_tech_list (indique les techniques verrouillées par la classe)
-- Les recharges reçues du serveur s'affichent en bas à droite (affichage seulement).

local T = JJKRP.Technique
local cooldowns = {} -- id -> { ends = CurTime de fin, total = durée }

concommand.Add("jjkrp_tech", function(_, _, args)
	local id = args[1]
	if not id or not T.Get(id) then
		chat.AddText(Color(255, 120, 120), "[JJK RP] Technique inconnue. Tape jjkrp_tech_list.")
		return
	end
	-- Pas de vérification de classe ici : le serveur tranche et répond.
	JJKRP.Net.Start("technique_use")
	net.WriteString(id)
	net.SendToServer()
end, function(cmd)
	local out = {}
	for _, id in ipairs(T.Order) do out[#out + 1] = cmd .. " " .. id end
	return out
end)

concommand.Add("jjkrp_tech_list", function()
	local ply = LocalPlayer()
	for _, id in ipairs(T.Order) do
		local t = T.List[id]
		local ok, reqName = T.IsUnlocked(ply, t)
		local lock = ok and "" or ("  [verrouillé : " .. tostring(reqName) .. "]")
		print(string.format("%-14s %-24s coût %d  recharge %ds%s", id, t.name, t.cost, t.cooldown, lock))
	end
end)

JJKRP.Net.Receive("technique_feedback", function()
	local ok = net.ReadBool()
	local msg = net.ReadString()
	chat.AddText(ok and Color(120, 200, 255) or Color(255, 120, 120), "[JJK RP] ", color_white, msg)
end)

JJKRP.Net.Receive("technique_cooldown", function()
	local id = net.ReadString()
	local dur = net.ReadFloat()
	if not T.Get(id) or dur <= 0 or dur > 600 then return end
	cooldowns[id] = { ends = CurTime() + dur, total = dur }
end)

JJKRP.Net.Receive("technique_reset", function()
	cooldowns = {}
end)

local W, H, GAP = 200, 22, 4
hook.Add("HUDPaint", "JJKRP.Technique.Cooldowns", function()
	local now = CurTime()
	local x = ScrW() - W - 20
	local y = ScrH() - 200
	for _, id in ipairs(T.Order) do
		local cd = cooldowns[id]
		if cd then
			local left = cd.ends - now
			if left <= 0 then
				cooldowns[id] = nil
			else
				local frac = math.Clamp(left / cd.total, 0, 1)
				draw.RoundedBox(4, x, y, W, H, Color(0, 0, 0, 170))
				draw.RoundedBox(4, x, y, W * frac, H, Color(70, 120, 220, 200))
				draw.SimpleText(string.format("%s  %.1f s", T.List[id].name, left), "DermaDefaultBold", x + 8, y + H / 2, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
				y = y - H - GAP
			end
		end
	end
end)
