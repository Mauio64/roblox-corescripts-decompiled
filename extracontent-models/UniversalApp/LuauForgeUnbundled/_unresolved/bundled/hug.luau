local HttpService = game:GetService("HttpService")

local CorePackages = game:GetService("CorePackages")
local logging = require("@game/CorePackages/Workspace/Packages/AppCommonLib").Logging
local Promise = require(CorePackages.Packages.Promise)

local module = require("@luauforge/bundled/dJT")
local performFetch = require("@game/CorePackages/Workspace/Packages/Http").PerformFetch
local module2 = require("@luauforge/bundled/ejP")

local module3 = require("@luauforge/bundled/ehB")

local SetBundles = require("@game/CoreGui/RobloxGui/Modules/InspectAndBuy/Actions/SetBundles")
local module5 = require("@luauforge/bundled/fSv")
local module6 = require("@luauforge/bundled/ehk")
local module7 = require("@luauforge/bundled/fQU")
local recommendationsType = require("@luauforge/bundled/egQ").Enums.RecommendationsType
require("@luauforge/bundled/abe")

local module8 = require("@luauforge/bundled/ehz")
local module9 = require("@luauforge/bundled/ehA")
local module10 = require("@luauforge/bundled/eho")

local module11 = require("@luauforge/bundled/ejf")
local defineFastInt = game:DefineFastInt("AXRecommendedNoOfAllItems", 12)
local module12 = require("@luauforge/bundled/huh")

local defineFastInt2 = game:DefineFastInt("AXYouMayAlsoLikeCarouselNoOfItems", 25)

local AvatarExperienceCatalog = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCatalog")
local GetExperienceSourceLanguage = require("@game/CoreGui/RobloxGui/Modules/Feedback/Network/GetExperienceSourceLanguage")
local module15 = require("@luauforge/bundled/ehC")
local widgetConstants = AvatarExperienceCatalog.WidgetConstants
local reducerUtils = require("@luauforge/bundled/eaN").Utils.ReducerUtils
local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags")
local fFlagAXAvatarTabLooksYouMayAlsoLike = AvatarExperienceFlags.FFlagAXAvatarTabLooksYouMayAlsoLike
local fFlagAXEnableInventorySearch = AvatarExperienceFlags.FFlagAXEnableInventorySearch

require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon")

local function keyMapper(p2)
	return module6.RecommendedItemsKey .. tostring(p2)
end

local function fetchRecommendedItems(object, avatarEditorService, p2, p3, callback, callback2)
	local catalogSearchParams = CatalogSearchParams.new()
	catalogSearchParams.SalesTypeFilter = Enum.SalesTypeFilter.All
	catalogSearchParams.SortType = Enum.CatalogSortType.Relevance
	catalogSearchParams.CategoryFilter = Enum.CatalogCategoryFilter.Recommended
	catalogSearchParams.IncludeOffSale = false
	catalogSearchParams.SortAggregation = Enum.CatalogSortAggregation.AllTime
	catalogSearchParams.Limit = 120

	local success, result = pcall(function()
		return avatarEditorService:SearchCatalogAsync(catalogSearchParams)
	end)

	if success then
		local currentPage = result:GetCurrentPage()
		local v5 = defineFastInt
		local v6 = {}

		local v7 = {}
		local v8 = {}

		for k, v9 in currentPage do
			if not (k < v5 + 1) then
				continue
			end

			if v9.ItemType == module6.ItemType.Asset then
				table.insert(v6, v9)
			elseif v9.ItemType == module6.ItemType.Bundle then
				table.insert(v8, v9)
			end

			table.insert(v7, { itemType = v9.ItemType, id = v9.Id })
		end

		object:dispatch(module8(v6))
		object:dispatch(module9(v8))
		object:dispatch(module2(v7, p2, p3))
		callback(result)
	else
		logging.warn("GetRecommendedItems failure: " .. tostring(result))
		callback2({ HttpError = Enum.HttpError.OK })
	end
end

