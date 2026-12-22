-- JJK RP : affichage de la classe personnelle
hook.Add("HUDPaint", "JJKRP.Grade.HUD", function()
	local ply = LocalPlayer()
	if not IsValid(ply) then return end
	local grade = JJKRP.Grade.Get(ply:GetNW2String("jjkrp_char_grade", ""))
	if not grade then return end
	draw.SimpleText("Classe : " .. grade.name, "DermaDefaultBold", 20, ScrH() - 158, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_BOTTOM)
end)
