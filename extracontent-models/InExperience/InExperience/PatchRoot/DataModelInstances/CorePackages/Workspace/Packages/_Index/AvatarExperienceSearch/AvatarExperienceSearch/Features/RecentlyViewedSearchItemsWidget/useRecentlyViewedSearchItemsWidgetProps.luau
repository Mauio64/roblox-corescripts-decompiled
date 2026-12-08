local HttpService = game:GetService("HttpService")

local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")

local parent = AvatarExperienceSearch.Parent
local React = require(parent.React)
local RoactUtils = require(parent.RoactUtils)
local AXCommon = require(parent.AXCommon)
local Http = require(parent.Http)
local PerformFetch = Http.PerformFetch
local Http2 = require(parent.Http)
local RetrievalStatus = Http2.Enum.RetrievalStatus
local AvatarExperienceNavigation = require(parent.AvatarExperienceNavigation)
local AvatarScreen = AvatarExperienceNavigation.Enums.AvatarScreen
local IxpUtils = require(parent.IxpUtils)

local Navigation = require(parent.Navigation)
local useNavigation = Navigation.useNavigation
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local SearchLandingPageWidgetEnum = require(AvatarExperienceSearch.Enums.SearchLandingPageWidgetEnum)
local Counter = require(AvatarExperienceSearch.Enums.Counter)

local RecentlyViewedSearchItemsAppStorage = require(AvatarExperienceSearch.Utils.RecentlyViewedSearchItemsAppStorage)
local findItemInTryOnItems = AXCommon.Utils.findItemInTryOnItems

local GetFIntAXMaxRecentlyViewedSearchItemsInCarousel = require(AvatarExperienceSearch.Flags.GetFIntAXMaxRecentlyViewedSearchItemsInCarousel)
local AXRecentlyViewedSearchItemsIXPTest = AXCommon.Experiments.AXRecentlyViewedSearchItemsIXPTest

local function fn(p)
	return p.AvatarExperience.AvatarScene.OutfitTryOn.TryOnItems
end

local function fn2(p)
	return p.AvatarExperience.Common
end

local function fn3(p)
	local v = p.AvatarExperience.Common.Widgets.ContextWidgetInfo[SearchLandingPageWidgetEnum.RecentlyViewedItems]

	if v and v.Details and v.Details[SearchLandingPageWidgetEnum.RecentlyViewedItems] then
		return v.Details[SearchLandingPageWidgetEnum.RecentlyViewedItems].content
	end

	return {}
end

local function fn4(p, id, kind) -- 1 equivalent call inferred from this helper
	local v = nil

	if kind == "Asset" then
		v = p.AssetInfos[id]
	elseif kind == "Bundle" then
		v = p.BundleInfos[id]
	end

	return v and table.clone(v)
end

local function useRecentlyViewedSearchItemsWidgetProps(data)
	local ref = React.useRef(HttpService:GenerateGUID(true))
	local v = useNavigation()

	local fetchStatus = useSelector(function(p)
		return PerformFetch.GetStatus(p, ref.current)
	end)

	local v2 = useSelector(fn2)
	local v3 = useSelector(fn)

	local v4 = useSelector(fn3)

	local v5 = React.useMemo(function()
		return {
			isPositionTopVariant = IxpUtils.readTestVariable(AXRecentlyViewedSearchItemsIXPTest.EnabledTopVariant) or false,
			isGlobalSaveVariant = IxpUtils.readTestVariable(AXRecentlyViewedSearchItemsIXPTest.EnabledSaveInCatalog) or false
		}
	end, {})

	local ref2 = React.useRef(false)
	React.useEffect(function()
		if data.catalogAnalytics and v5 and not ref2.current then
			data.catalogAnalytics.sendAXCounterV2(Counter.RecentlyViewedEligibleUserEntered, {
				isPositionTopVariant = tostring(v5.isPositionTopVariant),
				isGlobalSaveVariant = tostring(v5.isGlobalSaveVariant)
			})

			ref2.current = true
		end
	end, { v5 })

	React.useEffect(function()
		local items = RecentlyViewedSearchItemsAppStorage.getItems()

		if #items > 0 and fetchStatus == RetrievalStatus.NotStarted and data.fetchSearchRecentlyViewed then
			data.fetchSearchRecentlyViewed(ref.current, items)
		end
	end, { fetchStatus, v2, data.fetchSearchRecentlyViewed })

	local v6 = React.useCallback(function(p, p2)
		if data.catalogAnalytics then
			data.catalogAnalytics.sendAXCounterV2(Counter.RecentlyViewedCarouselItemSelected, {
				position = tostring(p2),
				itemType = p.itemType,
				isPositionTopVariant = tostring(v5.isPositionTopVariant),
				isGlobalSaveVariant = tostring(v5.isGlobalSaveVariant)
			})
		end
	end, { data.catalogAnalytics, v5 })

	local v7 = React.useCallback(function(p, p2)
		return function()
			v6(p, p2)

			if data.toggleTryOn then
				local id = p.id

				if not id or findItemInTryOnItems(v3, id) == nil then
					data.toggleTryOn(p)
				end
			end

			v.navigate(AvatarScreen.SearchLandingFocusedWidgetPage, {
				widgetType = SearchLandingPageWidgetEnum.RecentlyViewedItems
			})
		end
	end, { v, data.toggleTryOn, v3, v6 })

	local items = React.useMemo(function()
		local result = {}

		for k, v8 in v4 do
			if #result >= GetFIntAXMaxRecentlyViewedSearchItemsInCarousel() then
				break
			end

			local v9 = fn4(v2, v8.id, v8.type) -- inferred equivalent call

			if not v9 then
				continue
			end

			v9.itemType = v8.type
			v9.onActivated = v7(v9, k)
			table.insert(result, v9)
		end

		return result
	end, { v2, v7, v4 })

	React.useEffect(function()
		if items and #items > 0 then
			IxpUtils.logExperimentExposure(AXRecentlyViewedSearchItemsIXPTest)
		end
	end, { items })

	return { items = items, fetchStatus = fetchStatus }
end

return useRecentlyViewedSearchItemsWidgetProps