local function fetchMarketplaceSearchItems(object, object2, p2, p3, searchKeyword, p4, p5, p6)
	local catalogSearchParams = CatalogSearchParams.new()
	catalogSearchParams.SearchKeyword = searchKeyword
	catalogSearchParams.SalesTypeFilter = Enum.SalesTypeFilter.All
	catalogSearchParams.SortType = Enum.CatalogSortType.Relevance
	catalogSearchParams.CategoryFilter = Enum.CatalogCategoryFilter.None
	catalogSearchParams.IncludeOffSale = false
	catalogSearchParams.Limit = 30

	if p4 then
		catalogSearchParams.AssetTypes = { module7.AssetTypeIdStringToEnumValue(p4) }
	elseif p5 then
		catalogSearchParams.BundleTypes = { module7.bundleIdToEnum(p5) }
	end

	return Promise.new(function(callback, callback2)
		local success, result = pcall(function()
			return object2:SearchCatalogAsync(catalogSearchParams)
		end)

		if success then
			local tableToCamelCaseKeys = module7.tableToCamelCaseKeys(result:GetCurrentPage())

			local v5 = {}
			local tableToCamelCaseKeys2 = {}
			local tableToCamelCaseKeys3 = {}

			for k, tableToCamelCaseKey in tableToCamelCaseKeys do
				if p6 <= #v5 then
					break
				end

				if tableToCamelCaseKey.itemType == module6.ItemType.Asset then
					tableToCamelCaseKey.assetType = module6.AssetTypeIdStrings[tableToCamelCaseKey.assetType]
					table.insert(tableToCamelCaseKeys2, tableToCamelCaseKey)
				elseif tableToCamelCaseKey.itemType == module6.ItemType.Bundle then
					tableToCamelCaseKey.bundleType = module6.BundleTypeIdStrings[tableToCamelCaseKey.bundleType]
					table.insert(tableToCamelCaseKeys3, tableToCamelCaseKey)
				end

				table.insert(v5, {
					itemType = tableToCamelCaseKey.itemType,
					id = tableToCamelCaseKey.id
				})
			end

			object:dispatch(module8(tableToCamelCaseKeys2))
			object:dispatch(module9(tableToCamelCaseKeys3))
			object:dispatch(module2(v5, p2, p3))
			callback(v5)
		else
			logging.warn("GetRecommendedItems marketplace search failure: " .. tostring(result))
			callback2({ HttpError = Enum.HttpError.OK })
		end
	end)
end

local function fetchRecommendedLooks(object, p2, p3, p4, p5, p6)
	local looksFromWidgetListInfo, v5 = AvatarExperienceCatalog.Api.getLooksFromWidgetListInfo(
		p2,
		p5,
		nil,
		nil,
		"editor-tab:avatars"
	)

	return looksFromWidgetListInfo:andThen(function(p7)
		local v6 = {}

		for k, v8 in p7 and p7.widgets or {} do
			v6 = v8.content or {}
			break
		end

		if #v6 ~= 0 then
			return GetExperienceSourceLanguage.HydrateWidgetContent(p2, v6):andThen(function(p8)
				local hydratedContent = p8 and p8.responseBody and p8.responseBody.hydratedContent

				if not hydratedContent then
					object:dispatch(module2({}, p3, p4))
					return Promise.resolve({})
				end

				local look = widgetConstants.ContentType.Look
				local v8 = { [look] = {} }

				for k, v9 in hydratedContent do
					local kind = v9.type

					if not kind then
						continue
					end

					if not v8[kind] then
						v8[kind] = {}
					end

					v8[kind][tostring(v9.id)] = v9
				end

				local v9 = p6 or module6.NumRecommendedItems
				local v10 = {}

				for k, v11 in v6 do
					local id = tostring(v11.id)

					if v8[look][id] and #v10 < v9 then
						table.insert(v10, { id = id, itemType = module6.ItemType.Look })
					end
				end

				object:dispatch(module15(v8))
				object:dispatch(module2(v10, p3, p4))
				return Promise.resolve(v10)
			end, function(p8)
				logging.warn("GetRecommendedItems looks hydration failure: " .. tostring(p8))
				return Promise.reject({ HttpError = Enum.HttpError.OK })
			end)
		end

		object:dispatch(module2({}, p3, p4))
		return Promise.resolve({})
	end, function(p7)
		logging.warn("GetRecommendedItems looks widget failure: " .. tostring(p7))
		return Promise.reject({ HttpError = Enum.HttpError.OK })
	end)
end

