-- JJK RP : configuration centrale
-- Les valeurs par défaut sont ici ; les surcharges passent par JJKRP.Config.Set.

JJKRP.Config = JJKRP.Config or {}

local defaults = {
	Debug    = false,   -- active les logs de niveau DEBUG
	LogLevel = 2,       -- 1 = DEBUG, 2 = INFO, 3 = WARN, 4 = ERROR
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
