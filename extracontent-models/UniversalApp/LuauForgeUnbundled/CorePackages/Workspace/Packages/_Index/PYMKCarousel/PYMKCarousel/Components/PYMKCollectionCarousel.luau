local dependencies = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/dependencies")
local useSelector = dependencies.Hooks.useSelector
local recommendationContextType = dependencies.RoduxFriends.Enums.RecommendationContextType

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/React")
local SocialStopwatch = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/SocialStopwatch")
local tutils = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/tutils")
local useCollectionImpressionsSignal = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/CollectionViews").useCollectionImpressionsSignal
local ReactFocusNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/ReactFocusNavigation")
local focusNavigationEventNameEnum = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/FocusNavigationUtils").FocusNavigationEventNameEnum
local InputHandlers = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/InputHandlers")
local useThrottledCallback = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/RoactUtils").Hooks.useThrottledCallback
local Dash = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/Dash")

local Impressions = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/Impressions")
local screenSizeImpressionsTracker = Impressions.ScreenSizeImpressionsTracker
local frameBoundsImpressionsTracker = Impressions.FrameBoundsImpressionsTracker

local Analytics = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/Analytics")
local btnValues = Analytics.BtnValues
local eventNames = Analytics.EventNames
local useUserSeenEvent = Analytics.useUserSeenEvent
local useUserSeenCollectionEvent = Analytics.useUserSeenCollectionEvent
require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/Analytics/AnalyticsTypes")

local UserList = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/UserList")
local horizontalUserList = UserList.HorizontalUserList.HorizontalUserList
local contactsContext = UserList.ContactsContext

local usePYMKCarouselItemList = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/Components/PYMKCarouselComponent/usePYMKCarouselItemList")
local getPYMKSortedRecommendationIds = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/installReducer/Selectors/getPYMKSortedRecommendationIds")
local useCallbackWhenVisible = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/Components/useCallbackWhenVisible")

local usePYMKCarouselUserEntitiesList = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/Components/PYMKCarouselComponent/usePYMKCarouselUserEntitiesList")
local useContactsContext = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/Components/PYMKCarouselComponent/useContactsContext")
local PYMKUser = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/Components/PYMKUser")
require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/Common/DirectRecommendationTypes")

local fFlagLuaAppUseFrameBoundsImpressions = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/SharedFlags").FFlagLuaAppUseFrameBoundsImpressions
local FFlagPYMKCarouselStableSelectors = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/Flags/FFlagPYMKCarouselStableSelectors")
local fFlagLuaAppPYMKSendUserSeenCollection = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/SharedFlags").FFlagLuaAppPYMKSendUserSeenCollection

local fFlagLuaAppUserSeenCollectionUnifiedFields = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/SharedFlags").FFlagLuaAppUserSeenCollectionUnifiedFields
local fFlagLuaAppEnableSduiHomePage = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/SharedFlags").FFlagLuaAppEnableSduiHomePage
local fFlagPymkCarouselExtendProps = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/SharedFlags").FFlagPymkCarouselExtendProps
local fFlagProfilePlatformSeededPymk = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/SharedFlags").FFlagProfilePlatformSeededPymk

local HttpService = if fFlagPymkCarouselExtendProps then game:GetService("HttpService") else nil

local FFlagPYMKCarouselSettingsMenuEnabled = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/Flags/FFlagPYMKCarouselSettingsMenuEnabled")

require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/Foundation")

local SocialCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/SocialCommon")
local useGetPersonalizationSettingItem = SocialCommon.Hooks.useGetPersonalizationSettingItem

local count = 0
local home_PeopleYouMayKnow = SocialCommon.Enums.SocialPersonalizationSurfaceKeys.Home_PeopleYouMayKnow

local function openPersonalizationSettings(p2)
	local AccountSettingsEntryPoints = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/AccountSettingsEntryPoints")
	AccountSettingsEntryPoints.openAccountSettings(AccountSettingsEntryPoints.Page.PersonalizedRecommendations, {
		surfaceKey = p2
	})
