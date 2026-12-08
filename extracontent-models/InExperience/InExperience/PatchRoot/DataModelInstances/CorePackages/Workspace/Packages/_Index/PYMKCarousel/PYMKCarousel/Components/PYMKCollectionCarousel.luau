local PYMKCarousel = script:FindFirstAncestor("PYMKCarousel")

local dependencies = require(PYMKCarousel.dependencies)
local useSelector = dependencies.Hooks.useSelector
local recommendationContextType = dependencies.RoduxFriends.Enums.RecommendationContextType

local parent = PYMKCarousel.Parent

local React = require(parent.React)
local SocialStopwatch = require(parent.SocialStopwatch)
local tutils = require(parent.tutils)
local CollectionViews = require(parent.CollectionViews)
local useCollectionImpressionsSignal = CollectionViews.useCollectionImpressionsSignal
local ReactFocusNavigation = require(parent.ReactFocusNavigation)
local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local InputHandlers = require(parent.InputHandlers)
local RoactUtils = require(parent.RoactUtils)
local useThrottledCallback = RoactUtils.Hooks.useThrottledCallback
local Dash = require(parent.Dash)

local Impressions = require(parent.Impressions)
local ScreenSizeImpressionsTracker = Impressions.ScreenSizeImpressionsTracker
local FrameBoundsImpressionsTracker = Impressions.FrameBoundsImpressionsTracker

local Analytics = require(PYMKCarousel.Analytics)
local BtnValues = Analytics.BtnValues
local EventNames = Analytics.EventNames
local useUserSeenEvent = Analytics.useUserSeenEvent
local useUserSeenCollectionEvent = Analytics.useUserSeenCollectionEvent
require(PYMKCarousel.Analytics.AnalyticsTypes)

local UserList = require(parent.UserList)
local HorizontalUserList = UserList.HorizontalUserList.HorizontalUserList
local ContactsContext = UserList.ContactsContext

local usePYMKCarouselItemList = require(PYMKCarousel.Components.PYMKCarouselComponent.usePYMKCarouselItemList)
local getPYMKSortedRecommendationIds = require(PYMKCarousel.installReducer.Selectors.getPYMKSortedRecommendationIds)
local useCallbackWhenVisible = require(PYMKCarousel.Components.useCallbackWhenVisible)

local usePYMKCarouselUserEntitiesList = require(PYMKCarousel.Components.PYMKCarouselComponent.usePYMKCarouselUserEntitiesList)
local useContactsContext = require(PYMKCarousel.Components.PYMKCarouselComponent.useContactsContext)
local PYMKUser = require(PYMKCarousel.Components.PYMKUser)
require(PYMKCarousel.Common.DirectRecommendationTypes)

local SharedFlags = require(parent.SharedFlags)
local FFlagLuaAppUseFrameBoundsImpressions = SharedFlags.FFlagLuaAppUseFrameBoundsImpressions
local FFlagPYMKCarouselStableSelectors = require(PYMKCarousel.Flags.FFlagPYMKCarouselStableSelectors)
local SharedFlags2 = require(parent.SharedFlags)
local FFlagLuaAppPYMKSendUserSeenCollection = SharedFlags2.FFlagLuaAppPYMKSendUserSeenCollection

local SharedFlags3 = require(parent.SharedFlags)
local FFlagLuaAppUserSeenCollectionUnifiedFields = SharedFlags3.FFlagLuaAppUserSeenCollectionUnifiedFields
local SharedFlags4 = require(parent.SharedFlags)
local FFlagLuaAppEnableSduiHomePage = SharedFlags4.FFlagLuaAppEnableSduiHomePage
local SharedFlags5 = require(parent.SharedFlags)
local FFlagPymkCarouselExtendProps = SharedFlags5.FFlagPymkCarouselExtendProps
local SharedFlags6 = require(parent.SharedFlags)
local FFlagProfilePlatformSeededPymk = SharedFlags6.FFlagProfilePlatformSeededPymk
local HttpService

if FFlagPymkCarouselExtendProps then
	HttpService = game:GetService("HttpService")
else
	HttpService = nil
end

local FFlagPYMKCarouselSettingsMenuEnabled = require(PYMKCarousel.Flags.FFlagPYMKCarouselSettingsMenuEnabled)

