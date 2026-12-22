-- JJK RP : grades (partagé)
-- Capacités définies dans core/sh_config.lua, dans l'ordre croissant.
JJKRP.Grade = JJKRP.Grade or {}

function JJKRP.Grade.GetAll()
	return JJKRP.Config.Get("Grades") or {}
end

function JJKRP.Grade.Get(id)
	for _, grade in ipairs(JJKRP.Grade.GetAll()) do
		if grade.id == id then return grade end
	end
	return nil
end

function JJKRP.Grade.GetLowest()
	return JJKRP.Grade.GetAll()[1]
end
