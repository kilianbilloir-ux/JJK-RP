-- JJK RP - persistance SQLite avec migrations versionnees
-- Acces centralise : aucun autre fichier ne doit appeler sql.* directement,
-- afin de faciliter une migration ulterieure vers MySQL.

JJK.DB = JJK.DB or {}

-- Migrations ordonnees. Toute modification de schema = nouvelle entree (jamais modifier une ancienne).
JJK.DB.Migrations = {
	[1] = {
		"CREATE TABLE IF NOT EXISTS jjk_characters (" ..
		"id INTEGER PRIMARY KEY AUTOINCREMENT, " ..
		"steamid64 TEXT NOT NULL, " ..
		"name TEXT NOT NULL, " ..
		"created_at INTEGER NOT NULL, " ..
		"updated_at INTEGER NOT NULL)",
		"CREATE INDEX IF NOT EXISTS idx_jjk_characters_steam ON jjk_characters (steamid64)",
	},
}

function JJK.DB.Escape(v)
	return sql.SQLStr(tostring(v))
end

-- Execute une requete ; retourne (resultat|true, nil) ou (nil, erreur).
function JJK.DB.Query(q)
	local res = sql.Query(q)
	if res == false then
		local err = sql.LastError()
		JJK.Log.Error("db", "requete echouee : %s | %s", q, tostring(err))
		return nil, err
	end
	return res or true, nil
end

function JJK.DB.GetVersion()
	local r = sql.QueryValue("SELECT value FROM jjk_meta WHERE key = 'schema_version'")
	return tonumber(r) or 0
end

function JJK.DB.Init()
	JJK.DB.Query("CREATE TABLE IF NOT EXISTS jjk_meta (key TEXT PRIMARY KEY, value TEXT)")
	local current = JJK.DB.GetVersion()
	local target = #JJK.Db_Migrations_Count()

	for v = current + 1, #JJK.DB.Migrations do
		JJK.Log.Info("db", "migration vers la version %d", v)
		sql.Begin()
		local failed = false
		for _, stmt in ipairs(JJK.DB.Migrations[v]) do
			if sql.Query(stmt) == false then
				JJK.Log.Error("db", "migration %d echouee : %s", v, tostring(sql.LastError()))
				failed = true
				break
			end
		end
		if failed then
			sql.Query("ROLLBACK")
			return false
		end
		sql.Query("REPLACE INTO jjk_meta (key, value) VALUES ('schema_version', " .. JJK.DB.Escape(v) .. ")")
		sql.Commit()
	end

	JJK.Log.Info("db", "schema a jour (version %d)", JJK.DB.GetVersion())
	return true
end
