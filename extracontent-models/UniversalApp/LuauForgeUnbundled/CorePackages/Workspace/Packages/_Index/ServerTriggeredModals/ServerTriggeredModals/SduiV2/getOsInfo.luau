local systemInfoProtocol = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/SystemInfoProtocol").SystemInfoProtocol

local v5 = { [Enum.Platform.IOS] = "iOS", [Enum.Platform.Android] = "Android" }

local function getOsInfo()
	local UserInputService = game:GetService("UserInputService")
	local v7 = v5[UserInputService:GetPlatform()]

	if v7 == nil then
		return nil
	end

	local success, result = pcall(function()
		return systemInfoProtocol.default:getSystemInfo({ systemInfoProtocol.InfoNames.SYSTEM_VERSION })
	end)

	if not success or typeof(result) ~= "table" then
		return nil
	end

	local systemVersion = result.systemVersion
	local v8

	if typeof(systemVersion) == "string" then
		v8 = string.match(systemVersion, "^%s*(%d+)")
	end

	if v8 == nil then
		return nil
	end

	return { osName = v7, osMajorVersion = v8 }
end

return getOsInfo
