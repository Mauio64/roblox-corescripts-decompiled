local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local dependencies = require(FriendsLanding.dependencies)
local parent = FriendsLanding.Parent
local React = require(parent.React)
local AppCommonLib = require(parent.AppCommonLib)
local Roact = require(parent.Roact)
local uiBlox = dependencies.UIBlox
local Navigation = require(parent.Navigation)
local useNavigation = Navigation.useNavigation
local Style = require(parent.Style)
local useDesignTokens = Style.useDesignTokens
local Foundation = require(parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local RobloxAppHooks = require(parent.RobloxAppHooks)
local useUiModeInfo = RobloxAppHooks.useUiModeInfo
local RobloxAppHooks2 = require(parent.RobloxAppHooks)
local useScreenSize = RobloxAppHooks2.useScreenSize
local RobloxAppEnums = require(parent.RobloxAppEnums)
local UiMode = RobloxAppEnums.UiMode
local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local ReactFocusNavigation = require(parent.ReactFocusNavigation)
local InputHandlers = require(parent.InputHandlers)
require(parent.PlayerContextualMenu)
local RoactUtils = require(parent.RoactUtils)
local dependencyArray = RoactUtils.Hooks.dependencyArray
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local CollectionViews = require(parent.CollectionViews)
local CollectionGrid = CollectionViews.CollectionGrid
local horizontalPageMargin = uiBlox.App.Container.HorizontalPageMargin
local getPageMargin = uiBlox.App.Container.getPageMargin

local SocialCommon = require(parent.SocialCommon)
local convertUserPresenceTypeToString = SocialCommon.Utils.convertUserPresenceTypeToString

local useFocusGuiObject = dependencies.useFocusGuiObject
local FriendsLandingContext = require(FriendsLanding.FriendsLandingContext)

local FriendsLandingAnalytics = require(FriendsLanding.FriendsLandingAnalytics)

local refreshScrollingFrame = dependencies.SocialLibraries.Components.RefreshScrollingFrame

local gridMetrics = uiBlox.App.Grid.GridMetrics

local EnumScreens = require(FriendsLanding.EnumScreens)
local filterStates = require(FriendsLanding.Friends.filterStates)
local ButtonClickEvents = require(FriendsLanding.FriendsLandingAnalytics.ButtonClickEvents)
local Constants = require(FriendsLanding.Common.Constants)
local RobloxAppHooks3 = require(parent.RobloxAppHooks)
local useAnimatedScrollToSelection = RobloxAppHooks3.useAnimatedScrollToSelection
local SignalsReact = require(parent.SignalsReact)
local useSignalState = SignalsReact.useSignalState
local Display = require(parent.Display)
local FocusNavigationUtils2 = require(parent.FocusNavigationUtils)
local useFocusOnMount = FocusNavigationUtils2.useFocusOnMount

local FilterByButton = require(FriendsLanding.Components.FilterByButton)
local FriendTile = require(FriendsLanding.Components.FriendTile)
local EmptyResultsView = require(FriendsLanding.Components.EmptyResultsView)
local NoFriendsView = require(FriendsLanding.Components.NoFriendsView)
local isFromConnectionsHub = require(FriendsLanding.Navigator.isFromConnectionsHub)
local TrustedFriendCandidatesHost = require(FriendsLanding.Components.TrustedFriendCandidatesHost)

local AmpUpsell = require(parent.AmpUpsell)
local AmpApiProvider = AmpUpsell.AmpApiProvider
local AmpUpsell2 = require(parent.AmpUpsell)
local AccessResponseEnum = AmpUpsell2.AmpEnums.AccessResponseEnum

local button = uiBlox.App.Button.Button
local buttonType = uiBlox.App.Button.Enum.ButtonType
local useTextSizeOffset = uiBlox.Core.Style.useTextSizeOffset

local RobloxAppEnums2 = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums2.AppPage

local UserList = require(parent.UserList)
local UserListLayoutAdaptor = UserList.UserListLayoutAdaptor
local LayoutMode = UserList.Enums.LayoutMode

local function onFewestInteractionsSelection() end
local FFlagFixScalingOnFriendsLanding = require(FriendsLanding.Flags.FFlagFixScalingOnFriendsLanding)
local FFlagFriendsPageUserListCtaEnabled = require(FriendsLanding.Flags.FFlagFriendsPageUserListCtaEnabled)
local FriendsLandingCtaConfig

if FFlagFriendsPageUserListCtaEnabled then
	FriendsLandingCtaConfig = require(FriendsLanding.Common.FriendsLandingCtaConfig)
else
	FriendsLandingCtaConfig = nil
end

local SharedFlags = require(parent.SharedFlags)
local FFlagConnectionManagementChips = SharedFlags.FFlagConnectionManagementChips
local FFlagLogFriendsFilterPillType = require(FriendsLanding.Flags.FFlagLogFriendsFilterPillType)
local ThemeBackground = require(parent.ThemeBackground)
local useThemeBackground = ThemeBackground.useThemeBackground
local FFlagFixFriendsListGapInConnectionsHub = require(FriendsLanding.Flags.FFlagFixFriendsListGapInConnectionsHub)
local SharedFlags2 = require(parent.SharedFlags)
local FFlagFriendsPageAlwaysOpenPPV = SharedFlags2.FFlagFriendsPageAlwaysOpenPPV
local SharedFlags3 = require(parent.SharedFlags)
local FFlagFriendsPageUserListEnabled = SharedFlags3.FFlagFriendsPageUserListEnabled
local SharedFlags4 = require(parent.SharedFlags)
local FFlagExtendScrollingFramesBySafeInsets = SharedFlags4.FFlagExtendScrollingFramesBySafeInsets
local SharedFlags5 = require(parent.SharedFlags)
local FStringIsUserInTcEligibleCountryAmpFeature = SharedFlags5.FStringIsUserInTcEligibleCountryAmpFeature
local SharedFlags6 = require(parent.SharedFlags)
local FStringCanAccessTrustedContactsAmpNameSpace = SharedFlags6.FStringCanAccessTrustedContactsAmpNameSpace
local SharedFlags7 = require(parent.SharedFlags)
local FFlagTrustedFriendCandidatesSection = SharedFlags7.FFlagTrustedFriendCandidatesSection

local FFlagTrustedFriendCandidatesSectionIxpEnabled = require(FriendsLanding.Flags.FFlagTrustedFriendCandidatesSectionIxpEnabled)
local SharedFlags8 = require(parent.SharedFlags)
local FFlagFriendsLandingRefreshKeepsFilter = SharedFlags8.FFlagFriendsLandingRefreshKeepsFilter

local SharedFlags9 = require(parent.SharedFlags)
local FFlagFriendsDeepLinkScrollToCandidates = SharedFlags9.FFlagFriendsDeepLinkScrollToCandidates
local pageSections = require(FriendsLanding.Friends.pageSections)
local RobloxAppHooks4 = require(parent.RobloxAppHooks)
local useScrollToTargetOnce = RobloxAppHooks4.useScrollToTargetOnce
local Responsive = require(parent.Responsive)

local v = { dampingRatio = 1, frequency = 2 }

local function FriendsLandingPage(props)
	local v2 = useLocalization({
		pageError = "CommonUI.Messages.Response.PageError",
		successText = "Feature.Friends.Action.FriendRemoved",
		errorText = "Feature.Toast.NetworkingError.SomethingIsWrong",
		friends = "CommonUI.Features.Label.Friends",
		showMore = "Feature.Friends.Action.ViewMore"
	})

	local v3 = React.useContext(FriendsLandingContext.Context)
	local analytics = React.useContext(FriendsLandingAnalytics.Context)
	local v4 = useNavigation()

	local v5 = useDesignTokens()
	local v6 = useUiModeInfo()
	local v7

	if FFlagFixScalingOnFriendsLanding then
		v7 = useTokens()
	end

	local focusGuiObject = useFocusGuiObject()

	local pageMargin = getPageMargin(useScreenSize().X)
	local v8 = v6.uiMode == UiMode.TenFoot

	local v9 = FocusNavigationUtils.useLastInputMode() == "Cursor"
	local v10 = InputHandlers.onRelease(function(object)
		object:cancel()
		v4.navigate(AppPage.UserSearch, { shouldShowUserSearchLandingPage = true })
	end)

	local v11 = ReactFocusNavigation.useEventHandler(FocusNavigationEventNameEnum.Search, v10)

	local v12 = if v8 then v5.Size.Size_1600 else v5.Size.Size_2000
	local v13 = useTextSizeOffset()
	local v14 = v12 + v13 * 3
	local state, setState

	if FFlagConnectionManagementChips then
		state, setState = React.useState(false)
	else
		setState = nil
		state = nil
	end

	React.useEffect(function()
		analytics:pageMountingTimeReport()

		if
			FFlagConnectionManagementChips
			and AmpApiProvider.upsellFeatureAccess(
				FStringIsUserInTcEligibleCountryAmpFeature,
				{},
				FStringCanAccessTrustedContactsAmpNameSpace
			).access == AccessResponseEnum.Granted
		then
			setState(true)
		end
	end, {})
	local v15

	if FFlagFriendsPageAlwaysOpenPPV then
		v15 = nil
	else
		v15 = React.useCallback(function(data)
			return function()
				v3.openPlayerContextualMenu({
					subjectUserId = data.id,
					robloxFriendshipStatus = Enum.FriendStatus.Friend,
					subjectPresence = {
						locationString = data.lastLocation,
						locationPlaceId = data.placeId,
						locationRootPlaceId = data.rootPlaceId,
						locationUniverseId = data.universeId,
						status = convertUserPresenceTypeToString(data.userPresenceType)
					},
					friendshipOriginSourceType = nil
				})
			end
		end, { v3.openPlayerContextualMenu })
	end

	local openPlayerProfileHandle = React.useCallback(function(friendId, p: number, p2)
		if not FFlagFriendsPageAlwaysOpenPPV and v8 and v15 then
			return v15(p2)()
		end

		analytics:navigate(EnumScreens.ViewUserProfile)
		analytics:buttonClick(ButtonClickEvents.PlayerTile, {
			friendId = friendId,
			position = p - 1,
			subpage = "peekView",
			page = "playerProfile"
		})

		v3.openProfilePeekView(friendId, { source = Constants.FriendsLandingPageSourceName })
	end, { analytics, v15, v8 })

	local function fn()
		analytics:pageLoadingTimeReport()
	end

	local renderItem = React.useCallback(function(user, layoutOrder)
		return
			React.createElement(
				"Frame",
				{
					Size = UDim2.new(1, 0, 1, 0),
					BackgroundTransparency = 1,
					LayoutOrder = layoutOrder
				},
				{
					tile = React.createElement(FriendTile, {
						user = user,
						index = layoutOrder,
						openPlayerProfileHandle = openPlayerProfileHandle,
						pageLoadingTimeReport = fn,
						selected = layoutOrder == props.selectedItemIndex,
						focusGuiObject = focusGuiObject
					})
				}
			),
			"FriendTile"
	end, { props.selectedItemIndex, v8, openPlayerProfileHandle })

	local getItemHeight = React.useCallback(function(p: number)
		return p + v14
	end, dependencyArray(v14, v13))

	local v16 = React.useCallback(function()
		analytics:buttonClick(ButtonClickEvents.FriendFilterPill)
		v4.navigate(EnumScreens.FilterByModal, {
			onFewestInteractionsSelection = onFewestInteractionsSelection,
			friendCount = props.totalFriendCount
		})
	end, dependencyArray(v4, analytics))
	local onActivated

	if FFlagConnectionManagementChips then
		onActivated = React.useCallback(function(filter: string)
			if FFlagLogFriendsFilterPillType then
				analytics:buttonClick(ButtonClickEvents.FriendFilterPill, { filter = filter })
			else
				analytics:buttonClick(ButtonClickEvents.FriendFilterPill)
			end

			v3.setFilterKeys(filter)
		end, dependencyArray(analytics, v3.setFilterKeys))
	end

	local v17

	if FFlagTrustedFriendCandidatesSection or FFlagTrustedFriendCandidatesSectionIxpEnabled then
		v17 = React.useMemo(function(): boolean
			return v3.filter == filterStates.Trusted and (props.totalFriendCount or 0) > 0 and state == true
		end, { v3.filter, props.totalFriendCount, state })
	end

	if FFlagTrustedFriendCandidatesSectionIxpEnabled then
		TrustedFriendCandidatesHost.useTrustedFriendCandidatesExposureLogging(v17)
	end

	local refreshSignal

	if FFlagFriendsLandingRefreshKeepsFilter and FFlagTrustedFriendCandidatesSection then
		refreshSignal = React.useMemo(function()
			return AppCommonLib.Signal.new()
		end, {})
	else
		refreshSignal = nil
	end

	local refresh = React.useCallback(function()
		analytics:pageLoaded()

		if FFlagFriendsLandingRefreshKeepsFilter then
			if refreshSignal then
				refreshSignal:fire()
			end
		else
			v3.setFilterKeys(filterStates.All)
		end

		return v3.refreshPage({
			errorMessage = v2.pageError,
			onResolve = function()
				analytics:pageLoadedWithArgs()
			end
		})
	end, dependencyArray(v3.refreshPage, v2, analytics, v3.setFilterKeys, refreshSignal))

	local openAddFriendsPage = React.useCallback(function()
		analytics:buttonClick(ButtonClickEvents.AddFriendsNoFriendsEmptyView)
		analytics:navigate(EnumScreens.AddFriends)
		v4.navigate(AppPage.CoHubAddConnections)
	end, dependencyArray(analytics, v4))

	local friendCount = props.friends and #props.friends or 0
	local totalFriendCount = props.totalFriendCount or 0
	local v18 = totalFriendCount == 0
	local v19

	if friendCount == 0 then
		v19 = totalFriendCount > 0
	else
		v19 = false
	end

	local hasMore = props.fetchMoreFriends and not (v18 or v19) and (not v3.filter or v3.filter == filterStates.All)

	local v20 = React.useCallback(function()
		if props.fetchMoreFriends then
			props.fetchMoreFriends()
		end
	end, { props.fetchMoreFriends })
	local verticalPadding = v8 and 24 or 12
	local state2, setState2 = React.useState(100)
	local v21, columnGap

	if v8 then
		v21 = v5.LuaApps.FriendsLanding.FriendsLandingPage.GridViewItemMetrics
		columnGap = v5.LuaApps.FriendsLanding.FriendsLandingPage.GridHorizontalSpacing
	else
		v21 = {
			minimumItemsPerRow = 2,
			minimumItemWidth = not FFlagFixScalingOnFriendsLanding and 176 or 176 * v7.Config.UI.Scale
		}
		columnGap = 12
	end

	local v22 = React.useMemo(function()
		return gridMetrics.makeCustomMetricsGetter(v21)
	end, { v21 })

	local v23 = React.useMemo(function()
		return v22(state2, columnGap)
	end, { v22 })

	local onContainerSizeChanged = React.useCallback(function(vector2: Vector2)
		setState2(vector2.X)
	end, {})
	local v24

	if FFlagFriendsDeepLinkScrollToCandidates then
		v24 = React.useRef(nil)
	else
		v24 = React.useRef({})
	end

	local scrollAnimationConfig = v5.LuaApps.App.Page.ScrollAnimationConfig

	local canvasPosition, v25, v26 = useAnimatedScrollToSelection(
		Enum.ScrollingDirection.Y,
		0,
		v5.Size.Size_2000,
		scrollAnimationConfig
	)
	local ref

	if FFlagFriendsDeepLinkScrollToCandidates then
		ref = React.useRef(nil)
	end

	if FFlagFriendsDeepLinkScrollToCandidates then
		local scrollTo = React.useCallback(function(p, p2)
			if v26 then
				v26(p, p2, v)
			end
		end, { v26 })

		local v27 = Responsive.usePreferredInput() == Responsive.Input.Directional
		useScrollToTargetOnce({
			enabled = v3.initialSection ~= nil and not v27,
			ready = props.initialFriendsLoading ~= true,
			scrollingFrameRef = v24,
			targetRef = ref,
			scrollTo = scrollTo
		})
	end

	local v27

	if FFlagExtendScrollingFramesBySafeInsets then
		v27 = useSignalState(Display.GetDisplayStore().getDeviceSafePadding)
	end

	local v28 = (v8 and ((v18 or v19 or v9) and 8 or 1000) or 8) + (not FFlagExtendScrollingFramesBySafeInsets and 0 or v27.bottom)

	local fromConnectionsHub = isFromConnectionsHub(v4)
	local v29 = useThemeBackground() ~= nil

	local v30 = -(FFlagFixFriendsListGapInConnectionsHub and 0 or Constants.TOP_BAR_HEIGHT) + (not FFlagExtendScrollingFramesBySafeInsets and 0 or v27.bottom)

	local containerRef = useFocusOnMount()
	local renderRow

	if FFlagFriendsPageUserListEnabled then
		renderRow = React.useCallback(function(createRow, user, p)
			return React.createElement(FriendTile, {
				user = user,
				createRow = createRow,
				index = p,
				openPlayerProfileHandle = openPlayerProfileHandle,
				pageLoadingTimeReport = fn
			})
		end, { fn, openPlayerProfileHandle })
	end

	local createElement = React.createElement
	local v31 = { [Roact.Ref] = v11, Size = UDim2.new(1, 0, 1, 0) }
	local backgroundColor

	if not fromConnectionsHub then
		backgroundColor = v5.LuaApps.App.Page.BackgroundColor
	end

	v31.BackgroundColor3 = backgroundColor
	v31.BackgroundTransparency = (fromConnectionsHub or v29) and 1 or v5.LuaApps.App.Page.BackgroundTransparency

	local createElement2 = React.createElement
	local v32 = { Size = UDim2.fromScale(1, 1), backgroundTransparency = 1 }

	local v54 = {
		Padding = React.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, pageMargin),
			PaddingRight = UDim.new(0, pageMargin)
		}),
		scrollView = 0
	}

	local createElement3 = React.createElement
	local v55 = {
		scrollingElementProps = {
			Size = UDim2.new(1, 0, 1, v30),
			BackgroundTransparency = 1,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			ScrollBarThickness = 0,
			CanvasSize = UDim2.new(1, 0, 0, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.XY,
			CanvasPosition = canvasPosition,
			[Roact.Event.SelectionChanged] = v25,
			Selectable = false
		},
		[Roact.Ref] = v24,
		refresh = refresh,
		usesBuilderIcon = true
	}
	local uiSizeConstraint

	if FFlagFriendsPageUserListEnabled then
		uiSizeConstraint = React.createElement("UISizeConstraint", {
			MaxSize = Vector2.new(640, 1e999)
		})
	end

	local children = {
		UISizeConstraint = uiSizeConstraint,
		layout = React.createElement("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Vertical
		}),
		pulldownSpacing = React.createElement("Frame", {
			Size = UDim2.new(1, 0, 0, 1),
			LayoutOrder = 0,
			BackgroundTransparency = 1
		}) or nil,
		filterByButton = 0,
		NoResultsView = 0,
		NoFriendsView = 0,
		UserListLayoutAdaptor = 0,
		FriendsGridView = 0,
		TrustedFriendCandidatesSection = 0,
		showMoreFrame = 0,
		additionalPadding = 0
	}

	local createElement4 = React.createElement
	local v58 = {
		analytics = analytics,
		filter = v3.filter,
		friendCount = 0,
		isDisabled = 0,
		layoutOrder = 2,
		onActivated = 0,
		maxWidth = 0,
		canAccessTrustedContacts = 0
	}

	if v3.filter == filterStates.All then
		friendCount = totalFriendCount
	end

	v58.friendCount = friendCount
	v58.isDisabled = totalFriendCount == 0

	if not FFlagConnectionManagementChips then
		onActivated = v16
	end

	v58.onActivated = onActivated

	v58.maxWidth = FFlagConnectionManagementChips and 640 or nil
	local canAccessTrustedContacts

	if FFlagConnectionManagementChips then
		canAccessTrustedContacts = state
	end

	v58.canAccessTrustedContacts = canAccessTrustedContacts
	children.filterByButton = createElement4(FilterByButton, v58)
	local noResultsView

	if v19 and not (FFlagTrustedFriendCandidatesSection and v17) then
		noResultsView = React.createElement(EmptyResultsView, { layoutOrder = 6 })
	end

	children.NoResultsView = noResultsView
	local noFriendsView

	if v18 then
		noFriendsView = React.createElement(NoFriendsView, {
			layoutOrder = 6,
			pageLoadingTimeReport = fn,
			openAddFriendsPage = openAddFriendsPage
		})
	end

	children.NoFriendsView = noFriendsView
	local userListLayoutAdaptor

	if FFlagFriendsPageUserListEnabled and not (v19 or v18) then
		local createElement5 = React.createElement
		local v63 = {
			layoutOrder = 6,
			layoutMode = LayoutMode.Vertical,
			header = { title = v2.peopleYouMayKnow },
			entities = props.friends,
			isScrollEnabled = false,
			renderRow = renderRow,
			ctaConfig = 0,
			hasMore = 0,
			onLoadMore = 0
		}
		local ctaConfig

		if FFlagFriendsPageUserListCtaEnabled then
			ctaConfig = FriendsLandingCtaConfig
		end

		v63.ctaConfig = ctaConfig
		v63.hasMore = hasMore
		v63.onLoadMore = v20
		userListLayoutAdaptor = createElement5(UserListLayoutAdaptor, v63)
	end

	children.UserListLayoutAdaptor = userListLayoutAdaptor
	local friendsGridView

	if not (FFlagFriendsPageUserListEnabled or v19 or v18) then
		friendsGridView = React.createElement(CollectionGrid, {
			containerRef = containerRef,
			LayoutOrder = 6,
			items = props.friends,
			verticalScrollingFrameRef = v24,
			renderItem = renderItem,
			getItemHeight = getItemHeight,
			numColumns = v23.itemsPerRow,
			columnGap = columnGap,
			verticalPadding = verticalPadding,
			onContainerSizeChanged = onContainerSizeChanged
		})
	end

	children.FriendsGridView = friendsGridView
	local trustedFriendCandidatesSection

	if FFlagTrustedFriendCandidatesSection and v17 then
		if FFlagFriendsDeepLinkScrollToCandidates then
			local createElement5 = React.createElement
			local v66 = {
				Size = UDim2.fromScale(1, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				LayoutOrder = 7,
				ref = 0
			}

			if v3.initialSection ~= pageSections.TrustedFriendCandidates then
				ref = nil
			end

			v66.ref = ref
			trustedFriendCandidatesSection = createElement5("Frame", v66, {
				Content = React.createElement(TrustedFriendCandidatesHost.TrustedFriendCandidatesHost, {
					layoutOrder = 1,
					refreshSignal = refreshSignal
				})
			})
		else
			trustedFriendCandidatesSection = React.createElement(
				TrustedFriendCandidatesHost.TrustedFriendCandidatesHost,
				{ layoutOrder = 7, refreshSignal = refreshSignal }
			)
		end
	end

	children.TrustedFriendCandidatesSection = trustedFriendCandidatesSection
	local showMoreFrame

	if not (FFlagFriendsPageUserListEnabled or not hasMore) then
		showMoreFrame = React.createElement(
			"Frame",
			{
				Size = UDim2.new(1, 0, 0, Constants.CTA_BUTTON_HEIGHT),
				BackgroundTransparency = 1,
				LayoutOrder = 7
			},
			{
				UIPadding = React.createElement("UIPadding", {
					PaddingLeft = UDim.new(0, 2),
					PaddingRight = UDim.new(0, 2),
					PaddingTop = UDim.new(0, 10)
				}),
				showMoreButton = React.createElement(button, {
					buttonType = buttonType.Secondary,
					size = UDim2.new(1, 0, 1, 0),
					onActivated = v20,
					text = v2.showMore
				})
			}
		)
	end

	children.showMoreFrame = showMoreFrame

	children.additionalPadding = React.createElement("Frame", {
		Size = UDim2.new(1, 0, 0, v28),
		BackgroundTransparency = 1,
		LayoutOrder = 8
	})
	v54.scrollView = createElement3(refreshScrollingFrame, v55, children)
	return createElement("Frame", v31, {
		HorizontalPageMargin = createElement2(horizontalPageMargin, v32, v54)
	})
end

return FriendsLandingPage
