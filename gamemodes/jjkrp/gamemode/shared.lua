-- JJK RP : point d'entrée partagé (serveur + client)

GM.Name    = "JJK RP"
GM.Author  = "JJK RP Team"
GM.Website = ""

DeriveGamemode("base")

JJKRP = JJKRP or {}
JJKRP.Version = "0.1.0"
JJKRP.Folder  = GM.FolderName

-- Inclut un fichier partagé et l'envoie au client depuis le serveur
local function IncludeShared(path)
	if SERVER then AddCSLuaFile(path) end
	return include(path)
end

-- Ordre fixe : la config et les logs avant tout le reste
IncludeShared("core/sh_config.lua")
IncludeShared("core/sh_log.lua")
IncludeShared("core/sh_loader.lua")

JJKRP.Loader.LoadAll()
JJKRP.Log.Info("core", "JJK RP v" .. JJKRP.Version .. " chargé (" .. (SERVER and "serveur" or "client") .. ")")
