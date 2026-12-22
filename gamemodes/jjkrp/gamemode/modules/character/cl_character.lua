-- JJK RP : personnage (client)
-- Formulaire de création + affichage du nom au-dessus des joueurs.

local C = JJKRP.Character
local frame

local function OpenCreator()
	if IsValid(frame) then frame:Remove() end

	frame = vgui.Create("DFrame")
	frame:SetTitle("Création de personnage")
	frame:SetSize(420, 310)
	frame:Center()
	frame:MakePopup()
	frame:ShowCloseButton(false)
	frame:SetDraggable(false)

	local lblName = vgui.Create("DLabel", frame)
	lblName:SetPos(15, 35)
	lblName:SetText("Nom du personnage (" .. C.NAME_MIN .. "-" .. C.NAME_MAX .. " caractères)")
	lblName:SizeToContents()

	local name = vgui.Create("DTextEntry", frame)
	name:SetPos(15, 55)
	name:SetSize(390, 24)

	local lblDesc = vgui.Create("DLabel", frame)
	lblDesc:SetPos(15, 90)
	lblDesc:SetText("Description (optionnelle)")
	lblDesc:SizeToContents()

	local desc = vgui.Create("DTextEntry", frame)
	desc:SetPos(15, 110)
	desc:SetSize(390, 110)
	desc:SetMultiline(true)

	local status = vgui.Create("DLabel", frame)
	status:SetPos(15, 228)
	status:SetSize(390, 20)
	status:SetTextColor(Color(255, 110, 110))
	status:SetText("")
	frame.Status = status

	local btn = vgui.Create("DButton", frame)
	btn:SetPos(15, 260)
	btn:SetSize(390, 35)
	btn:SetText("Créer mon personnage")
	frame.Button = btn

	btn.DoClick = function()
		local okN, n = C.ValidateName(name:GetValue())
		if not okN then status:SetText(n) return end
		local okD, d = C.ValidateDesc(desc:GetValue())
		if not okD then status:SetText(d) return end

		status:SetText("")
		btn:SetEnabled(false)
		JJKRP.Net.Start("char_create")
		net.WriteString(n)
		net.WriteString(d)
		net.SendToServer()
	end
end

JJKRP.Net.Receive("char_need_create", function()
	OpenCreator()
end)

JJKRP.Net.Receive("char_result", function()
	local ok = net.ReadBool()
	local msg = net.ReadString()
	if ok then
		if IsValid(frame) then frame:Remove() end
		chat.AddText(Color(120, 200, 255), "[JJK RP] ", color_white, msg)
	elseif IsValid(frame) then
		frame.Status:SetText(msg)
		frame.Button:SetEnabled(true)
	end
end)

-- Nom du perso au-dessus du joueur regardé (portée ~200 unités)
local MAX_DIST = 200 * 200

hook.Add("HUDPaint", "JJKRP.Character.Names", function()
	local lp = LocalPlayer()
	if not IsValid(lp) then return end

	local tr = lp:GetEyeTrace()
	local ent = tr.Entity
	if IsValid(ent) and ent:IsPlayer() and ent:Alive() and ent:GetPos():DistToSqr(lp:GetPos()) < MAX_DIST then
		local n = C.GetName(ent)
		if n ~= "" then
			local pos = (ent:EyePos() + Vector(0, 0, 12)):ToScreen()
			draw.SimpleTextOutlined(n, "DermaLarge", pos.x, pos.y, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_BOTTOM, 1, color_black)
		end
	end

	-- Son propre nom en bas à gauche
	local mine = C.GetName(lp)
	if mine ~= "" then
		draw.SimpleTextOutlined(mine, "DermaDefaultBold", 20, ScrH() - 140, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_BOTTOM, 1, color_black)
	end
end)
