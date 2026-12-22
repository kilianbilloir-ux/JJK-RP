-- JJK RP - chargeur de modules
-- Convention : gamemode/modules/<nom>/{sh_,sv_,cl_}*.lua
-- Un echec de chargement est journalise et n'arrete pas les autres modules.

JJK.Modules = JJK.Modules or {}
JJK.Modules.Loaded = JJK.Modules.Loaded or {}

local BASE = (GM or GAMEMODE).FolderName .. "/gamemode/modules/"

local function safeInclude(path)
	local ok, err = pcall(include, path)
	if not ok then
		JJK.Log.Error("modules", "echec include %s : %s", path, tostring(err))
	end
	return ok
end

function JJK.Modules.LoadAll()
	local _, dirs = file.Find(BASE .. "*", "LUA")
	table.sort(dirs)
	for _, name in ipairs(dirs) do
		JJK.Modules.Load(name)
	end
end

function JJK.Modules.Load(name)
	if JJK.Modules.Loaded[name] then return end
	local dir = BASE .. name .. "/"
	local files = file.Find(dir .. "*.lua", "LUA")
	table.sort(files)

	for _, f in ipairs(files) do
		local prefix = string.sub(f, 1, 3)
		local path = "modules/" .. name .. "/" .. f
		if prefix == "sh_" then
			if SERVER then AddCSLuaFile(path) end
			safeInclude(path)
		elseif prefix == "sv_" then
			if SERVER then safeInclude(path) end
		elseif prefix == "cl_" then
			if SERVER then AddCSLuaFile(path) else safeInclude(path) end
		end
	end

	JJK.Modules.Loaded[name] = true
	JJK.Log.Info("modules", "module charge : %s (%d fichiers)", name, #files)
end
