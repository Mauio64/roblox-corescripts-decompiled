local dependencies = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/dependencies")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/React")
local AppCommonLib = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/AppCommonLib")
local Roact = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/Roact")
local uiBlox = dependencies.UIBlox
local useNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/Navigation").useNavigation
local useDesignTokens = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/Style").useDesignTokens
local useTokens = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/Foundation").Hooks.useTokens
local useUiModeInfo = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/RobloxAppHooks").useUiModeInfo
local useScreenSize = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/RobloxAppHooks").useScreenSize
local uiMode = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/RobloxAppEnums").UiMode
local FocusNavigationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/FocusNavigationUtils")
local focusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local ReactFocusNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/ReactFocusNavigation")
local InputHandlers = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/InputHandlers")
require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/PlayerContextualMenu")
local dependencyArray = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/RoactUtils").Hooks.dependencyArray
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/Localization").Hooks.useLocalization
local collectionGrid = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/CollectionViews").CollectionGrid
local horizontalPageMargin = uiBlox.App.Container.HorizontalPageMargin
local getPageMargin = uiBlox.App.Container.getPageMargin

local convertUserPresenceTypeToString = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/SocialCommon").Utils.convertUserPresenceTypeToString

local useFocusGuiObject = dependencies.useFocusGuiObject
local FriendsLandingContext = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/FriendsLandingContext")

local FriendsLandingAnalytics = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/FriendsLandingAnalytics")

local refreshScrollingFrame = dependencies.SocialLibraries.Components.RefreshScrollingFrame

local gridMetrics = uiBlox.App.Grid.GridMetrics

local EnumScreens = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/EnumScreens")
local filterStates = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/Friends/filterStates")
local ButtonClickEvents = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/FriendsLandingAnalytics/ButtonClickEvents")
local Constants = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/Common/Constants")
local useAnimatedScrollToSelection = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/RobloxAppHooks").useAnimatedScrollToSelection
local useSignalState = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/SignalsReact").useSignalState
local Display = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/Display")
local useFocusOnMount = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/FocusNavigationUtils").useFocusOnMount

local FilterByButton = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/Components/FilterByButton")
local FriendTile = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/Components/FriendTile")
local EmptyResultsView = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/Components/EmptyResultsView")
local module18 = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/Components/NoFriendsView")
local isFromConnectionsHub = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/Navigator/isFromConnectionsHub")
local TrustedFriendCandidatesHost = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/Components/TrustedFriendCandidatesHost")

local ampApiProvider = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/AmpUpsell").AmpApiProvider
local accessResponseEnum = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/AmpUpsell").AmpEnums.AccessResponseEnum

local button = uiBlox.App.Button.Button
local buttonType = uiBlox.App.Button.Enum.ButtonType
local useTextSizeOffset = uiBlox.Core.Style.useTextSizeOffset

local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/RobloxAppEnums").AppPage

local UserList = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/UserList")
local userListLayoutAdaptor = UserList.UserListLayoutAdaptor
local layoutMode = UserList.Enums.LayoutMode

local function onFewestInteractionsSelection() end
local FFlagFixScalingOnFriendsLanding = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/Flags/FFlagFixScalingOnFriendsLanding")
local FFlagFriendsPageUserListCtaEnabled = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/Flags/FFlagFriendsPageUserListCtaEnabled")

local v5 = if FFlagFriendsPageUserListCtaEnabled then require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/Common/FriendsLandingCtaConfig") else nil

