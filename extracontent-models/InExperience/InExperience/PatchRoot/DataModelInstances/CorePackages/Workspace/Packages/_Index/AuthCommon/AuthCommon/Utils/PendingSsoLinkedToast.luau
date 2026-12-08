local AuthCommon = script:FindFirstAncestor("AuthCommon")
local HttpService = game:GetService("HttpService")

local AppStorageUtilities = require(AuthCommon.Utils.AppStorageUtilities)

local v = { google = true, apple = true }

local function isStringKeyed(result): boolean -- 5 equivalent calls inferred from this helper
	for k in result do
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

	if success and type(result) == "table" and isStringKeyed(result) then -- inferred equivalent call
		return result
	end

	return nil
end

local function writeMetadataMap(result) -- 3 equivalent calls inferred from this helper
	pcall(function()
		AppStorageUtilities.setAccountSwitcherMetadataMap(next(result) == nil and "" or HttpService:JSONEncode(result))

		AppStorageUtilities.flush()
	end)
end

local function toFreshProvider(pendingSsoLinkedToast) -- 1 equivalent call inferred from this helper
	if type(pendingSsoLinkedToast) ~= "table" then
		return nil
	end

	local provider = pendingSsoLinkedToast.provider
	local queuedAt = pendingSsoLinkedToast.queuedAt

	if type(provider) ~= "string" or not v[provider] or type(queuedAt) ~= "number" then
		return nil
	end

	local v2 = os.time() - queuedAt
	return if not (v2 < 0 or v2 > 600) then provider else nil
end

local PendingSsoLinkedToast = {}

function PendingSsoLinkedToast.queue(provider: string)
	local success, result = pcall(function()
		local accountSwitcherMetadataMap = AppStorageUtilities.getAccountSwitcherMetadataMap()

		if accountSwitcherMetadataMap == nil or accountSwitcherMetadataMap == "" then
			return {}
		end

		return HttpService:JSONDecode(accountSwitcherMetadataMap)
	end)

	if success and type(result) == "table" then
		if not isStringKeyed(result) then -- inferred equivalent call
			result = nil
		end
	else
		result = nil
	end

	if result == nil then
		return
	end

	result.PendingSsoLinkedToast = { provider = provider, queuedAt = os.time() }
	writeMetadataMap(result) -- inferred equivalent call
end

function PendingSsoLinkedToast.clear()
	local success, result = pcall(function()
		local accountSwitcherMetadataMap = AppStorageUtilities.getAccountSwitcherMetadataMap()

		if accountSwitcherMetadataMap == nil or accountSwitcherMetadataMap == "" then
			return {}
		end

		return HttpService:JSONDecode(accountSwitcherMetadataMap)
	end)

	if success and type(result) == "table" then
		if not isStringKeyed(result) then -- inferred equivalent call
			result = nil
		end
	else
		result = nil
	end

	if result == nil or result.PendingSsoLinkedToast == nil then
		return
	end

	result.PendingSsoLinkedToast = nil
	writeMetadataMap(result) -- inferred equivalent call
end

function PendingSsoLinkedToast.consume()
	local function fn()
		local accountSwitcherMetadataMap = AppStorageUtilities.getAccountSwitcherMetadataMap()

		if accountSwitcherMetadataMap == nil or accountSwitcherMetadataMap == "" then
			return {}
		end

		return HttpService:JSONDecode(accountSwitcherMetadataMap)
	end

	local success, result = pcall(fn)

	if success and type(result) == "table" then
		if not isStringKeyed(result) then -- inferred equivalent call
			result = nil
		end
	else
		result = nil
	end

	local pendingSsoLinkedToast

	if result then
		pendingSsoLinkedToast = result.PendingSsoLinkedToast
	end

	if pendingSsoLinkedToast == nil then
		return nil
	end

	local success2, result2 = pcall(fn)

	if success2 and type(result2) == "table" then
		if not isStringKeyed(result2) then -- inferred equivalent call
			result2 = nil
		end
	else
		result2 = nil
	end

	if result2 ~= nil and result2.PendingSsoLinkedToast ~= nil then
		result2.PendingSsoLinkedToast = nil
		writeMetadataMap(result2) -- inferred equivalent call
	end

	return toFreshProvider(pendingSsoLinkedToast) -- inferred equivalent call
end

return PendingSsoLinkedToast
