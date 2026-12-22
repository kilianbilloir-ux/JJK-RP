-- JJK RP : personnage (partagé)
-- Règles de validation identiques côté client (confort) et serveur (sécurité).

JJKRP.Character = JJKRP.Character or {}
local C = JJKRP.Character

C.NAME_MIN = 3
C.NAME_MAX = 32
C.DESC_MAX = 256 -- en octets

-- Retourne (true, nomNettoyé) ou (false, messageErreur)
function C.ValidateName(name)
	if not isstring(name) then return false, "Nom invalide." end
	name = string.Trim(name)
	local len = utf8.len(name)
	if not len then return false, "Nom invalide (caractères non reconnus)." end
	if len < C.NAME_MIN or len > C.NAME_MAX then
		return false, "Le nom doit faire entre " .. C.NAME_MIN .. " et " .. C.NAME_MAX .. " caractères."
	end
	-- Lettres (accents compris), espaces, tirets, apostrophes ; commence par une lettre
	if not string.match(name, "^[%a\128-\255][%a\128-\255 %-']*$") then
		return false, "Le nom ne peut contenir que des lettres, espaces, tirets et apostrophes."
	end
	if string.find(name, "  ", 1, true) then
		return false, "Pas de doubles espaces dans le nom."
	end
	return true, name
end

function C.ValidateDesc(desc)
	if not isstring(desc) then return false, "Description invalide." end
	desc = string.Trim(desc)
	if #desc > C.DESC_MAX then
		return false, "Description trop longue (" .. C.DESC_MAX .. " caractères max)."
	end
	if not utf8.len(desc) then return false, "Description invalide (caractères non reconnus)." end
	return true, desc
end

function C.GetName(ply)
	return IsValid(ply) and ply:GetNW2String("jjkrp_char_name", "") or ""
end

function C.GetDesc(ply)
	return IsValid(ply) and ply:GetNW2String("jjkrp_char_desc", "") or ""
end
