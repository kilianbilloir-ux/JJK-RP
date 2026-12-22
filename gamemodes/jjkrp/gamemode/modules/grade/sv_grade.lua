-- JJK RP : grades (serveur autoritaire)
local G = JJKRP.Grade

local function Apply(ply, refill)
	if not IsValid(ply) or not ply.JJKRP_Char then return false end
	local grade = G.Get(ply.JJKRP_Char.grade) or G.GetLowest()
	if not grade then return false end
	ply.JJKRP_Char.grade = grade.id
	ply:SetNW2String("jjkrp_char_grade", grade.id)
	ply:SetMaxHealth(grade.maxHealth)
	if refill then ply:SetHealth(grade.maxHealth) else ply:SetHealth(math.min(ply:Health(), grade.maxHealth)) end
	if JJKRP.Energy and ply.JJKRP_Energy then JJKRP.Energy.SetMax(ply, grade.maxEnergy) end
	return true
end
G.Apply = Apply

hook.Add("JJKRP_CharacterLoaded", "JJKRP.Grade.Load", function(ply, char)
	local row = JJKRP.DB.QueryRow("SELECT grade FROM jjkrp_characters WHERE id = ? LIMIT 1", char.id)
	local grade = G.Get(row and row.grade) or G.GetLowest()
	if not grade then return end
	char.grade = grade.id
	Apply(ply, true)
	if JJKRP.Energy and ply.JJKRP_Energy and JJKRP.Energy.GetMax(ply) ~= grade.maxEnergy then
		JJKRP.Energy.SetMax(ply, grade.maxEnergy)
		JJKRP.Energy.Set(ply, grade.maxEnergy)
	end
end)

function G.Set(ply, gradeId)
	if not IsValid(ply) or not ply.JJKRP_Char then return false, "Aucun personnage chargé." end
	local grade = G.Get(gradeId)
	if not grade then return false, "Grade invalide." end
	local oldId = ply.JJKRP_Char.grade or "inconnu"
	local result = JJKRP.DB.Query("UPDATE jjkrp_characters SET grade = ?, updated_at = ? WHERE id = ?", grade.id, os.time(), ply.JJKRP_Char.id)
	if not result then return false, "Échec de sauvegarde du grade." end
	ply.JJKRP_Char.grade = grade.id
	Apply(ply, false)
	if ply.JJKRP_Energy and JJKRP.Energy.GetMax(ply) ~= grade.maxEnergy then
		JJKRP.Energy.SetMax(ply, grade.maxEnergy)
	end
	JJKRP.Log.Info("grade", ply:SteamID64() .. " : " .. oldId .. " -> " .. grade.id)
	return true, grade.name
end

concommand.Add("jjkrp_grade_set", function(ply, _, args)
	if not IsValid(ply) then print("[JJKRP] Commande à utiliser en jeu.") return end
	if not ply:IsSuperAdmin() then return end
	local target = player.GetByID(tonumber(args[1]) or -1)
	local gradeId = args[2]
	if not IsValid(target) or not gradeId then
		ply:ChatPrint("[JJK RP] Usage : jjkrp_grade_set <id joueur> <gradeId>")
		return
	end
	local ok, msg = G.Set(target, gradeId)
	ply:ChatPrint(ok and ("[JJK RP] Grade appliqué : " .. msg) or ("[JJK RP] " .. msg))
	if ok then target:ChatPrint("[JJK RP] Votre grade est maintenant : " .. msg) end
end)
