-- JJK RP : couche d'accès base de données (SQLite)
-- Toute requête du projet passe par ici, pour permettre un passage à MySQL plus tard.

JJKRP.DB = JJKRP.DB or {}

-- Échappe une valeur pour SQL (chaîne, nombre, booléen ou nil)
function JJKRP.DB.Escape(v)
	if v == nil then return "NULL" end
	if isbool(v) then return v and "1" or "0" end
	if isnumber(v) then return tostring(v) end
	return sql.SQLStr(tostring(v))
end

-- Remplace les "?" par les paramètres échappés
function JJKRP.DB.Format(query, ...)
	local args = { ... }
	local i = 0
	return (string.gsub(query, "%?", function()
		i = i + 1
		return JJKRP.DB.Escape(args[i])
	end))
end

-- Exécute une requête. Retourne (résultats|true, nil) ou (nil, erreur).
function JJKRP.DB.Query(query, ...)
	local q = JJKRP.DB.Format(query, ...)
	local res = sql.Query(q)
	if res == false then
		local err = sql.LastError() or "erreur inconnue"
		JJKRP.Log.Error("db", err .. " | requête : " .. q)
		return nil, err
	end
	return res or true, nil
end

function JJKRP.DB.QueryRow(query, ...)
	local res, err = JJKRP.DB.Query(query, ...)
	if istable(res) then return res[1] end
	return nil, err
end

-- Exécute une fonction dans une transaction ; annule en cas d'erreur.
function JJKRP.DB.Transaction(fn)
	sql.Begin()
	local ok, err = pcall(fn)
	if ok and err ~= false then
		sql.Commit()
		return true
	end
	sql.Query("ROLLBACK")
	JJKRP.Log.Error("db", "transaction annulée : " .. tostring(err))
	return false
end
