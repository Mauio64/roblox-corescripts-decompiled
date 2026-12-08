local RunService = game:GetService("RunService")

local defineFastInt = game:DefineFastInt("VoiceDebugTabMinEngineVersion", 0)
local IsVoiceDebugTabEngineVersionSupported = {}

function IsVoiceDebugTabEngineVersionSupported.isEngineVersionAtLeast(value: string, p: number): boolean
	if p <= 0 then
		return true
	end

	local v = tonumber(string.match(value, "%.(%d+)%."))
	return v ~= nil and p <= v
end

function IsVoiceDebugTabEngineVersionSupported.get(): boolean
	local robloxVersion = RunService:GetRobloxVersion()
	local v = defineFastInt

	if v <= 0 then
		return true
	end

	local v2 = tonumber(string.match(robloxVersion, "%.(%d+)%."))
	return v2 ~= nil and v <= v2
end

return IsVoiceDebugTabEngineVersionSupported