return function(p2, p3, p4, p5)
	return function(p6, p7)
		module.isType(p2, "function", "GetRecommendedItems thunk expects networkImpl")
		module.isTypeOrNil(p3, "string", "GetRecommendedItems thunk expects assetTypeIdString")
		module.isType(p4, "string", "GetRecommendedItems thunk expects recommendationsType")

		if fFlagAXEnableInventorySearch then
			module.isTypeOrNil(p5, "string", "GetRecommendedItems thunk expects searchKeyword")
		end

		local v5

		if module12.isEnabled() then
			v5 = module10.readTestVariable(module12.EnableAvatarEditorRecommendationCarousel)
		else
			v5 = nil
		end

		if not p4 or p4 == recommendationsType.None then
			return nil
		end

		local v6 = p3
		local v7 = p3
		local flag

		if p4 == recommendationsType.Asset then
			flag = true
		else
			v6 = p4
			flag = false

			if p4 == recommendationsType.BodyParts then
				v7 = module6.BundleTypeIdStrings.BodyParts
			elseif p4 == recommendationsType.AvatarAnimations then
				v7 = module6.BundleTypeIdStrings.Animations
			elseif p4 == recommendationsType.Shoes then
				v7 = module6.BundleTypeIdStrings.Shoes
			elseif p4 == recommendationsType.DynamicHeads then
				v7 = module6.BundleTypeIdStrings.DynamicHead
			end
		end

		if fFlagAXEnableInventorySearch and p5 then
			local marketplaceSearchRecommendedKey = module7.getMarketplaceSearchRecommendedKey(v6, p5)
			local recommendedItemsKey = reducerUtils.generateRecommendedItemsKey(
				marketplaceSearchRecommendedKey,
				p4
			)
			local v8

			if v5 then
				v8 = defineFastInt2
			else
				v8 = if p4 == recommendationsType.All then defineFastInt else module6.NumRecommendedItems
			end

			local v9

			if p4 == recommendationsType.AvatarLooks then
				v9 = module6.BundleTypeIdStrings.BodyParts
			elseif flag or p4 == recommendationsType.All or p4 == recommendationsType.Widget then
				v9 = nil
			else
				v9 = v7
			end

			return performFetch.Single(
				module6.RecommendedItemsKey .. tostring(recommendedItemsKey),
				function(p8)
					return fetchMarketplaceSearchItems(
						p8,
						p7.avatarEditorService,
						marketplaceSearchRecommendedKey,
						p4,
						p5,
						if flag then p3 else nil,
						v9,
						v8
					)
				end
			)(p6)
		end

		if fFlagAXAvatarTabLooksYouMayAlsoLike and module11() and p4 == recommendationsType.AvatarLooks then
			local recommendedItemsKey = reducerUtils.generateRecommendedItemsKey(v6, p4)
			return performFetch.Single(
				module6.RecommendedItemsKey .. tostring(recommendedItemsKey),
				function(p8)
					return fetchRecommendedLooks(
						p8,
						p2,
						v6,
						p4,
						HttpService:GenerateGUID(false),
						if v5 then defineFastInt2 else nil
					)
				end
			)(p6)
		end

		if module11() and p4 == recommendationsType.All then
			local avatarEditorService = p7.avatarEditorService

			return Promise.new(function(p8, p9)
				return performFetch.Single(module6.RecommendedItemsKey .. tostring(v6), function(p10)
					return fetchRecommendedItems(p10, avatarEditorService, v6, p4, p8, p9)
				end)(p6)
			end)
		end

		return performFetch.Single(module6.RecommendedItemsKey .. tostring(v6), function(object)
			local v9 = if v5 then defineFastInt2 else nil
			return module5.GetRecommendations(p2, v7, flag, v9):andThen(function(p8)
				local data = p8 and p8.responseBody and p8.responseBody.data

				if not data then
					logging.warn("Response from GetRecommendations with recommendationId of " .. tostring(v7) .. " is malformed!")

					return Promise.reject({ HttpError = Enum.HttpError.OK })
				end

				if flag then
					object:dispatch(module3(data, p3))
				else
					object:dispatch(SetBundles(data))
				end

				if module11() then
					object:dispatch(module2(data, v6, p4))
				else
					object:dispatch(module2(data, v6))
				end

				return Promise.resolve(data)
			end)
		end)(p6)
	end
end
