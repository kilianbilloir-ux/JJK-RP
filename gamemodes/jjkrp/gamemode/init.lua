-- JJK RP - init.lua (SERVEUR)

AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
AddCSLuaFile("core/sh_config.lua")
AddCSLuaFile("core/sh_log.lua")
AddCSLuaFile("core/sh_modules.lua")

include("shared.lua")
include("core/sv_network.lua")
include("core/sv_database.lua")

-- Chargement automatique des modules (dossier modules/<nom>/).
JJK.Modules.LoadAll()

function GM:Initialize()
	JJK.Log.Info("core", "Gamemode serveur initialise")
	JJK.DB.Init()
end

function GM:ShutDown()
	JJK.Log.Info("core", "Arret du serveur")
	hook.Run("JJK_BeforeShutdown")
end
