-- JJK RP : point d'entrée partagé (serveur + client)

GM.Name    = "JJK RP"
GM.Author  = "JJK RP Team"
GM.Website = ""

DeriveGamemode("base")

JJKRP = JJKRP or {}
JJKRP.Version = "0.1.0"
JJKRP.Folder  = GM.FolderName

local function IncludeShared(path)
	if SERVER then AddCSLuaFile(path) end
	return include(path)
end

-- Ordre fixe du noyau : config -> logs -> réseau -> base de données -> modules
IncludeShared("core/sh_config.lua")
IncludeShared("core/sh_log.lua")
IncludeShared("core/sh_net.lua")
if SERVER then
	include("core/sv_db.lua")
	include("core/sv_migrations.lua")
	JJKRP.DB.Migrate()
end
IncludeShared("core/sh_loader.lua")

JJKRP.Loader.LoadAll()
JJKRP.Log.Info("core", "JJK RP v" .. JJKRP.Version .. " chargé (" .. (SERVER and "serveur" or "client") .. ")")