require(parent.Foundation)

local SocialCommon = require(parent.SocialCommon)
local useGetPersonalizationSettingItem = SocialCommon.Hooks.useGetPersonalizationSettingItem

local count = 0
local Home_PeopleYouMayKnow = SocialCommon.Enums.SocialPersonalizationSurfaceKeys.Home_PeopleYouMayKnow

local function openPersonalizationSettings(surfaceKey: string)
	local AccountSettingsEntryPoints = require(parent.AccountSettingsEntryPoints)
	AccountSettingsEntryPoints.openAccountSettings(AccountSettingsEntryPoints.Page.PersonalizedRecommendations, {
		surfaceKey = surfaceKey
	})
end

local seeAllsByButtonX = { [Enum.KeyCode.ButtonX] = FocusNavigationEventNameEnum.SeeAll }

local defineFastInt = game:DefineFastInt("HomePagePYMKPresenceFetchThrottleInterval", 60)

local function buildDirectRecommendationOverrides(recommendations)
	local recommendationIds = {}
	local recommendationsById = {}

	for k, item in recommendations do
		local v = recommendationContextType.fromRawValue(item.contextType) or recommendationContextType.None
		local v2 = {
			id = item.id,
			rank = item.rank,
			contextType = v,
			mutualFriendsCount = item.mutualFriendsCount,
			hasIncomingFriendRequest = item.hasIncomingFriendRequest,
			entityDisplayName = item.entityDisplayName,
			thumbnailEntities = item.thumbnailEntities,
			absolutePosition = k,
			recommendationRank = item.rank,
			recommendationContextType = v
		}

		table.insert(recommendationIds, v2)
		recommendationsById[item.id] = v2
	end

	return { recommendationIds = recommendationIds, recommendationsById = recommendationsById }
end

