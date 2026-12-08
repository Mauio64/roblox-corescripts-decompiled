local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local useSelector = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useSelector

local Responsive = require("@game/CorePackages/Workspace/Packages/Responsive")
local breakpointConfig = Responsive.BreakpointConfig
local screenSizeImpressionsTracker = require("@luauforge/bundled/ezb").ScreenSizeImpressionsTracker
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums").AppPage
local searchTypes = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums").SearchTypes
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local module2 = require("@luauforge/bundled/ezH")
local collectionItemSize = module2.CollectionViewTypes.CollectionItemSize
local usePageSideMargin = module2.usePageSideMargin
require(CorePackages.Packages.Foundation)
local module3 = require("@luauforge/bundled/abd")
local useGetPersonalizationSettingItem = module3.Hooks.useGetPersonalizationSettingItem
local socialPersonalizationSurfaceKeys = module3.Enums.SocialPersonalizationSurfaceKeys

local modules = require("@luauforge/bundled/dDf").Modules
local omniFeedProps = modules.Personalization.OmniFeed.OmniFeedProps

local searchSelectionTypeHeader = modules.LuaApp.Components.Search.SearchTypeSelection.SearchSelectionTypeHeader
local useUpdateFeedItemRenderedRows = modules.Personalization.OmniFeed.DataStore.useUpdateFeedItemRenderedRows

local module4 = require("@luauforge/bundled/ezD")
local analytics = module4.Analytics.Analytics

local fireImpressionEvent = module4.Analytics.fireImpressionEvent

local module5 = require("@luauforge/bundled/ezC")

local fFlagLuaAppLayoutParamsInContext = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagLuaAppLayoutParamsInContext
local fFlagLuaAppCompositionAlways = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagLuaAppCompositionAlways

local fFlagLuaAppCompositionPlayerGrid = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagLuaAppCompositionPlayerGrid

local fFlagLuaAppSearchPeopleUnifiedSchemaFields = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagLuaAppSearchPeopleUnifiedSchemaFields
local defineFastFlag = game:DefineFastFlag("LuaAppUserSearchGridReactiveContainer", false)

local fFlagUserSearchResultsHeaderEnabled = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagUserSearchResultsHeaderEnabled

local search_Omnisearch_People = socialPersonalizationSurfaceKeys.Search_Omnisearch_People

local function openPersonalizationSettings(p2)
	local module6 = require("@luauforge/bundled/ipe")
	module6.openAccountSettings(module6.Page.PersonalizedRecommendations, {
		surfaceKey = p2
	})
end

