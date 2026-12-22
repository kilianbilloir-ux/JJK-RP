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

	-- v3 : énergie et grade de départ ; vérification PRAGMA rend ALTER idempotent.
	[3] = function()
		local columns = JJKRP.DB.Query("PRAGMA table_info(jjkrp_characters)") or {}
		local present = {}
		for _, column in ipairs(columns) do present[column.name] = true end
		if not present.grade then
			assert(JJKRP.DB.Query("ALTER TABLE jjkrp_characters ADD COLUMN grade TEXT NOT NULL DEFAULT 'grade_4'"))
		end
		if not present.energy then
			assert(JJKRP.DB.Query("ALTER TABLE jjkrp_characters ADD COLUMN energy INTEGER NOT NULL DEFAULT 600"))
		end
		if not present.energy_max then
			assert(JJKRP.DB.Query("ALTER TABLE jjkrp_characters ADD COLUMN energy_max INTEGER NOT NULL DEFAULT 600"))
		end
	end,

	-- v4 : garantir les colonnes de progression pour toute ancienne base et normaliser les grades inconnus.
	[4] = function()
		local columns = JJKRP.DB.Query("PRAGMA table_info(jjkrp_characters)") or {}
		local present = {}
		for _, column in ipairs(columns) do present[column.name] = true end
		if not present.grade then
			assert(JJKRP.DB.Query("ALTER TABLE jjkrp_characters ADD COLUMN grade TEXT NOT NULL DEFAULT 'grade_4'"))
		end
		if not present.energy then
			assert(JJKRP.DB.Query("ALTER TABLE jjkrp_characters ADD COLUMN energy INTEGER NOT NULL DEFAULT 600"))
		end
		if not present.energy_max then
			assert(JJKRP.DB.Query("ALTER TABLE jjkrp_characters ADD COLUMN energy_max INTEGER NOT NULL DEFAULT 600"))
		end
		assert(JJKRP.DB.Query([[UPDATE jjkrp_characters SET grade = 'grade_4'
			WHERE grade IS NULL OR grade NOT IN ('grade_4', 'grade_3', 'grade_2', 'grade_1', 'grade_special')]]))
	end,

	-- v5 : demi-grades (grade_2_demi, grade_1_demi) ; normalise les grades inconnus avec la liste complète.
	[5] = function()
		assert(JJKRP.DB.Query([[UPDATE jjkrp_characters SET grade = 'grade_4'
			WHERE grade IS NULL OR grade NOT IN ('grade_4', 'grade_3', 'grade_2', 'grade_2_demi', 'grade_1', 'grade_1_demi', 'grade_special')]]))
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
