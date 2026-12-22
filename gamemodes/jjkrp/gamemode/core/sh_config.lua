-- JJK RP : configuration centrale
-- Les valeurs par défaut sont ici ; les surcharges passent par JJKRP.Config.Set.

JJKRP.Config = JJKRP.Config or {}

local defaults = {
	Debug    = false,   -- active les logs de niveau DEBUG
	LogLevel = 2,       -- 1 = DEBUG, 2 = INFO, 3 = WARN, 4 = ERROR
	DefaultPlayerModel = "models/player/group01/male_02.mdl",
	AllowedPlayerModels = {
		"models/player/group01/male_01.mdl",
		"models/player/group01/male_02.mdl",
		"models/player/group01/male_03.mdl",
		"models/player/group01/female_01.mdl",
		"models/player/group01/female_02.mdl",
		"models/player/group01/female_03.mdl",
	},
	SpawnClasses = { "info_player_start", "info_player_deathmatch", "info_player_combine", "info_player_rebel" },

	-- Énergie occulte
	EnergyRegenPerSecond = 2,  -- points regagnés par seconde
	EnergyRegenDelay     = 3,  -- secondes sans régénération après une dépense
	EnergySaveInterval   = 60, -- sauvegarde automatique (secondes)
}

local values = {}

function JJKRP.Config.Get(key)
	if values[key] ~= nil then return values[key] end
	return defaults[key]
end

function JJKRP.Config.Set(key, value)
	if defaults[key] == nil then
		ErrorNoHalt("[JJKRP][config] clé inconnue : " .. tostring(key) .. "\n")
		return false
	end
	if type(value) ~= type(defaults[key]) then
		ErrorNoHalt("[JJKRP][config] type invalide pour " .. key .. "\n")
		return false
	end
	values[key] = value
	return true
end
