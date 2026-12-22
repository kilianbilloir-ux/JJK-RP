-- JJK RP : journalisation

JJKRP.Log = JJKRP.Log or {}

local LEVELS = { DEBUG = 1, INFO = 2, WARN = 3, ERROR = 4 }
local COLORS = {
	DEBUG = Color(150, 150, 150),
	INFO  = Color(120, 200, 255),
	WARN  = Color(255, 200, 80),
	ERROR = Color(255, 90, 90),
}

local function Write(level, scope, msg)
	local min = JJKRP.Config.Get("Debug") and 1 or JJKRP.Config.Get("LogLevel")
	if LEVELS[level] < min then return end

	local line = string.format("[%s][JJKRP][%s][%s] %s", os.date("%H:%M:%S"), level, tostring(scope), tostring(msg))
	if level == "ERROR" then
		ErrorNoHalt(line .. "\n")
	else
		MsgC(COLORS[level], line .. "\n")
	end
end

function JJKRP.Log.Debug(scope, msg) Write("DEBUG", scope, msg) end
function JJKRP.Log.Info(scope, msg)  Write("INFO",  scope, msg) end
function JJKRP.Log.Warn(scope, msg)  Write("WARN",  scope, msg) end
function JJKRP.Log.Error(scope, msg) Write("ERROR", scope, msg) end
