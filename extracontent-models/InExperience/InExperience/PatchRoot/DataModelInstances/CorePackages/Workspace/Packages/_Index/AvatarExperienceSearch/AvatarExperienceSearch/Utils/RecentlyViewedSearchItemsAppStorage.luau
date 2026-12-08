local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")

local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")

local parent = AvatarExperienceSearch.Parent
local AXCommon = require(parent.AXCommon)
local Dash = require(parent.Dash)
local Loggers = require(parent.Loggers)
local mutedError = Loggers.mutedError

local SafeAppStorageService = AXCommon.Lib.SafeAppStorageService
local getLocalUserId = require(script.Parent.getLocalUserId)

local GetFIntAXMaxRecentlyViewedSearchItems = require(AvatarExperienceSearch.Flags.GetFIntAXMaxRecentlyViewedSearchItems)

local function getUserId() -- 2 equivalent calls inferred from this helper
	return getLocalUserId(Players) or "defaultUserId"
end

local function getItems()
	local userId = getUserId() -- inferred equivalent call
	local item = SafeAppStorageService.getItem("AXMarketplaceRecentlyViewedItems")
	local v = (not item or item == "") and "{}" or item
	local items = {}
	local success, result = pcall(function()
		local jsonDecode = HttpService:JSONDecode(v)

		if jsonDecode.userId == userId then
			items = jsonDecode.items
		end
	end)

	if success == false then
		mutedError(`RecentlyViewedSearchItemsAppStorage getItems JSONDecode error: {result}`)
	end

	return items
end

local function removeItem(p: string, p2: string) -- 2 equivalent calls inferred from this helper
	local items = getItems()
	return Dash.filter(items, function(p3): boolean
		return p3.id ~= p or p3.itemType ~= p2
	end)
end

local function saveItems(items) -- 2 equivalent calls inferred from this helper
	local userId = getUserId() -- inferred equivalent call
	local success, result = pcall(function()
		local jsonEncode = HttpService:JSONEncode({ userId = userId, items = items })
		SafeAppStorageService.setItem("AXMarketplaceRecentlyViewedItems", jsonEncode)
		SafeAppStorageService.flush()
	end)

	if success == false then
		mutedError(`RecentlyViewedSearchItemsAppStorage saveItems JSONEncode error: {result}`)
	end
end

local RecentlyViewedSearchItemsAppStorage = {}

function RecentlyViewedSearchItemsAppStorage.clearItems()
	SafeAppStorageService.setItem("AXMarketplaceRecentlyViewedItems", "{}")
	SafeAppStorageService.flush()
end

function RecentlyViewedSearchItemsAppStorage.getItems()
	return getItems()
end

function RecentlyViewedSearchItemsAppStorage.removeItem(p: string, p2: string)
	local items = removeItem(p, p2) -- inferred equivalent call
	saveItems(items) -- inferred equivalent call
	return items
end

function RecentlyViewedSearchItemsAppStorage.addItem(id: string, itemType: string)
	local items = removeItem(id, itemType) -- inferred equivalent call
	table.insert(items, 1, { id = id, itemType = itemType })

	if #items > GetFIntAXMaxRecentlyViewedSearchItems() then
		table.remove(items)
	end

	saveItems(items) -- inferred equivalent call
	return items
end

return RecentlyViewedSearchItemsAppStorage
