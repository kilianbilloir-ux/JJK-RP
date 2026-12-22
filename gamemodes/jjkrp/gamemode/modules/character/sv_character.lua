-- JJK RP : personnage (serveur)
-- Flux : connexion -> chargement en base -> si aucun perso, le client ouvre le formulaire
--        -> message "char_create" -> validation -> insertion -> application au joueur.
--
-- Événement public : hook "JJKRP_CharacterLoaded" (ply, char), lancé quand le personnage
-- est appliqué au joueur. Les autres modules s'y branchent pour charger leurs données.

local C = JJKRP.Character

JJKRP.Net.Declare("char_need_create")
JJKRP.Net.Declare("char_result")

local function Apply(ply, row)
	ply.JJKRP_Char = {
		id = tonumber(row.id),
		name = row.name,
		description = row.description or "",
	}
	ply:SetNW2String("jjkrp_char_name", row.name)
	ply:SetNW2String("jjkrp_char_desc", row.description or "")

	-- Protégé : une erreur dans un autre module ne doit pas empêcher le joueur d'apparaître.
	local ok, err = pcall(hook.Run, "JJKRP_CharacterLoaded", ply, ply.JJKRP_Char)
	if not ok then
		JJKRP.Log.Error("character", "erreur dans JJKRP_CharacterLoaded : " .. tostring(err))
	end

	-- La première apparition a lieu avant le chargement asynchrone du personnage.
	-- Réapparaître après Apply fait passer le joueur par le contrôle de spawn serveur.
	if ply:Alive() then ply:Spawn() end
end

-- Charge le perso du joueur ; demande la création s'il n'en a pas.
function C.Load(ply)
	local row = JJKRP.DB.QueryRow(
		"SELECT id, name, description FROM jjkrp_characters WHERE steamid64 = ? LIMIT 1",
		ply:SteamID64()
	)
	if row then
		Apply(ply, row)
		JJKRP.Log.Info("character", ply:SteamID64() .. " -> personnage chargé : " .. row.name)
		return true
	end
	JJKRP.Net.Start("char_need_create")
	net.Send(ply)
	return false
end

hook.Add("PlayerInitialSpawn", "JJKRP.Character.Load", function(ply)
	if ply:IsBot() then return end
	-- Petit délai : le client doit avoir fini de charger le Lua avant de recevoir des messages
	timer.Simple(1, function()
		if IsValid(ply) then C.Load(ply) end
	end)
end)

local function Reply(ply, ok, msg)
	JJKRP.Net.Start("char_result")
	net.WriteBool(ok)
	net.WriteString(msg)
	net.Send(ply)
end

JJKRP.Net.Register("char_create", {
	rate = 1,
	maxLen = 4096, -- nom (32 car. UTF-8) + description (256 octets) + marge
	canUse = function(ply) return ply.JJKRP_Char == nil end, -- un seul perso par joueur
	handler = function(ply)
		local okN, name = C.ValidateName(net.ReadString())
		if not okN then return Reply(ply, false, name) end
		local okD, desc = C.ValidateDesc(net.ReadString())
		if not okD then return Reply(ply, false, desc) end

		if JJKRP.DB.QueryRow("SELECT id FROM jjkrp_characters WHERE name = ? LIMIT 1", name) then
			return Reply(ply, false, "Ce nom est déjà pris.")
		end

		local now = os.time()
		local res = JJKRP.DB.Query(
			"INSERT INTO jjkrp_characters (steamid64, name, description, created_at, updated_at) VALUES (?, ?, ?, ?, ?)",
			ply:SteamID64(), name, desc, now, now
		)
		if not res then return Reply(ply, false, "Erreur serveur, réessaie.") end

		C.Load(ply)
		JJKRP.Log.Info("character", ply:SteamID64() .. " a créé le personnage " .. name)
		Reply(ply, true, "Personnage créé : " .. name)
	end,
})
