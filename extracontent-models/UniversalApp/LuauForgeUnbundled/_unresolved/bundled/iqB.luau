local HttpService = game:GetService("HttpService")
local AppStorageService = game:GetService("AppStorageService")

local logger = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChatNetworking/Loggers").Logger

local function read()
	local result = {}
	local success, item = pcall(
		AppStorageService.GetItem,
		AppStorageService,
		"UserIdToThemeIconSnapshotDay"
	)

	if not success or type(item) ~= "string" or item == "" then
		return result
	end

	local success2, result2 = pcall(HttpService.JSONDecode, HttpService, item)

	if not success2 or type(result2) ~= "table" then
		return result
	end

	for k, v5 in result2 do
		if not (type(k) == "string" and type(v5) == "number") then
			continue
		end

		result[k] = v5
	end

	return result
end

return {
	STORAGE_KEY = "UserIdToThemeIconSnapshotDay",
	wasSentOnDay = function(p2, p3): boolean
		return read()[tostring(p2)] == p3
	end,
	markSentOnDay = function(p2, p3)
		local v5 = {}

		for k, v6 in read() do
			if v6 == p3 then
				v5[k] = v6
			end
		end

		v5[tostring(p2)] = p3

		local success, result = pcall(function()
			AppStorageService:SetItem("UserIdToThemeIconSnapshotDay", HttpService:JSONEncode(v5))
			AppStorageService:Flush()
		end)

		if not success then
			logger:warning("[ThemeIconSnapshot] Failed to save the snapshot day: " .. tostring(result))
		end

		return success
	end
}
