-- JJK RP - journalisation

JJK.Log = JJK.Log or {}

local LEVELS = { debug = 1, info = 2, warn = 3, error = 4 }

local function threshold()
	if JJK.Config.Get("Debug") then return LEVELS.debug end
	return LEVELS[JJK.Config.Get("LogLevel")] or LEVELS.info
end

local function write(level, module, fmt, ...)
	if LEVELS[level] < threshold() then return end
	local ok, msg = pcall(string.format, fmt, ...)
	if not ok then msg = tostring(fmt) end
	local side = SERVER and "SV" or "CL"
	local line = string.format("[JJK][%s][%s][%s] %s\n", side, string.upper(level), module, msg)
	if level == "error" or level == "warn" then
		MsgC(Color(255, 90, 90), line)
	else
		MsgC(Color(180, 140, 255), line)
	end
end

function JJK.Log.Debug(module, fmt, ...) write("debug", module, fmt, ...) end
function JJK.Log.Info(module, fmt, ...) write("info", module, fmt, ...) end
function JJK.Log.Warn(module, fmt, ...) write("warn", module, fmt, ...) end
function JJK.Log.Error(module, fmt, ...) write("error", module, fmt, ...) end
