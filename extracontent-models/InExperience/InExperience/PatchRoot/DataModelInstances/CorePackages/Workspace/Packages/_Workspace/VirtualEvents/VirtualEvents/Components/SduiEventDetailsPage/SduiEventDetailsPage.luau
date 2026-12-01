local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local parent = VirtualEvents.Parent

local IXPService = game:GetService("IXPService")
local fireEventDetailsPageVisit = require(VirtualEvents.Analytics.fireEventDetailsPageVisit)
local fetchEventDetailsPage = require(script.Parent.fetchEventDetailsPage)
local getEventDetailsPageKey = require(script.Parent.getEventDetailsPageKey)
local EventDetailsFeedSkeleton = require(script.Parent.EventDetailsFeedSkeleton)
local EventDetailsFullBleedSkeleton = require(script.Parent.EventDetailsFullBleedSkeleton)
local EventDetailsActionBarSkeleton = require(script.Parent.EventDetailsActionBarSkeleton)
require(parent.Navigation)
local Foundation = require(parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local React = require(parent.React)
local Navigation = require(parent.Navigation)
local useNavigation = Navigation.useNavigation
local Navigation2 = require(parent.Navigation)
local useRouteName = Navigation2.useRouteName
local Navigation3 = require(parent.Navigation)
local useNavigationFocus = Navigation3.useNavigationFocus
local RobloxAppHooks = require(parent.RobloxAppHooks)
local useDeviceType = RobloxAppHooks.useDeviceType
local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local SduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
local SduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local DeviceType = RobloxAppEnums.DeviceType
local SharedFlags = require(parent.SharedFlags)
local FFlagLuaAppSduiEventDetailsLogExposure = SharedFlags.FFlagLuaAppSduiEventDetailsLogExposure
local SharedFlags2 = require(parent.SharedFlags)
local FFlagLuaAppSduiEventDetailsCenterSheet = SharedFlags2.FFlagLuaAppSduiEventDetailsCenterSheet

local SharedFlags3 = require(parent.SharedFlags)
local FFlagLuaAppSduiEventDetailsActionBarInFeed = SharedFlags3.FFlagLuaAppSduiEventDetailsActionBarInFeed
local SharedFlags4 = require(parent.SharedFlags)
local FStringLuaAppSduiEventDetailsIxpLayer = SharedFlags4.FStringLuaAppSduiEventDetailsIxpLayer
local SharedFlags5 = require(parent.SharedFlags)
local FFlagSduiPageEntryUseSharedHooks = SharedFlags5.FFlagSduiPageEntryUseSharedHooks

local SharedFlags6 = require(parent.SharedFlags)
local FFlagLuaAppSduiEventDetailsSheetFocusNavigation = SharedFlags6.FFlagLuaAppSduiEventDetailsSheetFocusNavigation

local function getFromPropsOrNavigationParams(p, p2: string) -- 4 equivalent calls inferred from this helper
	local v = p.navigation and p.navigation.getParam("extraProps")
	return p[p2] or v and v[p2]
end

local function SduiEventDetailsPage(p)
	local v = useTokens()

	local virtualEventId = getFromPropsOrNavigationParams(p, "eventId") -- inferred equivalent call
		or p.navigation and p.navigation.getParam("detail")
	local v2 = getFromPropsOrNavigationParams(p, "universeId") -- inferred equivalent call
	local v3 = getFromPropsOrNavigationParams(p, "referralSource") -- inferred equivalent call
	local eventDetailsPageKey = getEventDetailsPageKey(virtualEventId)

	local pageTimer = React.useMemo(function()
		return getFromPropsOrNavigationParams(p, "pageTimer") or SduiLoadTimer.createLoadTimer(AppPage.EventDetails) -- inferred equivalent call
	end, {})

	local v4 = useNavigation()
	local v5 = useRouteName()
	local v6 = useNavigationFocus()
	local preferCenterSheet

	if FFlagLuaAppSduiEventDetailsCenterSheet then
		local v7 = useDeviceType()
		preferCenterSheet = v7 == DeviceType.Desktop or v7 == DeviceType.Tablet
	end

	local v7 = React.useCallback(function()
		if v5 == AppPage.EventDetails and v6 then
			v4.goBack()
		end
	end, { v4, v5, v6 })
	local state, onCloseActivated, onClose, ref2

	if FFlagLuaAppSduiEventDetailsSheetFocusNavigation then
		local setState
		state, setState = React.useState(false)

		onCloseActivated = React.useCallback(function()
			setState(true)
		end, {})

		React.useEffect(function()
			if not v6 then
				setState(false)
			end
		end, { v6 })
		onClose = React.useCallback(function()
			setState(false)
			v7()
		end, { v7 })
		local useEventDetailsSheetFocusNavigation = require(script.Parent.useEventDetailsSheetFocusNavigation)
		local v8 = useEventDetailsSheetFocusNavigation(onCloseActivated, v6)
		local ref = React.useRef(nil)
		local v9 = React.useCallback(function(current)
			if current and ref.current and current ~= ref.current then
				setState(false)
			end

			if current then
				ref.current = current
			end
		end, {})
		local ReactUtils = require(parent.ReactUtils)
		ref2 = ReactUtils.useComposedRef(v8, v9)
	else
		onClose = v7
		state = false
	end

	React.useEffect(function()
		if virtualEventId then
			fetchEventDetailsPage(virtualEventId, pageTimer)
		end
	end, { virtualEventId, pageTimer })

	React.useEffect(function()
		if virtualEventId and FFlagLuaAppSduiEventDetailsLogExposure then
			IXPService:LogFlagLinkedUserLayerExposure(FStringLuaAppSduiEventDetailsIxpLayer)
		end
	end, { virtualEventId })

	React.useEffect(function()
		if virtualEventId then
			fireEventDetailsPageVisit({
				virtualEventId = virtualEventId,
				universeId = tostring(v2 or ""),
				channel = v3 or "link"
			})
		end
	end, { virtualEventId })

	local ref = React.useRef(nil)

	if virtualEventId == nil then
		return nil
	end

	local createElement = React.createElement
	local root = Foundation.Sheet.Root
	local isOpen

	if FFlagLuaAppSduiEventDetailsSheetFocusNavigation and v6 then
		isOpen = not state
	else
		isOpen = v6
	end

	local v8 = {
		isOpen = isOpen,
		snapPoints = { 1 },
		displaySize = Foundation.Enums.DialogSize.Large,
		preferCenterSheet = preferCenterSheet,
		centerSheetHeight = FFlagLuaAppSduiEventDetailsCenterSheet and 1 or nil,
		onClose = onClose,
		ref = ref2
	}

	local v9 = {
		FullBleed = React.createElement(Foundation.Sheet.FullBleed, {
			aspectRatio = 16 / 9
		}, {
			FullBleedContent = React.createElement(SduiFeatureEntryPoint, {
				appPage = AppPage.EventDetails,
				configKey = eventDetailsPageKey,
				identifier = "event_details_sheet_full_bleed",
				loadingSlot = React.createElement(EventDetailsFullBleedSkeleton),
				shouldDisplayError = false,
				Size = UDim2.fromScale(1, 1),
				AutomaticSize = Enum.AutomaticSize.None
			})
		}),
		Content = 0,
		Actions = 0
	}

	local createElement2 = React.createElement
	local content = Foundation.Sheet.Content

	local createElement3 = React.createElement
	local v10 = {
		appPage = AppPage.EventDetails,
		configKey = eventDetailsPageKey,
		identifier = FFlagSduiPageEntryUseSharedHooks and "event_details_feed" or eventDetailsPageKey .. "_event_details_feed",
		onCloseActivated = 0,
		pageTimer = 0,
		includeNavigationHeaderBar = false,
		backgroundStyle = 0,
		disableRootPadding = true,
		scrollingFrameRef = 0,
		snackbarPortalLayoutOrder = 2147483647,
		loadingSlot = 0
	}

	if not FFlagLuaAppSduiEventDetailsSheetFocusNavigation then
		onCloseActivated = nil
	end

	v10.onCloseActivated = onCloseActivated
	v10.pageTimer = pageTimer

	v10.backgroundStyle = v.Color.None

	v10.scrollingFrameRef = ref

	v10.loadingSlot = React.createElement(EventDetailsFeedSkeleton)
	v9.Content = createElement2(content, { scrollingFrameRef = ref }, createElement3(SduiPageEntryPoint, v10))
	local actions

	if not FFlagLuaAppSduiEventDetailsActionBarInFeed then
		actions = React.createElement(Foundation.Sheet.Actions, nil, React.createElement(SduiFeatureEntryPoint, {
			appPage = AppPage.EventDetails,
			configKey = eventDetailsPageKey,
			identifier = "event_details_action_bar",
			loadingSlot = React.createElement(EventDetailsActionBarSkeleton),
			shouldDisplayError = false
		}))
	end

	v9.Actions = actions
	return createElement(root, v8, v9)
end

return React.memo(SduiEventDetailsPage)
