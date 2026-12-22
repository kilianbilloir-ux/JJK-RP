-- JJK RP - shared.lua
-- Point d'entree partage (serveur + client). Defini le namespace global JJK.

GM.Name = "JJK RP"
GM.Author = "JJK RP Team"
GM.Email = ""
GM.Website = "https://github.com/kilianbilloir-ux/JJK-RP"
GM.Version = "0.1.0-dev"

DeriveGamemode("base")

JJK = JJK or {}
JJK.Version = GM.Version
JJK.Prefix = "JJK"
JJK.Modules = JJK.Modules or {}

-- Charge le noyau partage dans un ordre deterministe.
include("core/sh_config.lua")
include("core/sh_log.lua")
include("core/sh_modules.lua")

JJK.Log.Info("core", "shared.lua charge (version %s)", JJK.Version)