local function PYMKCollectionCarousel(props)
	local v

	if FFlagPYMKCarouselSettingsMenuEnabled then
		v = useGetPersonalizationSettingItem({
			surfaceKey = props.personalizationSettingsSurfaceKey or Home_PeopleYouMayKnow,
			openPersonalizationSettings = openPersonalizationSettings
		})
	else
		v = nil
	end

	local menuItems

	if FFlagPYMKCarouselSettingsMenuEnabled then
		menuItems = React.useMemo(function()
			if v then
				return { v }
			end

			return nil
		end, { v })
	end

	local ref = React.useRef(nil)

	local impressionsTag = not FFlagPymkCarouselExtendProps and "PYMKCollectionCarousel" or React.useMemo(function()
		return `PYMKCollectionCarousel{HttpService:GenerateGUID(false)}`
	end, {})

	local scrollViewPositionChangedSignal, v2 = useCollectionImpressionsSignal(props.scrollViewPositionChangedSignal)

	local recommendationsById = nil
	local recommendationIds

	if FFlagLuaAppEnableSduiHomePage then
		local v3 = React.useMemo(function()
			return buildDirectRecommendationOverrides(props.recommendations or {})
		end, { props.recommendations })

		recommendationIds = v3.recommendationIds

		recommendationsById = v3.recommendationsById
	elseif FFlagPymkCarouselExtendProps then
		local function fn(p)
			return getPYMKSortedRecommendationIds(p.LocalUserId)(p)
		end

		local v3

		if FFlagPYMKCarouselStableSelectors then
			v3 = tutils.deepEqual
		else
			v3 = tutils.shallowEqual
		end

		recommendationIds = useSelector(fn, v3)

		local v4 = React.useMemo(function()
			return buildDirectRecommendationOverrides(props.recommendations or {})
		end, { props.recommendations })

		if props.recommendations then
			recommendationIds = v4.recommendationIds
			recommendationsById = v4.recommendationsById
		end
	else
		local function fn(p)
			return getPYMKSortedRecommendationIds(p.LocalUserId)(p)
		end

		local v3

		if FFlagPYMKCarouselStableSelectors then
			v3 = tutils.deepEqual
		else
			v3 = tutils.shallowEqual
		end

		recommendationIds = useSelector(fn, v3)
	end

	local v3 = recommendationIds and #recommendationIds or 0
	local recommendationSessionId = props.recommendationSessionId
	local fireAnalyticsEvent = props.fireAnalyticsEvent

	local v4 = usePYMKCarouselItemList({
		recommendationIds = recommendationIds,
		recommendationCount = v3,
		findFriendsTileEnabled = props.findFriendsTileEnabled,
		seeAllTileEnabled = props.seeAllTileEnabled
	})
	local v5

	if FFlagLuaAppPYMKSendUserSeenCollection then
		v5 = React.useMemo(function()
			return Dash.filter(v4, function(p): boolean
				return not (p.isButtonTile or p.isTooltip)
			end)
		end, { v4 })
	else
		v5 = nil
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

	local callback = useThrottledCallback(function()
		setState2(state2 + 1)
	end, defineFastInt)

	useCallbackWhenVisible({
		elementRef = ref,
		scrollViewPositionChangedSignal = props.scrollViewPositionChangedSignal,
		callback = callback
	})

	React.useEffect(function()
		fireAnalyticsEvent(EventNames.CarouselLoadedWithUsers, {
			recommendationCount = v3,
			refreshCount = count,
			findFriendsTileEnabled = props.findFriendsTileEnabled
		})

		count += 1
		setState(os.clock())
	end, { recommendationSessionId, v3 })

	if FFlagPymkCarouselExtendProps then
		local v6 = v3 > 0
		React.useEffect(function()
			if v6 and props.onRecommendationsShown then
				props.onRecommendationsShown()
			end
		end, { v6, props.onRecommendationsShown })
	end

	local onTitleActivated = React.useCallback(function()
		fireAnalyticsEvent(EventNames.CarouselGenericTileClicked, {
			btn = BtnValues.SeeAll.rawValue()
		})
		props.goToAddFriendsPage(false)
	end, { props.goToAddFriendsPage, fireAnalyticsEvent })

	local v6 = useUserSeenEvent(fireAnalyticsEvent)
	local v7

	if FFlagLuaAppPYMKSendUserSeenCollection then
		if FFlagLuaAppUserSeenCollectionUnifiedFields then
			local collectionId

			if props.sortAnalyticsData then
				collectionId = props.sortAnalyticsData.sortId
			end

			local collectionPosition

			if props.sortAnalyticsData then
				collectionPosition = props.sortAnalyticsData.sortIndex
			end

			local feedRowNumber

			if props.sortAnalyticsData then
				feedRowNumber = props.sortAnalyticsData.startRow
			end

			v7 = useUserSeenCollectionEvent(fireAnalyticsEvent, {
				collectionId = collectionId,
				collectionPosition = collectionPosition,
				feedRowNumber = feedRowNumber,
				totalNumberOfItems = v3
			})
		else
			v7 = useUserSeenCollectionEvent(fireAnalyticsEvent)
		end
	else
		v7 = nil
	end

	local useCallback = React.useCallback
	local function fn(items)
		local changed = {}

		for _, item in items do
			if FFlagLuaAppPYMKSendUserSeenCollection then
				local v8 = v5[item]

				if v8 and v8.id then
					v7.addTileToCollection(v8.id, item, v8)
				end
			end

			table.insert(changed, { item = v4[item] })
		end

		if #v6 > 0 then
			v6[1].onViewableItemsChanged({ changed = changed })
		end
	end

	local v8

	if FFlagLuaAppPYMKSendUserSeenCollection then
		v8 = v5
	end

	local v9

	if FFlagLuaAppPYMKSendUserSeenCollection then
		v9 = v7
	end

	local sendImpressions = useCallback(fn, { v6, v4, v8, v9 })

	local v10 = React.useMemo(function()
		return {
			[FocusNavigationEventNameEnum.SeeAll] = {
				handler = InputHandlers.onRelease(onTitleActivated)
			}
		}
	end, { onTitleActivated })

	local v11 = ReactFocusNavigation.useEventMap(seeAllsByButtonX)

	local v12 = ReactFocusNavigation.useEventHandlerMap(v10, v11)

	React.useEffect(function()
		if v12 and ref then
			v12(ref.current)
		end

		return function()
			v12(nil)
		end
	end, { v12, ref, ref and ref.current })

	local entities = usePYMKCarouselUserEntitiesList(v4)
	local v13

	if FFlagPymkCarouselExtendProps or FFlagLuaAppEnableSduiHomePage then
		v13 = recommendationsById
	end

	local v14 = useContactsContext(v4, v13)

	local useCallback2 = React.useCallback
	local function fn2(createRow, entity, absolutePosition)
		local createElement = React.createElement
		local v15 = {
			createRow = createRow,
			entity = entity,
			showToast = props.showToast,
			fireAnalyticsEvent = fireAnalyticsEvent,
			absolutePosition = absolutePosition,
			recommendationSessionId = props.recommendationSessionId,
			openProfilePeekView = props.openProfilePeekView,
			impressionsTag = impressionsTag,
			forceFetchUserPresence = state2,
			recommendation = 0,
			analyticsSurface = 0,
			seedUserDisplayName = 0
		}
		local recommendation

		if (FFlagPymkCarouselExtendProps or FFlagLuaAppEnableSduiHomePage) and recommendationsById then
			recommendation = recommendationsById[tostring(entity.id)]
		end

		v15.recommendation = recommendation
		local analyticsSurface

		if FFlagPymkCarouselExtendProps then
			analyticsSurface = props.analyticsSurface
		end

		v15.analyticsSurface = analyticsSurface
		local seedUserDisplayName

		if FFlagProfilePlatformSeededPymk then
			seedUserDisplayName = props.seedUserDisplayName
		end

		v15.seedUserDisplayName = seedUserDisplayName
		return createElement(PYMKUser, v15)
	end

	local showToast = props.showToast

	local recommendationSessionId2 = props.recommendationSessionId
	local openProfilePeekView = props.openProfilePeekView
	local v15

	if FFlagPymkCarouselExtendProps or FFlagLuaAppEnableSduiHomePage then
		v15 = recommendationsById
	end

	local analyticsSurface

	if FFlagPymkCarouselExtendProps then
		analyticsSurface = props.analyticsSurface
	end

	local seedUserDisplayName

	if FFlagProfilePlatformSeededPymk then
		seedUserDisplayName = props.seedUserDisplayName
	end

	local v16

	if FFlagPymkCarouselExtendProps then
		v16 = impressionsTag
	end

	local renderRow = useCallback2(fn2, {
		showToast,
		fireAnalyticsEvent,
		recommendationSessionId2,
		openProfilePeekView,
		state2,
		v15,
		analyticsSurface,
		seedUserDisplayName,
		v16
	})

	if #v4 == 0 then
		return nil
	end

	local createElement = React.createElement
	local fragment = React.Fragment
	local createElement2 = React.createElement
	local provider = ContactsContext.Provider

	local createElement3 = React.createElement

	local header = {
		title = props.carouselTitle,
		onTitleActivated = onTitleActivated,
		menuItems = 0
	}

	if not FFlagPYMKCarouselSettingsMenuEnabled then
		menuItems = nil
	end

	header.menuItems = menuItems
	local textTruncation

	if FFlagProfilePlatformSeededPymk then
		textTruncation = Enum.TextTruncate.SplitWord
	end

	local children = {
		ContactsContextProvider = createElement2(provider, { value = v14 }, {
			PYMKCarousel = createElement3(HorizontalUserList, {
				entities = entities,
				renderRow = renderRow,
				header = header,
				collectionCarouselConfigs = {
					onViewableItemsChanged = v2,
					onChangeCanvasPosition = v2
				},
				listConfigs = { showSubtitle = false, textTruncation = textTruncation },
				scrollingFrameRef = ref,
				appCompositionEnabled = props.appCompositionEnabled
			})
		}),
		ScreenSizeImpressionsTracker = 0
	}

	local createElement4 = React.createElement
	local v17

	if FFlagLuaAppUseFrameBoundsImpressions then
		v17 = FrameBoundsImpressionsTracker
	else
		v17 = ScreenSizeImpressionsTracker
	end

	children.ScreenSizeImpressionsTracker = createElement4(v17, {
		pageContext = props.pageContext,
		parentRef = ref,
		impressionsTag = impressionsTag,
		scrollViewPositionChangedSignal = scrollViewPositionChangedSignal,
		sendImpressions = sendImpressions,
		dataUpdatedTimestamp = state
	})
	return createElement(fragment, nil, children)
end

return React.memo(PYMKCollectionCarousel)
