-- JJK RP : cycle de vie du spawn joueur (serveur uniquement).
-- Aucun personnage actif ne peut jouer avant son chargement/création.
-- Les bots n'ont pas de personnage : ils apparaissent normalement, pour servir de cibles de test.
local C = JJKRP.Character

local DEFAULT_MODEL = "models/player/group01/male_02.mdl"

local function GetModel()
	local configured = JJKRP.Config.Get("DefaultPlayerModel")
	local allowed = JJKRP.Config.Get("AllowedPlayerModels") or {}
	if isstring(configured) then
		for _, model in ipairs(allowed) do
			if model == configured and util.IsValidModel(model) then return model end
		end
	end
	return DEFAULT_MODEL
end

local function HasCharacter(ply)
	return IsValid(ply) and istable(ply.JJKRP_Char) and ply.JJKRP_Char.id ~= nil
end

local function LockAsSpectator(ply)
	if not IsValid(ply) or ply:IsBot() then return end
	ply:Freeze(true)
	ply:SetMoveType(MOVETYPE_NONE)
	ply:SetNotSolid(true)
	ply:Spectate(OBS_MODE_ROAMING)
end

hook.Add("PlayerInitialSpawn", "JJKRP.Spawn.LockWithoutCharacter", LockAsSpectator)

hook.Add("PlayerSpawn", "JJKRP.Spawn.CharacterGate", function(ply)
	if ply:IsBot() then return end
	if not HasCharacter(ply) then
		LockAsSpectator(ply)
		return
	end
	ply:UnSpectate()
	ply:SetNotSolid(false)
	ply:Freeze(false)
	ply:SetMoveType(MOVETYPE_WALK)
	ply:SetModel(GetModel())
	ply:StripWeapons()
	ply:StripAmmo()
	-- Set la santé après le spawn (le gamemode de base la réinitialise pendant le hook).
	timer.Simple(0, function()
		if IsValid(ply) and ply:Alive() and HasCharacter(ply) and JJKRP.Grade then JJKRP.Grade.Apply(ply, true) end
	end)
end)

-- Personnage chargé ou créé : on fait réapparaître le joueur pour le sortir du mode spectateur.
hook.Add("JJKRP_CharacterLoaded", "JJKRP.Spawn.Release", function(ply)
	timer.Simple(0, function()
		if IsValid(ply) and HasCharacter(ply) then ply:Spawn() end
	end)
end)

hook.Add("PlayerSetModel", "JJKRP.Spawn.Model", function(ply)
	if not HasCharacter(ply) then return end
	ply:SetModel(GetModel())
	return true
end)

hook.Add("PlayerSelectSpawn", "JJKRP.Spawn.MapPoints", function(ply)
	if not HasCharacter(ply) then return end
	local classes = JJKRP.Config.Get("SpawnClasses") or { "info_player_start", "info_player_deathmatch" }
	local points = {}
	for _, class in ipairs(classes) do
		for _, ent in ipairs(ents.FindByClass(class)) do
			if IsValid(ent) then points[#points + 1] = ent end
		end
	end
	if #points > 0 then return table.Random(points) end
end)
