local module = require("@luauforge/deferred/eAM")

local module2 = require("@luauforge/deferred/eBz")
local module3 = require("@luauforge/deferred/eBj")
local useLocalization = require("@luauforge/deferred/eCa").Hooks.useLocalization
local appPage = require("@luauforge/deferred/eAP").AppPage
local module4 = require("@luauforge/deferred/eBo")

local screenSizeImpressionsTracker = require("@luauforge/deferred/eDS").ScreenSizeImpressionsTracker

local useCollectionImpressionsSignal = require("@luauforge/deferred/eCq").useCollectionImpressionsSignal

local module5 = require("@luauforge/deferred/eBu")
local useSelectionCursor = module5.App.SelectionImage.useSelectionCursor
local cursorKind = module5.App.SelectionImage.CursorKind

local module6 = require("@luauforge/deferred/eDT")
local module7 = require("@luauforge/deferred/eDZ")
local module8 = require("@luauforge/deferred/eEa")

local module9 = require("@luauforge/deferred/eAV")
local useFireUserTileImpressionEvent = module9.useFireUserTileImpressionEvent
local useFireAnalyticsEvent = module9.useFireAnalyticsEvent
local eventNames = module9.EventNames
local namespaces = module9.Namespaces

local module10 = require("@luauforge/deferred/eCu")
local userListLayoutAdaptor = module10.UserListLayoutAdaptor
local layoutMode = module10.Enums.LayoutMode

local useTokens = require("@luauforge/deferred/eBv").Hooks.useTokens

local module11 = require("@luauforge/deferred/eEb")
local fIntTrustedFriendRequestsPageSize = require("@luauforge/deferred/eBa").FIntTrustedFriendRequestsPageSize
local fIntInitialTrustedFriendRequestsPageSize = require("@luauforge/deferred/eBa").FIntInitialTrustedFriendRequestsPageSize
local dataStatus = require("@luauforge/deferred/eBj").DataStatus
require("@luauforge/deferred/eEc")

local module12 = require("@luauforge/deferred/eEg")

local v5 = module3.TrustedConnections.TrustedConnectionsStore.get()

local function TrustedFriendRequestsSection(p2)
	local sectionProps = p2.sectionProps
	local layoutOrder = sectionProps.LayoutOrder
	local v6

	if sectionProps.shouldFold then
		v6 = fIntInitialTrustedFriendRequestsPageSize
	else
		v6 = fIntTrustedFriendRequestsPageSize
	end

	local v8 = useSelectionCursor(cursorKind.Invisible)

	local v9 = useFireAnalyticsEvent()
	local v10 = module.useCallback(function()
		v5.loadMoreTrustedFriendRequests()
		v9(eventNames.ShowMoreBtnClick, { namespace = namespaces.TrustedFriendRequests })
	end, { v9 })

	local v11 = useLocalization({
		trustedFriendRequestsText = "Feature.AddFriends.Label.TrustedFriendRequests",
		showMoreButtonText = "Feature.Friends.Action.ViewMore"
	})

	local v12 = module.useMemo(function()
		return v5.getTrustedFriendRequests({ forceFetch = true })
	end, {})
	local v13 = module2.useSignalState(v12.data)
	local v14 = module2.useSignalState(v12.status)
	local v15 = module.useMemo(function()
		return (if v13 then v13.requests else nil) or {}
	end, { v13 })

	local v16 = module.useMemo(function()
		return v5.getTrustedFriendRequestsCount({ forceFetch = true })
	end, {})

	local v17 = module2.useSignalState(v16.data) or 0
	local v18 = module2.useSignalState(v16.status)

	module.useEffect(function()
		sectionProps.onLoadingChange(v14 == dataStatus.NotReady or v18 == dataStatus.NotReady)

		sectionProps.onCountChange(v17)
	end, { sectionProps, v17, v14, v18 })

	module.useEffect(function()
		if not sectionProps.refreshSignal then
			return
		end

		local refreshSignalConnection = sectionProps.refreshSignal:connect(function()
			v5.refetchTrustedFriendRequests()
			v5.refetchTrustedFriendRequestsCount()
		end)
		return function()
			refreshSignalConnection:disconnect()
		end
	end, { sectionProps })

	local v19, v20, v21 = module8(v6, fIntTrustedFriendRequestsPageSize, 1, v10)

	local v22 = module.useCallback(function(p3, p4, p5)
		return module.createElement(module12, {
			entity = p4,
			createRow = p3,
			position = p5,
			selected = p5 == v21,
			impressionsTag = "ADDFRIENDSPAGE_TRUSTEDFRIEND_REQUESTS_TILE_IMPRESSIONS"
		})
	end, { v21 })
	local v23 = v17 > 0
	local v24

	if v23 then
		if module11.FRIEND_REQUESTS_DISPLAY_LIMIT <= v17 then
			v24 = ` ({module11.FRIEND_REQUESTS_DISPLAY_LIMIT}+)`
		else
			v24 = ` ({v17})`
		end
	else
		v24 = ""
	end

	local v25 = v20 * 1 < v17

	local ref = module.useRef(nil)

	local ref2 = module.useRef(module4.Signal.new())
	local v26 = useCollectionImpressionsSignal(ref2.current)

	local v27 = useFireUserTileImpressionEvent(v15, 1, namespaces.TrustedFriendRequests)
	local v28 = module.useCallback(function()
		ref2.current:fire()
	end, { ref2 })

	local v29 = module7()

	local v30 = useTokens()
	local v31 = v30.Typography.LabelLarge.FontSize + v30.Padding.Large

	if sectionProps.hide or not v23 then
		return nil
	end

	local createElement = module.createElement
	local v33 = {
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.fromScale(1, 0),
		BackgroundTransparency = 1,
		SelectionImageObject = v8,
		LayoutOrder = layoutOrder,
		ref = ref,
		[module.Change.AbsolutePosition] = v28
	}
	local children = {
		IgnoreAllMenu = module.createElement(module6, {
			open = v29.isMenuOpen,
			closeMenu = v29.closeMenu,
			openPositionY = UDim.new(0, v31),
			anchorRef = v29.iconRef,
			isTrustedFriendRequest = true
		}),
		UserListLayoutAdaptor = 0,
		ScreenSizeImpressionsDetector = 0
	}

	local createElement2 = module.createElement
	local v35 = {
		layoutMode = layoutMode.Vertical,
		entities = v15,
		isScrollEnabled = false,
		initialRowCount = v20,
		hasMore = v25,
		onLoadMore = v19,
		renderRow = v22,
		configs = { showSubtitle = false, showUsernameAsContextualFallback = true },
		header = 0
	}
	local v36 = {
		title = v11.trustedFriendRequestsText .. v24,
		trailingIcon = 0,
		trailingIconRef = 0,
		onTrailingIconActivated = 0
	}
	local v37 = if v23 then v29.menuIcon else nil
	v36.trailingIcon = v37
	v36.trailingIconRef = v29.iconRef
	v36.onTrailingIconActivated = v29.onIconClick
	v35.header = v36
	children.UserListLayoutAdaptor = createElement2(userListLayoutAdaptor, v35)

	children.ScreenSizeImpressionsDetector = module.createElement(screenSizeImpressionsTracker, {
		parentRef = ref,
		pageContext = appPage.AddFriendsPage,
		impressionsTag = "ADDFRIENDSPAGE_TRUSTEDFRIEND_REQUESTS_TILE_IMPRESSIONS",
		sendImpressions = v27,
		scrollViewPositionChangedSignal = v26
	})
	return createElement("Frame", v33, children)
end

return TrustedFriendRequestsSection
