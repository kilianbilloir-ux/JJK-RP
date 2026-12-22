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
	-- Ordre de progression : grade inférieur vers grade supérieur.
	Grades = {
		{ id = "grade_4", name = "Grade 4", maxHealth = 450, maxEnergy = 600 },
		{ id = "grade_3", name = "Grade 3", maxHealth = 600, maxEnergy = 800 },
		{ id = "grade_2", name = "Grade 2", maxHealth = 750, maxEnergy = 1000 },
		{ id = "grade_1", name = "Grade 1", maxHealth = 900, maxEnergy = 1200 },
		{ id = "grade_special", name = "Grade spécial", maxHealth = 1100, maxEnergy = 1500 },
	},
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
