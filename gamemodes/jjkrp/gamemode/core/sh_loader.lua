-- JJK RP : chargeur de modules
-- Chaque module est un dossier dans gamemode/modules/<nom>/.
-- Préfixes : sh_ = partagé, sv_ = serveur, cl_ = client.
-- Ordre : dossiers triés alphabétiquement, puis sh_ -> sv_ -> cl_.
-- Une erreur dans un fichier est journalisée sans bloquer les autres.

JJKRP.Loader = JJKRP.Loader or {}
JJKRP.Modules = JJKRP.Modules or {}

local BASE = JJKRP.Folder .. "/gamemode/modules/"

local function SafeInclude(path)
	local ok, err = pcall(include, path)
	if not ok then
		JJKRP.Log.Error("loader", "échec du chargement de " .. path .. " : " .. tostring(err))
	end
	return ok
end

local function LoadRealm(dir, prefix)
	local files = file.Find(dir .. prefix .. "*.lua", "LUA")
	table.sort(files)
	for _, f in ipairs(files) do
		local path = dir .. f
		if prefix == "sh_" then
			if SERVER then AddCSLuaFile(path) end
			SafeInclude(path)
		elseif prefix == "sv_" then
			if SERVER then SafeInclude(path) end
		elseif prefix == "cl_" then
			if SERVER then AddCSLuaFile(path) else SafeInclude(path) end
		end
	end
end

function JJKRP.Loader.LoadModule(name)
	local dir = BASE .. name .. "/"
	LoadRealm(dir, "sh_")
	LoadRealm(dir, "sv_")
	LoadRealm(dir, "cl_")
	JJKRP.Modules[name] = true
	JJKRP.Log.Debug("loader", "module chargé : " .. name)
end

function JJKRP.Loader.LoadAll()
	local _, dirs = file.Find(BASE .. "*", "LUA")
	table.sort(dirs)
	for _, name in ipairs(dirs) do
		JJKRP.Loader.LoadModule(name)
	end
	JJKRP.Log.Info("loader", #dirs .. " module(s) chargé(s)")
end
