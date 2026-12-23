-- JJK RP : techniques occultes (client)
-- Utilisation : jjkrp_tech <id>   (ex. bind g "jjkrp_tech frappe")
-- Liste : jjkrp_tech_list

local T = JJKRP.Technique

concommand.Add("jjkrp_tech", function(_, _, args)
	local id = args[1]
	if not id or not T.Get(id) then
		chat.AddText(Color(255, 120, 120), "[JJK RP] Technique inconnue. Tape jjkrp_tech_list.")
		return
	end
	JJKRP.Net.Start("technique_use")
	net.WriteString(id)
	net.SendToServer()
end, function(cmd)
	local out = {}
	for _, id in ipairs(T.Order) do out[#out + 1] = cmd .. " " .. id end
	return out
end)

concommand.Add("jjkrp_tech_list", function()
	for _, id in ipairs(T.Order) do
		local t = T.List[id]
		print(string.format("%-14s %-24s coût %d  recharge %ds", id, t.name, t.cost, t.cooldown))
	end
end)

JJKRP.Net.Receive("technique_feedback", function()
	local ok = net.ReadBool()
	local msg = net.ReadString()
	chat.AddText(ok and Color(120, 200, 255) or Color(255, 120, 120), "[JJK RP] ", color_white, msg)
end)
