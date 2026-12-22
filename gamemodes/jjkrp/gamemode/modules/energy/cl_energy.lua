-- JJK RP : énergie occulte (client)
-- Affichage uniquement : la valeur vient du serveur.

local E = JJKRP.Energy

local cur, max = 0, 0
local shown = 0 -- valeur affichée, lissée

JJKRP.Net.Receive("energy_sync", function()
	cur = net.ReadUInt(16)
	max = net.ReadUInt(16)
end)

function E.Get() return cur end
function E.GetMax() return max end

hook.Add("InitPostEntity", "JJKRP.Energy.Request", function()
	JJKRP.Net.Start("energy_request")
	net.SendToServer()
end)

local COL_BACK = Color(0, 0, 0, 180)
local COL_FILL = Color(90, 140, 255)

hook.Add("HUDPaint", "JJKRP.Energy.HUD", function()
	if max <= 0 then return end
	local lp = LocalPlayer()
	if not IsValid(lp) or not lp:Alive() then return end

	shown = Lerp(math.min(1, FrameTime() * 10), shown, cur)

	local x, y, w, h = 20, ScrH() - 132, 220, 16
	draw.RoundedBox(4, x, y, w, h, COL_BACK)

	local frac = math.Clamp(shown / max, 0, 1)
	if frac > 0 then
		surface.SetDrawColor(COL_FILL)
		surface.DrawRect(x + 2, y + 2, (w - 4) * frac, h - 4)
	end

	draw.SimpleText("Énergie occulte : " .. cur .. " / " .. max, "DermaDefaultBold", x + w / 2, y + h / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
end)