end

local seeAllsByButtonX = {
	[Enum.KeyCode.ButtonX] = focusNavigationEventNameEnum.SeeAll
}

local defineFastInt = game:DefineFastInt("HomePagePYMKPresenceFetchThrottleInterval", 60)

local function buildDirectRecommendationOverrides(recommendations)
	local v5 = {}
	local v6 = {}

	for k, item in recommendations do
		local v7 = recommendationContextType.fromRawValue(item.contextType)
			or recommendationContextType.None
		local v8 = {
			id = item.id,
			rank = item.rank,
			contextType = v7,
			mutualFriendsCount = item.mutualFriendsCount,
			hasIncomingFriendRequest = item.hasIncomingFriendRequest,
			entityDisplayName = item.entityDisplayName,
			thumbnailEntities = item.thumbnailEntities,
			absolutePosition = k,
			recommendationRank = item.rank,
			recommendationContextType = v7
		}

		table.insert(v5, v8)
		v6[item.id] = v8
	end

	return { recommendationIds = v5, recommendationsById = v6 }
end

local function PYMKCollectionCarousel(props)
	local v5

	if FFlagPYMKCarouselSettingsMenuEnabled then
		v5 = useGetPersonalizationSettingItem({
			surfaceKey = props.personalizationSettingsSurfaceKey or home_PeopleYouMayKnow,
			openPersonalizationSettings = openPersonalizationSettings
		})
	else
		v5 = nil
	end

	local v6

	if FFlagPYMKCarouselSettingsMenuEnabled then
		v6 = React.useMemo(function()
			if v5 then
				return { v5 }
			end

			return nil
		end, { v5 })
	end

	local ref = React.useRef(nil)

	local v7 = not fFlagPymkCarouselExtendProps and "PYMKCollectionCarousel" or React.useMemo(function()
		return `PYMKCollectionCarousel{HttpService:GenerateGUID(false)}`
	end, {})

	local v8, v9 = useCollectionImpressionsSignal(props.scrollViewPositionChangedSignal)

	local recommendationsById = nil
	local v10

	if fFlagLuaAppEnableSduiHomePage then
		local v11 = React.useMemo(function()
			return buildDirectRecommendationOverrides(props.recommendations or {})
		end, { props.recommendations })

		v10 = v11.recommendationIds

		recommendationsById = v11.recommendationsById
	elseif fFlagPymkCarouselExtendProps then
		local function fn(p2)
			return getPYMKSortedRecommendationIds(p2.LocalUserId)(p2)
		end
		local v12 = if FFlagPYMKCarouselStableSelectors then tutils.deepEqual else tutils.shallowEqual
		v10 = useSelector(fn, v12)

		local v13 = React.useMemo(function()
			return buildDirectRecommendationOverrides(props.recommendations or {})
		end, { props.recommendations })

		if props.recommendations then
			v10 = v13.recommendationIds
			recommendationsById = v13.recommendationsById
		end
	else
		local function fn(p2)
			return getPYMKSortedRecommendationIds(p2.LocalUserId)(p2)
		end
		local v12 = if FFlagPYMKCarouselStableSelectors then tutils.deepEqual else tutils.shallowEqual
		v10 = useSelector(fn, v12)
	end

	local v11 = v10 and #v10 or 0
	local recommendationSessionId = props.recommendationSessionId
	local fireAnalyticsEvent = props.fireAnalyticsEvent

	local v12 = usePYMKCarouselItemList({
		recommendationIds = v10,
		recommendationCount = v11,
		findFriendsTileEnabled = props.findFriendsTileEnabled,
		seeAllTileEnabled = props.seeAllTileEnabled
	})
	local v13

	if fFlagLuaAppPYMKSendUserSeenCollection then
		v13 = React.useMemo(function()
			return Dash.filter(v12, function(p2): boolean
				return not (p2.isButtonTile or p2.isTooltip)
			end)
		end, { v12 })
	else
		v13 = nil
	end

	React.useLayoutEffect(function()
		SocialStopwatch.Stopwatch.start(SocialStopwatch.Events.PYMKCarouselLoaded)
		return function()
			if SocialStopwatch.Stopwatch.get(SocialStopwatch.Events.PYMKCarouselLoaded) then
				SocialStopwatch.Stopwatch.stop(SocialStopwatch.Events.PYMKCarouselLoaded)
			end
		end
	end, { recommendationSessionId })

	local state, setState = React.useState(os.clock())
	local state2, setState2 = React.useState(0)

	local v14 = useThrottledCallback(function()
		setState2(state2 + 1)
	end, defineFastInt)

	useCallbackWhenVisible({
		elementRef = ref,
		scrollViewPositionChangedSignal = props.scrollViewPositionChangedSignal,
		callback = v14
	})

	React.useEffect(function()
		fireAnalyticsEvent(eventNames.CarouselLoadedWithUsers, {
			recommendationCount = v11,
			refreshCount = count,
			findFriendsTileEnabled = props.findFriendsTileEnabled
		})

		count += 1
		setState(os.clock())
	end, { recommendationSessionId, v11 })

	if fFlagPymkCarouselExtendProps then
		local v15 = v11 > 0
		React.useEffect(function()
			if v15 and props.onRecommendationsShown then
				props.onRecommendationsShown()
			end
		end, { v15, props.onRecommendationsShown })
	end

	local v15 = React.useCallback(function()
		fireAnalyticsEvent(eventNames.CarouselGenericTileClicked, {
			btn = btnValues.SeeAll.rawValue()
		})
		props.goToAddFriendsPage(false)
	end, { props.goToAddFriendsPage, fireAnalyticsEvent })

	local v16 = useUserSeenEvent(fireAnalyticsEvent)
	local v17

	if fFlagLuaAppPYMKSendUserSeenCollection then
		if fFlagLuaAppUserSeenCollectionUnifiedFields then
			local v20 = if props.sortAnalyticsData then props.sortAnalyticsData.sortId else nil
			local v21 = if props.sortAnalyticsData then props.sortAnalyticsData.sortIndex else nil
			local v22 = if props.sortAnalyticsData then props.sortAnalyticsData.startRow else nil
			v17 = useUserSeenCollectionEvent(fireAnalyticsEvent, {
				collectionId = v20,
				collectionPosition = v21,
				feedRowNumber = v22,
				totalNumberOfItems = v11
			})
		else
			v17 = useUserSeenCollectionEvent(fireAnalyticsEvent)
		end
	else
		v17 = nil
	end

	local useCallback = React.useCallback
	local function fn(items)
		local v18 = {}

		for k, item in items do
			if fFlagLuaAppPYMKSendUserSeenCollection then
				local v19 = v13[item]

				if v19 and v19.id then
					v17.addTileToCollection(v19.id, item, v19)
				end
			end

			table.insert(v18, { item = v12[item] })
		end

		if #v16 > 0 then
			v16[1].onViewableItemsChanged({ changed = v18 })
		end
	end

	local v19 = if fFlagLuaAppPYMKSendUserSeenCollection then v13 else nil
	local v21 = useCallback(fn, {
		v16,
		v12,
		v19,
		if fFlagLuaAppPYMKSendUserSeenCollection then v17 else nil
	})

	local v22 = React.useMemo(function()
		return {
			[focusNavigationEventNameEnum.SeeAll] = { handler = InputHandlers.onRelease(v15) }
		}
	end, { v15 })

	local v23 = ReactFocusNavigation.useEventMap(seeAllsByButtonX)

	local v24 = ReactFocusNavigation.useEventHandlerMap(v22, v23)

	React.useEffect(function()
		if v24 and ref then
			v24(ref.current)
		end

		return function()
			v24(nil)
		end
	end, { v24, ref, ref and ref.current })

	local v25 = usePYMKCarouselUserEntitiesList(v12)
	local v27

	if fFlagPymkCarouselExtendProps or fFlagLuaAppEnableSduiHomePage then
		v27 = recommendationsById
	end

	local v28 = useContactsContext(v12, v27)

	local useCallback2 = React.useCallback
	local function fn2(p2, p3, p4)
		local createElement = React.createElement
		local v30 = {
			createRow = p2,
			entity = p3,
			showToast = props.showToast,
			fireAnalyticsEvent = fireAnalyticsEvent,
			absolutePosition = p4,
			recommendationSessionId = props.recommendationSessionId,
			openProfilePeekView = props.openProfilePeekView,
			impressionsTag = v7,
			forceFetchUserPresence = state2,
			recommendation = 0,
			analyticsSurface = 0,
			seedUserDisplayName = 0
		}

		local v31 = if (fFlagPymkCarouselExtendProps or fFlagLuaAppEnableSduiHomePage) and recommendationsById then recommendationsById[tostring(p3.id)] else nil
		v30.recommendation = v31

		local v32 = if fFlagPymkCarouselExtendProps then props.analyticsSurface else nil
		v30.analyticsSurface = v32
		local v33 = if fFlagProfilePlatformSeededPymk then props.seedUserDisplayName else nil
		v30.seedUserDisplayName = v33
		return createElement(PYMKUser, v30)
	end

	local showToast = props.showToast

	local recommendationSessionId2 = props.recommendationSessionId
	local openProfilePeekView = props.openProfilePeekView
	local v30

	if fFlagPymkCarouselExtendProps or fFlagLuaAppEnableSduiHomePage then
		v30 = recommendationsById
	end

	local analyticsSurface = if fFlagPymkCarouselExtendProps then props.analyticsSurface else nil
	local seedUserDisplayName = if fFlagProfilePlatformSeededPymk then props.seedUserDisplayName else nil
	local v32 = useCallback2(fn2, {
		showToast,
		fireAnalyticsEvent,
		recommendationSessionId2,
		openProfilePeekView,
		state2,
		v30,
		analyticsSurface,
		seedUserDisplayName,
		if fFlagPymkCarouselExtendProps then v7 else nil
	})

	if #v12 == 0 then
		return nil
	end

	local createElement = React.createElement
	local fragment = React.Fragment
	local createElement2 = React.createElement
	local provider = contactsContext.Provider

	local createElement3 = React.createElement

	local v38 = { title = props.carouselTitle, onTitleActivated = v15, menuItems = 0 }

	if not FFlagPYMKCarouselSettingsMenuEnabled then
		v6 = nil
	end

	v38.menuItems = v6

	local v40 = if fFlagProfilePlatformSeededPymk then Enum.TextTruncate.SplitWord else nil
	local children = {
		ContactsContextProvider = createElement2(provider, { value = v28 }, {
			PYMKCarousel = createElement3(horizontalUserList, {
				entities = v25,
				renderRow = v32,
				header = v38,
				collectionCarouselConfigs = {
					onViewableItemsChanged = v9,
					onChangeCanvasPosition = v9
				},
				listConfigs = { showSubtitle = false, textTruncation = v40 },
				scrollingFrameRef = ref,
				appCompositionEnabled = props.appCompositionEnabled
			})
		}),
		ScreenSizeImpressionsTracker = 0
	}

	local createElement4 = React.createElement
	local v41

	if fFlagLuaAppUseFrameBoundsImpressions then
		v41 = frameBoundsImpressionsTracker
	else
		v41 = screenSizeImpressionsTracker
	end

	children.ScreenSizeImpressionsTracker = createElement4(v41, {
		pageContext = props.pageContext,
		parentRef = ref,
		impressionsTag = v7,
		scrollViewPositionChangedSignal = v8,
		sendImpressions = v21,
		dataUpdatedTimestamp = state
	})
	return createElement(fragment, nil, children)
end

return React.memo(PYMKCollectionCarousel)