local fFlagConnectionManagementChips = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/SharedFlags").FFlagConnectionManagementChips
local FFlagLogFriendsFilterPillType = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/Flags/FFlagLogFriendsFilterPillType")
local useThemeBackground = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/ThemeBackground").useThemeBackground
local FFlagFixFriendsListGapInConnectionsHub = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/Flags/FFlagFixFriendsListGapInConnectionsHub")
local fFlagFriendsPageAlwaysOpenPPV = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/SharedFlags").FFlagFriendsPageAlwaysOpenPPV
local fFlagFriendsPageUserListEnabled = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/SharedFlags").FFlagFriendsPageUserListEnabled
local fFlagExtendScrollingFramesBySafeInsets = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/SharedFlags").FFlagExtendScrollingFramesBySafeInsets
local fStringIsUserInTcEligibleCountryAmpFeature = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/SharedFlags").FStringIsUserInTcEligibleCountryAmpFeature
local fStringCanAccessTrustedContactsAmpNameSpace = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/SharedFlags").FStringCanAccessTrustedContactsAmpNameSpace
local fFlagTrustedFriendCandidatesSection = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/SharedFlags").FFlagTrustedFriendCandidatesSection

local FFlagTrustedFriendCandidatesSectionIxpEnabled = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/Flags/FFlagTrustedFriendCandidatesSectionIxpEnabled")
local fFlagFriendsLandingRefreshKeepsFilter = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/SharedFlags").FFlagFriendsLandingRefreshKeepsFilter

local fFlagFriendsDeepLinkScrollToCandidates = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/SharedFlags").FFlagFriendsDeepLinkScrollToCandidates
local pageSections = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/Friends/pageSections")
local useScrollToTargetOnce = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/RobloxAppHooks").useScrollToTargetOnce
local Responsive = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/Responsive")

local v6 = { dampingRatio = 1, frequency = 2 }

