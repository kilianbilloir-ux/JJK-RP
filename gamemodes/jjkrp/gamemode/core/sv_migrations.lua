-- JJK RP : migrations versionnées
-- Règle : ne jamais modifier une migration déjà publiée ; en ajouter une nouvelle.

JJKRP.DB.Migrations = {
	[1] = function()
		assert(JJKRP.DB.Query([[
			CREATE TABLE IF NOT EXISTS jjkrp_meta (
				key   TEXT PRIMARY KEY,
				value TEXT
			)
		]]))
	end,

	-- v2 : personnages (un personnage par joueur pour la version minimale)
	[2] = function()
		assert(JJKRP.DB.Query([[
			CREATE TABLE IF NOT EXISTS jjkrp_characters (
				id          INTEGER PRIMARY KEY AUTOINCREMENT,
				steamid64   TEXT NOT NULL UNIQUE,
				name        TEXT NOT NULL UNIQUE COLLATE NOCASE,
				description TEXT NOT NULL DEFAULT '',
				created_at  INTEGER NOT NULL,
				updated_at  INTEGER NOT NULL
			)
		]]))
	end,

	-- v3 : énergie occulte (réserve actuelle et maximum) par personnage
	[3] = function()
		assert(JJKRP.DB.Query("ALTER TABLE jjkrp_characters ADD COLUMN energy INTEGER NOT NULL DEFAULT 100"))
		assert(JJKRP.DB.Query("ALTER TABLE jjkrp_characters ADD COLUMN energy_max INTEGER NOT NULL DEFAULT 100"))
	end,
}

local function CurrentVersion()
	JJKRP.DB.Query("CREATE TABLE IF NOT EXISTS jjkrp_schema (version INTEGER NOT NULL)")
	local row = JJKRP.DB.QueryRow("SELECT MAX(version) AS v FROM jjkrp_schema")
	return tonumber(row and row.v) or 0
end

function JJKRP.DB.Migrate()
	local current = CurrentVersion()
	local target = #JJKRP.DB.Migrations
	if current >= target then
		JJKRP.Log.Info("db", "schéma à jour (v" .. current .. ")")
		return true
	end
	for v = current + 1, target do
		local ok = JJKRP.DB.Transaction(function()
			JJKRP.DB.Migrations[v]()
			assert(JJKRP.DB.Query("INSERT INTO jjkrp_schema (version) VALUES (?)", v))
		end)
		if not ok then
			JJKRP.Log.Error("db", "migration v" .. v .. " échouée, arrêt des migrations")
			return false
		end
		JJKRP.Log.Info("db", "migration v" .. v .. " appliquée")
	end
	return true
end
