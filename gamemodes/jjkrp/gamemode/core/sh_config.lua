-- JJK RP - configuration partagee

JJK.Config = JJK.Config or {}

JJK.Config.Defaults = {
	Debug = false,
	LogLevel = "info", -- debug | info | warn | error
	MaxCharactersPerPlayer = 3,
	NetMinInterval = 0.1, -- secondes minimum entre deux messages d'un meme type par joueur
	AutoSaveInterval = 300, -- secondes
}

function JJK.Config.Get(key)
	local v = JJK.Config.Overrides and JJK.Config.Overrides[key]
	if v ~= nil then return v end
	return JJK.Config.Defaults[key]
end

JJK.Config.Overrides = JJK.Config.Overrides or {}

function JJK.Config.Set(key, value)
	if JJK.Config.Defaults[key] == nil then
		error("JJK.Config.Set: cle inconnue " .. tostring(key), 2)
	end
	JJK.Config.Overrides[key] = value
end