local function UserSearchGridFeedItem(data)
	local ref = React.useRef(nil)

	local v5 = fFlagLuaAppCompositionAlways and true or data[omniFeedProps.key].appCompositionEnabled

	local v6 = useSelector(function(p2)
		return p2.UsersSearchResults[data.searchUuid]
	end)

	local v7 = useSelector(function(p2)
		return p2.ScreenSize
	end)
	local v8

	if not fFlagLuaAppCompositionAlways then
		if fFlagLuaAppLayoutParamsInContext then
			local sduiContext = data[omniFeedProps.key].sduiContext

			local xSmall = collectionItemSize.XSmall
			local v9 = React.useCallback(function(p2)
				return sduiContext.getPageLayoutConfig(xSmall)(p2).sideMargin
			end, { xSmall, sduiContext.getPageLayoutConfig })
			v8 = SignalsReact.useSignalState(v9)
		else
			v8 = usePageSideMargin(data[omniFeedProps.key].verticalScrollingFrameRef.current)
		end
	end

	local v9

	if fFlagUserSearchResultsHeaderEnabled then
		local v10 = useGetPersonalizationSettingItem({
			surfaceKey = search_Omnisearch_People,
			openPersonalizationSettings = openPersonalizationSettings
		})

		v9 = React.useMemo(function()
			if v10 then
				return { v10 }
			end

			return nil
		end, { v10 })
	end

	local setState = nil
	local state

	if defineFastFlag then
		state, setState = React.useState(nil)
	elseif ref and ref.current then
		state = ref.current.AbsoluteSize or nil
	end

	local v10

	if v5 then
		v10 = not (state and state.X > 0) and 0 or state.X
	else
		v10 = not (state and state.X > 0) and 0 or state.X - 2 * v8
	end

	local vector2 = Vector2.new(v10, v7.Y)
	local feedItemPosition

	if fFlagLuaAppSearchPeopleUnifiedSchemaFields then
		feedItemPosition = data[omniFeedProps.key].feedItemPosition
	end

	local v13 = {
		userSearchSessionId = data.searchUuid,
		sortPosition = if fFlagLuaAppSearchPeopleUnifiedSchemaFields then feedItemPosition else nil,
		sortId = 0,
		pageContext = 0
	}

	local v15 = if fFlagLuaAppSearchPeopleUnifiedSchemaFields then data.topicId else nil
	v13.sortId = v15
	local v16 = if fFlagLuaAppSearchPeopleUnifiedSchemaFields then data[omniFeedProps.key].appPage else nil
	v13.pageContext = v16
	local v17 = analytics({ infoForAllEvents = v13 })

	local v18 = v7.X >= breakpointConfig.getMinWidthFor(Responsive.Keys.Large)
	local v19 = v7.X < breakpointConfig.getMinWidthFor(Responsive.Keys.Small)
	local v20 = (v18 or v19) and 1 or data.topicLayoutData.numOfRows

	if v20 < 0 then
		v20 = nil
	end

	local state2, setState2 = React.useState(1)
	local function fn(p2)
		setState2(p2)
	end

	if not fFlagLuaAppSearchPeopleUnifiedSchemaFields then
		feedItemPosition = data[omniFeedProps.key].feedItemPosition
	end

	local v21 = v6 and v6.entries and #v6.entries or 0

	local v22 = not (v21 and state2 and state2 > 0) and 0 or math.ceil(v21 / state2)

	if v20 and not (v20 < 0 or v22 < v20) then
		v22 = v20
	end

	local feedItemStartRow = data[omniFeedProps.key].feedItemStartRow
	useUpdateFeedItemRenderedRows(appPage.SearchPage, data.searchUuid, feedItemPosition, v22)

	local v23 = React.useCallback(function(p2)
		fireImpressionEvent({
			impressions = p2,
			entries = v6 and v6.entries or nil,
			startRowNumber = feedItemStartRow,
			itemsPerRow = state2
		}, v17.fireAnalyticsEvent)
	end, { v6, feedItemStartRow, state2, v17.fireAnalyticsEvent })

	local createElement = React.createElement
	local v25 = {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ref = ref,
		[React.Change.AbsoluteSize] = defineFastFlag and function(p2)
			setState(p2.AbsoluteSize)
		end or nil
	}

	local children = {
		Layout = React.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 16)
		}),
		UIPadding = 0,
		Header = 0,
		HydrationWrapper = 0,
		ScreenSizeImpressionsDetector = 0
	}

	local v26 = if not v5 then React.createElement("UIPadding", {
		PaddingLeft = UDim.new(0, v8),
		PaddingRight = UDim.new(0, v8)
	}) else nil
	children.UIPadding = v26
	local v27

	if data.topicLayoutData and data.topicLayoutData.showHeader then
		local createElement2 = React.createElement
		local v29 = {
			LayoutOrder = 1,
			selectionType = searchTypes.Players,
			menuItems = 0
		}

		if not fFlagUserSearchResultsHeaderEnabled then
			v9 = nil
		end

		v29.menuItems = v9
		v27 = createElement2(searchSelectionTypeHeader, v29)
	end

	children.Header = v27

	local createElement2 = React.createElement
	local v29 = {
		LayoutOrder = 2,
		horizontalAlignment = Enum.HorizontalAlignment.Left,
		windowSize = vector2,
		numberOfRowsToShow = v20,
		shouldUseCompactTiles = true,
		appCompositionEnabled = 0,
		searchParameters = 0,
		entries = 0,
		Analytics = 0,
		impressionsTag = "USERSEARCH_FEEDITEM_IMPRESSIONS",
		subpage = "UserSearchFeedItem",
		onItemsPerRowChanged = 0,
		startRowNumber = 0,
		itemsPerRow = 0
	}

	if not fFlagLuaAppCompositionPlayerGrid then
		v5 = nil
	end

	v29.appCompositionEnabled = v5
	v29.searchParameters = { searchKeyword = v6.keyword }
	v29.entries = v6.entries
	v29.Analytics = v17

	v29.onItemsPerRowChanged = fn
	v29.startRowNumber = feedItemStartRow
	v29.itemsPerRow = state2
	children.HydrationWrapper = createElement2(module5, v29)

	children.ScreenSizeImpressionsDetector = React.createElement(screenSizeImpressionsTracker, {
		parentRef = ref,
		pageContext = appPage.SearchPage,
		impressionsTag = "USERSEARCH_FEEDITEM_IMPRESSIONS",
		sendImpressions = v23,
		scrollViewPositionChangedSignal = data[omniFeedProps.key].scrollViewPositionChangedSignal
	})
	return createElement("Frame", v25, children)
end

return UserSearchGridFeedItem