local function FriendsLandingPage(props)
	local v7 = useLocalization({
		pageError = "CommonUI.Messages.Response.PageError",
		successText = "Feature.Friends.Action.FriendRemoved",
		errorText = "Feature.Toast.NetworkingError.SomethingIsWrong",
		friends = "CommonUI.Features.Label.Friends",
		showMore = "Feature.Friends.Action.ViewMore"
	})

	local v8 = React.useContext(FriendsLandingContext.Context)
	local v9 = React.useContext(FriendsLandingAnalytics.Context)
	local v10 = useNavigation()

	local v11 = useDesignTokens()
	local v12 = useUiModeInfo()
	local v13 = if FFlagFixScalingOnFriendsLanding then useTokens() else nil
	local v14 = useFocusGuiObject()

	local pageMargin = getPageMargin(useScreenSize().X)
	local v15 = v12.uiMode == uiMode.TenFoot

	local v16 = FocusNavigationUtils.useLastInputMode() == "Cursor"
	local v17 = InputHandlers.onRelease(function(object)
		object:cancel()
		v10.navigate(appPage.UserSearch, { shouldShowUserSearchLandingPage = true })
	end)

	local v18 = ReactFocusNavigation.useEventHandler(focusNavigationEventNameEnum.Search, v17)

	local v19 = if v15 then v11.Size.Size_1600 else v11.Size.Size_2000
	local v20 = useTextSizeOffset()
	local v21 = v19 + v20 * 3
	local state, setState

	if fFlagConnectionManagementChips then
		state, setState = React.useState(false)
	else
		setState = nil
		state = nil
	end

	React.useEffect(function()
		v9:pageMountingTimeReport()

		if
			fFlagConnectionManagementChips
			and ampApiProvider.upsellFeatureAccess(
				fStringIsUserInTcEligibleCountryAmpFeature,
				{},
				fStringCanAccessTrustedContactsAmpNameSpace
			).access == accessResponseEnum.Granted
		then
			setState(true)
		end
	end, {})
	local v22

	if fFlagFriendsPageAlwaysOpenPPV then
		v22 = nil
	else
		v22 = React.useCallback(function(data)
			return function()
				v8.openPlayerContextualMenu({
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
		end, { v8.openPlayerContextualMenu })
	end

	local v23 = React.useCallback(function(p2, p3, p4)
		if not fFlagFriendsPageAlwaysOpenPPV and v15 and v22 then
			return v22(p4)()
		end

		v9:navigate(EnumScreens.ViewUserProfile)
		v9:buttonClick(ButtonClickEvents.PlayerTile, {
			friendId = p2,
			position = p3 - 1,
			subpage = "peekView",
			page = "playerProfile"
		})

		v8.openProfilePeekView(p2, { source = Constants.FriendsLandingPageSourceName })
	end, { v9, v22, v15 })

	local function fn()
		v9:pageLoadingTimeReport()
	end

	local v24 = React.useCallback(function(p2, p3)
		return
			React.createElement(
				"Frame",
				{
					Size = UDim2.new(1, 0, 1, 0),
					BackgroundTransparency = 1,
					LayoutOrder = p3
				},
				{
					tile = React.createElement(FriendTile, {
						user = p2,
						index = p3,
						openPlayerProfileHandle = v23,
						pageLoadingTimeReport = fn,
						selected = p3 == props.selectedItemIndex,
						focusGuiObject = v14
					})
				}
			),
			"FriendTile"
	end, { props.selectedItemIndex, v15, v23 })

	local v25 = React.useCallback(function(p2)
		return p2 + v21
	end, dependencyArray(v21, v20))

	local v26 = React.useCallback(function()
		v9:buttonClick(ButtonClickEvents.FriendFilterPill)
		v10.navigate(EnumScreens.FilterByModal, {
			onFewestInteractionsSelection = onFewestInteractionsSelection,
			friendCount = props.totalFriendCount
		})
	end, dependencyArray(v10, v9))
	local v27

	if fFlagConnectionManagementChips then
		v27 = React.useCallback(function(p2)
			if FFlagLogFriendsFilterPillType then
				v9:buttonClick(ButtonClickEvents.FriendFilterPill, { filter = p2 })
			else
				v9:buttonClick(ButtonClickEvents.FriendFilterPill)
			end

			v8.setFilterKeys(p2)
		end, dependencyArray(v9, v8.setFilterKeys))
	end

	local v28

	if fFlagTrustedFriendCandidatesSection or FFlagTrustedFriendCandidatesSectionIxpEnabled then
		v28 = React.useMemo(function(): boolean
			return v8.filter == filterStates.Trusted and (props.totalFriendCount or 0) > 0 and state == true
		end, { v8.filter, props.totalFriendCount, state })
	end

	if FFlagTrustedFriendCandidatesSectionIxpEnabled then
		TrustedFriendCandidatesHost.useTrustedFriendCandidatesExposureLogging(v28)
	end

	local v29

	if fFlagFriendsLandingRefreshKeepsFilter and fFlagTrustedFriendCandidatesSection then
		v29 = React.useMemo(function()
			return AppCommonLib.Signal.new()
		end, {})
	else
		v29 = nil
	end

	local v30 = React.useCallback(function()
		v9:pageLoaded()

		if fFlagFriendsLandingRefreshKeepsFilter then
			if v29 then
				v29:fire()
			end
		else
			v8.setFilterKeys(filterStates.All)
		end

		return v8.refreshPage({
			errorMessage = v7.pageError,
			onResolve = function()
				v9:pageLoadedWithArgs()
			end
		})
	end, dependencyArray(v8.refreshPage, v7, v9, v8.setFilterKeys, v29))

	local v31 = React.useCallback(function()
		v9:buttonClick(ButtonClickEvents.AddFriendsNoFriendsEmptyView)
		v9:navigate(EnumScreens.AddFriends)
		v10.navigate(appPage.CoHubAddConnections)
	end, dependencyArray(v9, v10))

	local v32 = props.friends and #props.friends or 0
	local totalFriendCount = props.totalFriendCount or 0
	local v33 = totalFriendCount == 0
	local v34 = v32 == 0 and totalFriendCount > 0
	local v35 = props.fetchMoreFriends and not (v33 or v34) and (not v8.filter or v8.filter == filterStates.All)

	local v36 = React.useCallback(function()
		if props.fetchMoreFriends then
			props.fetchMoreFriends()
		end
	end, { props.fetchMoreFriends })

	local state2, setState2 = React.useState(100)
	local v38, v39

	if v15 then
		v38 = v11.LuaApps.FriendsLanding.FriendsLandingPage.GridViewItemMetrics
		v39 = v11.LuaApps.FriendsLanding.FriendsLandingPage.GridHorizontalSpacing
	else
		v38 = {
			minimumItemsPerRow = 2,
			minimumItemWidth = not FFlagFixScalingOnFriendsLanding and 176 or 176 * v13.Config.UI.Scale
		}
		v39 = 12
	end

	local v40 = React.useMemo(function()
		return gridMetrics.makeCustomMetricsGetter(v38)
	end, { v38 })

	local v41 = React.useMemo(function()
		return v40(state2, v39)
	end, { v40 })

	local v42 = React.useCallback(function(p2)
		setState2(p2.X)
	end, {})

	local v43 = if fFlagFriendsDeepLinkScrollToCandidates then React.useRef(nil) else React.useRef({})
	local scrollAnimationConfig = v11.LuaApps.App.Page.ScrollAnimationConfig

	local v44, v45, v46 = useAnimatedScrollToSelection(
		Enum.ScrollingDirection.Y,
		0,
		v11.Size.Size_2000,
		scrollAnimationConfig
	)

	local ref = if fFlagFriendsDeepLinkScrollToCandidates then React.useRef(nil) else nil

	if fFlagFriendsDeepLinkScrollToCandidates then
		local v47 = React.useCallback(function(p2, p3)
			if v46 then
				v46(p2, p3, v6)
			end
		end, { v46 })

		local v48 = Responsive.usePreferredInput() == Responsive.Input.Directional
		useScrollToTargetOnce({
			enabled = v8.initialSection ~= nil and not v48,
			ready = props.initialFriendsLoading ~= true,
			scrollingFrameRef = v43,
			targetRef = ref,
			scrollTo = v47
		})
	end

	local v48

	if fFlagExtendScrollingFramesBySafeInsets then
		v48 = useSignalState(Display.GetDisplayStore().getDeviceSafePadding)
	end

	local v49 = (v15 and ((v33 or v34 or v16) and 8 or 1000) or 8) + (not fFlagExtendScrollingFramesBySafeInsets and 0 or v48.bottom)

	local v50 = isFromConnectionsHub(v10)
	local v51 = useThemeBackground() ~= nil

	local v52 = -(FFlagFixFriendsListGapInConnectionsHub and 0 or Constants.TOP_BAR_HEIGHT) + (not fFlagExtendScrollingFramesBySafeInsets and 0 or v48.bottom)

	local v53 = useFocusOnMount()
	local v54

	if fFlagFriendsPageUserListEnabled then
		v54 = React.useCallback(function(p2, p3, p4)
			return React.createElement(FriendTile, {
				user = p3,
				createRow = p2,
				index = p4,
				openPlayerProfileHandle = v23,
				pageLoadingTimeReport = fn
			})
		end, { fn, v23 })
	end

	local createElement = React.createElement
	local v56 = { [Roact.Ref] = v18, Size = UDim2.new(1, 0, 1, 0) }
	local v57 = if not v50 then v11.LuaApps.App.Page.BackgroundColor else nil
	v56.BackgroundColor3 = v57
	v56.BackgroundTransparency = (v50 or v51) and 1 or v11.LuaApps.App.Page.BackgroundTransparency

	local createElement2 = React.createElement
	local v60 = { Size = UDim2.fromScale(1, 1), backgroundTransparency = 1 }

	local v61 = {
		Padding = React.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, pageMargin),
			PaddingRight = UDim.new(0, pageMargin)
		}),
		scrollView = 0
	}

	local createElement3 = React.createElement
	local v63 = {
		scrollingElementProps = {
			Size = UDim2.new(1, 0, 1, v52),
			BackgroundTransparency = 1,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			ScrollBarThickness = 0,
			CanvasSize = UDim2.new(1, 0, 0, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.XY,
			CanvasPosition = v44,
			[Roact.Event.SelectionChanged] = v45,
			Selectable = false
		},
		[Roact.Ref] = v43,
		refresh = v30,
		usesBuilderIcon = true
	}

	local v65 = if fFlagFriendsPageUserListEnabled then React.createElement("UISizeConstraint", {
		MaxSize = Vector2.new(640, 1e999)
	}) else nil
	local children = {
		UISizeConstraint = v65,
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
	local v67 = {
		analytics = v9,
		filter = v8.filter,
		friendCount = 0,
		isDisabled = 0,
		layoutOrder = 2,
		onActivated = 0,
		maxWidth = 0,
		canAccessTrustedContacts = 0
	}

	if v8.filter == filterStates.All then
		v32 = totalFriendCount
	end

	v67.friendCount = v32
	v67.isDisabled = totalFriendCount == 0

	if not fFlagConnectionManagementChips then
		v27 = v26
	end

	v67.onActivated = v27

	v67.maxWidth = fFlagConnectionManagementChips and 640 or nil
	v67.canAccessTrustedContacts = if fFlagConnectionManagementChips then state else nil
	children.filterByButton = createElement4(FilterByButton, v67)

	local v69 = if v34 and not (fFlagTrustedFriendCandidatesSection and v28) then React.createElement(EmptyResultsView, {
		layoutOrder = 6
	}) else nil
	children.NoResultsView = v69

	local v70 = if v33 then React.createElement(module18, {
		layoutOrder = 6,
		pageLoadingTimeReport = fn,
		openAddFriendsPage = v31
	}) else nil
	children.NoFriendsView = v70
	local v71

	if fFlagFriendsPageUserListEnabled and not (v34 or v33) then
		v71 = React.createElement(userListLayoutAdaptor, {
			layoutOrder = 6,
			layoutMode = layoutMode.Vertical,
			header = { title = v7.peopleYouMayKnow },
			entities = props.friends,
			isScrollEnabled = false,
			renderRow = v54,
			ctaConfig = if FFlagFriendsPageUserListCtaEnabled then v5 else nil,
			hasMore = v35,
			onLoadMore = v36
		})
	end

	children.UserListLayoutAdaptor = v71

	local v72 = if not (fFlagFriendsPageUserListEnabled or v34 or v33) then React.createElement(collectionGrid, {
		containerRef = v53,
		LayoutOrder = 6,
		items = props.friends,
		verticalScrollingFrameRef = v43,
		renderItem = v24,
		getItemHeight = v25,
		numColumns = v41.itemsPerRow,
		columnGap = v39,
		verticalPadding = v15 and 24 or 12,
		onContainerSizeChanged = v42
	}) else nil
	children.FriendsGridView = v72
	local v73

	if fFlagTrustedFriendCandidatesSection and v28 then
		if fFlagFriendsDeepLinkScrollToCandidates then
			local createElement5 = React.createElement
			local v75 = {
				Size = UDim2.fromScale(1, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				LayoutOrder = 7,
				ref = 0
			}

			if v8.initialSection ~= pageSections.TrustedFriendCandidates then
				ref = nil
			end

			v75.ref = ref
			v73 = createElement5("Frame", v75, {
				Content = React.createElement(TrustedFriendCandidatesHost.TrustedFriendCandidatesHost, {
					layoutOrder = 1,
					refreshSignal = v29
				})
			})
		else
			v73 = React.createElement(TrustedFriendCandidatesHost.TrustedFriendCandidatesHost, {
				layoutOrder = 7,
				refreshSignal = v29
			})
		end
	end

	children.TrustedFriendCandidatesSection = v73

	local v74 = if not (fFlagFriendsPageUserListEnabled or not v35) then React.createElement(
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
				onActivated = v36,
				text = v7.showMore
			})
		}
	) else nil
	children.showMoreFrame = v74

	children.additionalPadding = React.createElement("Frame", {
		Size = UDim2.new(1, 0, 0, v49),
		BackgroundTransparency = 1,
		LayoutOrder = 8
	})
	v61.scrollView = createElement3(refreshScrollingFrame, v63, children)
	return createElement("Frame", v56, {
		HorizontalPageMargin = createElement2(horizontalPageMargin, v60, v61)
	})
end

return FriendsLandingPage
