local parent = script:FindFirstAncestor("ServerTriggeredModals").Parent

local SystemInfoProtocol = require(parent.SystemInfoProtocol)
local systemInfoProtocol = SystemInfoProtocol.SystemInfoProtocol

local v = { [Enum.Platform.IOS] = "iOS", [Enum.Platform.Android] = "Android" }

local function getOsInfo()
	local UserInputService = game:GetService("UserInputService")
	local osName = v[UserInputService:GetPlatform()]

	if osName == nil then
		return nil
	end

	local success, result = pcall(function()
		return systemInfoProtocol.default:getSystemInfo({ systemInfoProtocol.InfoNames.SYSTEM_VERSION })
	end)

	if not success or typeof(result) ~= "table" then
		return nil
	end

	local systemVersion = result.systemVersion
	local osMajorVersion

	if typeof(systemVersion) == "string" then
		osMajorVersion = string.match(systemVersion, "^%s*(%d+)")
	end

	if osMajorVersion == nil then
		return nil
	end

	return { osName = osName, osMajorVersion = osMajorVersion }
end

return getOsInfo
