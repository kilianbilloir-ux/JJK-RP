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
	EnergyRegenPerSecond = 2,  -- points rendus par seconde
	EnergyRegenDelay     = 3,  -- secondes sans dépense avant la régénération
	EnergySaveInterval   = 60, -- secondes entre deux sauvegardes automatiques
	-- Ordre de progression : classe inférieure vers classe supérieure.
	-- Les semi-classes existent à partir de la Classe 2.
	-- Les identifiants (id) restent « grade_* » pour ne pas casser les personnages enregistrés.
	Grades = {
		{ id = "grade_4", name = "Classe 4", maxHealth = 450, maxEnergy = 600, ordering = 1 },
		{ id = "grade_3", name = "Classe 3", maxHealth = 600, maxEnergy = 800, ordering = 2 },
		{ id = "grade_2", name = "Classe 2", maxHealth = 800, maxEnergy = 1100, ordering = 3 },
		{ id = "grade_2_demi", name = "Semi classe 2", maxHealth = 925, maxEnergy = 1300, ordering = 4 },
		{ id = "grade_1", name = "Classe 1", maxHealth = 1050, maxEnergy = 1500, ordering = 5 },
		{ id = "grade_1_demi", name = "Semi classe 1", maxHealth = 1225, maxEnergy = 1750, ordering = 6 },
		{ id = "grade_special", name = "Classe spéciale", maxHealth = 1400, maxEnergy = 2000, ordering = 7 },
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
