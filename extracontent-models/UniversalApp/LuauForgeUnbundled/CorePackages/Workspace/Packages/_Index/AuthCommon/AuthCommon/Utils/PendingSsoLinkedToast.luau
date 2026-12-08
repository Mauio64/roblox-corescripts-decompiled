local HttpService = game:GetService("HttpService")

local AppStorageUtilities = require("@game/CorePackages/Workspace/Packages/_Index/AuthCommon/AuthCommon/Utils/AppStorageUtilities")

local v5 = { google = true, apple = true }

local function isStringKeyed(items): boolean
	for k in items do
		if type(k) ~= "string" then
			return false
		end
	end

	return true
end

local function readMetadataMap()
	local success, result = pcall(function()
		local accountSwitcherMetadataMap = AppStorageUtilities.getAccountSwitcherMetadataMap()

		if accountSwitcherMetadataMap == nil or accountSwitcherMetadataMap == "" then
			return {}
		end

		return HttpService:JSONDecode(accountSwitcherMetadataMap)
	end)

	if not success or type(result) ~= "table" then
		return nil
	end

	local flag = true
	local flag2

	for k in result do
		if type(k) ~= "string" then
			flag2 = false
			flag = false
			break
		end
	end

	if flag then
		flag2 = true
	end

	if flag2 then
		return result
	end

	return nil
end

local function writeMetadataMap(items)
	pcall(function()
		AppStorageUtilities.setAccountSwitcherMetadataMap(next(items) == nil and "" or HttpService:JSONEncode(items))

		AppStorageUtilities.flush()
	end)
end

local function toFreshProvider(p2)
	if type(p2) ~= "table" then
		return nil
	end

	local provider = p2.provider
	local queuedAt = p2.queuedAt

	if type(provider) ~= "string" or not v5[provider] or type(queuedAt) ~= "number" then
		return nil
	end

	local v6 = os.time() - queuedAt

	if v6 < 0 or v6 > 600 then
		return nil
	end

	return provider
end

return {
	queue = function(p2)
		local success, result = pcall(function()
			local accountSwitcherMetadataMap = AppStorageUtilities.getAccountSwitcherMetadataMap()

			if accountSwitcherMetadataMap == nil or accountSwitcherMetadataMap == "" then
				return {}
			end

			return HttpService:JSONDecode(accountSwitcherMetadataMap)
		end)

		if success and type(result) == "table" then
			local flag = true
			local v6

			for k in result do
				if type(k) ~= "string" then
					v6 = false
					flag = false
					break
				end
			end

			if flag then
				v6 = true
			end

			if not v6 then
				result = nil
			end
		else
			result = nil
		end

		if result == nil then
			return
		end

		result.PendingSsoLinkedToast = { provider = p2, queuedAt = os.time() }
		pcall(function()
			AppStorageUtilities.setAccountSwitcherMetadataMap(next(result) == nil and "" or HttpService:JSONEncode(result))

			AppStorageUtilities.flush()
		end)
	end,
	clear = function()
		local success, result = pcall(function()
			local accountSwitcherMetadataMap = AppStorageUtilities.getAccountSwitcherMetadataMap()

			if accountSwitcherMetadataMap == nil or accountSwitcherMetadataMap == "" then
				return {}
			end

			return HttpService:JSONDecode(accountSwitcherMetadataMap)
		end)

		if success and type(result) == "table" then
			local flag = true
			local v6

			for k in result do
				if type(k) ~= "string" then
					v6 = false
					flag = false
					break
				end
			end

			if flag then
				v6 = true
			end

			if not v6 then
				result = nil
			end
		else
			result = nil
		end

		if result == nil or result.PendingSsoLinkedToast == nil then
			return
		end

		result.PendingSsoLinkedToast = nil
		pcall(function()
			AppStorageUtilities.setAccountSwitcherMetadataMap(next(result) == nil and "" or HttpService:JSONEncode(result))

			AppStorageUtilities.flush()
		end)
	end,
	consume = function()
		local success, result = pcall(function()
			local accountSwitcherMetadataMap = AppStorageUtilities.getAccountSwitcherMetadataMap()

			if accountSwitcherMetadataMap == nil or accountSwitcherMetadataMap == "" then
				return {}
			end

			return HttpService:JSONDecode(accountSwitcherMetadataMap)
		end)

		if success and type(result) == "table" then
			local flag = true
			local v6

			for k in result do
				if type(k) ~= "string" then
					v6 = false
					flag = false
					break
				end
			end

			if flag then
				v6 = true
			end

			if not v6 then
				result = nil
			end
		else
			result = nil
		end

		local pendingSsoLinkedToast = if result then result.PendingSsoLinkedToast else nil

		if pendingSsoLinkedToast == nil then
			return nil
		end

		local success2, result2 = pcall(function()
			local accountSwitcherMetadataMap = AppStorageUtilities.getAccountSwitcherMetadataMap()

			if accountSwitcherMetadataMap == nil or accountSwitcherMetadataMap == "" then
				return {}
			end

			return HttpService:JSONDecode(accountSwitcherMetadataMap)
		end)

		if success2 and type(result2) == "table" then
			local flag = true
			local v6

			for k in result2 do
				if type(k) ~= "string" then
					v6 = false
					flag = false
					break
				end
			end

			if flag then
				v6 = true
			end

			if not v6 then
				result2 = nil
			end
		else
			result2 = nil
		end

		if result2 ~= nil and result2.PendingSsoLinkedToast ~= nil then
			result2.PendingSsoLinkedToast = nil
			pcall(function()
				AppStorageUtilities.setAccountSwitcherMetadataMap(next(result2) == nil and "" or HttpService:JSONEncode(result2))

				AppStorageUtilities.flush()
			end)
		end

		if type(pendingSsoLinkedToast) ~= "table" then
			return nil
		end

		local provider = pendingSsoLinkedToast.provider
		local queuedAt = pendingSsoLinkedToast.queuedAt

		if type(provider) ~= "string" or not v5[provider] or type(queuedAt) ~= "number" then
			return nil
		end

		local v6 = os.time() - queuedAt

		if v6 < 0 or v6 > 600 then
			return nil
		end

		return provider
	end
}
