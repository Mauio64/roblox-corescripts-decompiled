local IXPService = game:GetService("IXPService")
local fireEventDetailsPageVisit = require("@game/CorePackages/Workspace/Packages/_Workspace/VirtualEvents/VirtualEvents/Analytics/fireEventDetailsPageVisit")
local fetchEventDetailsPage = require("@game/CorePackages/Workspace/Packages/_Workspace/VirtualEvents/VirtualEvents/Components/SduiEventDetailsPage/fetchEventDetailsPage")
local getEventDetailsPageKey = require("@game/CorePackages/Workspace/Packages/_Workspace/VirtualEvents/VirtualEvents/Components/SduiEventDetailsPage/getEventDetailsPageKey")
local EventDetailsFeedSkeleton = require("@game/CorePackages/Workspace/Packages/_Workspace/VirtualEvents/VirtualEvents/Components/SduiEventDetailsPage/EventDetailsFeedSkeleton")
local EventDetailsFullBleedSkeleton = require("@game/CorePackages/Workspace/Packages/_Workspace/VirtualEvents/VirtualEvents/Components/SduiEventDetailsPage/EventDetailsFullBleedSkeleton")
local EventDetailsActionBarSkeleton = require("@game/CorePackages/Workspace/Packages/_Workspace/VirtualEvents/VirtualEvents/Components/SduiEventDetailsPage/EventDetailsActionBarSkeleton")
require("@game/CorePackages/Workspace/Packages/_Workspace/VirtualEvents/Navigation")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/VirtualEvents/Foundation")
local useTokens = Foundation.Hooks.useTokens
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/VirtualEvents/React")
local useNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/VirtualEvents/Navigation").useNavigation
local useRouteName = require("@game/CorePackages/Workspace/Packages/_Workspace/VirtualEvents/Navigation").useRouteName
local useNavigationFocus = require("@game/CorePackages/Workspace/Packages/_Workspace/VirtualEvents/Navigation").useNavigationFocus
local useDeviceType = require("@game/CorePackages/Workspace/Packages/_Workspace/VirtualEvents/RobloxAppHooks").useDeviceType
local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/VirtualEvents/SduiSharedUtilities")
local sduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
local sduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint
local sduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local RobloxAppEnums = require("@game/CorePackages/Workspace/Packages/_Workspace/VirtualEvents/RobloxAppEnums")
local appPage = RobloxAppEnums.AppPage
local deviceType = RobloxAppEnums.DeviceType
local fFlagLuaAppSduiEventDetailsLogExposure = require("@game/CorePackages/Workspace/Packages/_Workspace/VirtualEvents/SharedFlags").FFlagLuaAppSduiEventDetailsLogExposure
local fFlagLuaAppSduiEventDetailsCenterSheet = require("@game/CorePackages/Workspace/Packages/_Workspace/VirtualEvents/SharedFlags").FFlagLuaAppSduiEventDetailsCenterSheet

local fFlagLuaAppSduiEventDetailsActionBarInFeed = require("@game/CorePackages/Workspace/Packages/_Workspace/VirtualEvents/SharedFlags").FFlagLuaAppSduiEventDetailsActionBarInFeed
local fStringLuaAppSduiEventDetailsIxpLayer = require("@game/CorePackages/Workspace/Packages/_Workspace/VirtualEvents/SharedFlags").FStringLuaAppSduiEventDetailsIxpLayer
local fFlagSduiPageEntryUseSharedHooks = require("@game/CorePackages/Workspace/Packages/_Workspace/VirtualEvents/SharedFlags").FFlagSduiPageEntryUseSharedHooks

local fFlagLuaAppSduiEventDetailsSheetFocusNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/VirtualEvents/SharedFlags").FFlagLuaAppSduiEventDetailsSheetFocusNavigation

local function getFromPropsOrNavigationParams(p2, p3)
	local v5 = p2.navigation and p2.navigation.getParam("extraProps")
	return p2[p3] or v5 and v5[p3]
end

local function SduiEventDetailsPage(props)
	local v5 = useTokens()
	local v6 = props.navigation and props.navigation.getParam("extraProps")
	local eventId = props.eventId
		or v6 and v6.eventId
		or props.navigation and props.navigation.getParam("detail")
	local v7 = props.navigation and props.navigation.getParam("extraProps")
	local universeId = props.universeId or v7 and v7.universeId
	local v8 = props.navigation and props.navigation.getParam("extraProps")
	local referralSource = props.referralSource or v8 and v8.referralSource

	local v9 = getEventDetailsPageKey(eventId)

	local v10 = React.useMemo(function()
		local v11 = props
		local v12 = v11.navigation and v11.navigation.getParam("extraProps")
		return v11.pageTimer or v12 and v12.pageTimer or sduiLoadTimer.createLoadTimer(appPage.EventDetails)
	end, {})

	local v11 = useNavigation()
	local v12 = useRouteName()
	local v13 = useNavigationFocus()
	local v14

	if fFlagLuaAppSduiEventDetailsCenterSheet then
		local v15 = useDeviceType()
		v14 = v15 == deviceType.Desktop or v15 == deviceType.Tablet
	end

	local v15 = React.useCallback(function()
		if v12 == appPage.EventDetails and v13 then
			v11.goBack()
		end
	end, { v11, v12, v13 })
	local state, v16, v17, v18

	if fFlagLuaAppSduiEventDetailsSheetFocusNavigation then
		local setState
		state, setState = React.useState(false)

		v16 = React.useCallback(function()
			setState(true)
		end, {})

		React.useEffect(function()
			if not v13 then
				setState(false)
			end
		end, { v13 })
		v17 = React.useCallback(function()
			setState(false)
			v15()
		end, { v15 })
		local v19 = require("@game/CorePackages/Workspace/Packages/_Workspace/VirtualEvents/VirtualEvents/Components/SduiEventDetailsPage/useEventDetailsSheetFocusNavigation")(v16, v13)
		local ref = React.useRef(nil)
		local v20 = React.useCallback(function(current)
			if current and ref.current and current ~= ref.current then
				setState(false)
			end

			if current then
				ref.current = current
			end
		end, {})
		v18 = require("@game/CorePackages/Workspace/Packages/_Workspace/VirtualEvents/ReactUtils").useComposedRef(v19, v20)
	else
		v17 = v15
		state = false
	end

	React.useEffect(function()
		if eventId then
			fetchEventDetailsPage(eventId, v10)
		end
	end, { eventId, v10 })

	React.useEffect(function()
		if eventId and fFlagLuaAppSduiEventDetailsLogExposure then
			IXPService:LogFlagLinkedUserLayerExposure(fStringLuaAppSduiEventDetailsIxpLayer)
		end
	end, { eventId })

	React.useEffect(function()
		if eventId then
			fireEventDetailsPageVisit({
				virtualEventId = eventId,
				universeId = tostring(universeId or ""),
				channel = referralSource or "link"
			})
		end
	end, { eventId })

	local ref = React.useRef(nil)

	if eventId == nil then
		return nil
	end

	local createElement = React.createElement
	local root = Foundation.Sheet.Root
	local v20 = if fFlagLuaAppSduiEventDetailsSheetFocusNavigation and v13 then not state else v13
	local v19 = {
		isOpen = v20,
		snapPoints = { 1 },
		displaySize = Foundation.Enums.DialogSize.Large,
		preferCenterSheet = v14,
		centerSheetHeight = fFlagLuaAppSduiEventDetailsCenterSheet and 1 or nil,
		onClose = v17,
		ref = v18
	}

	local v21 = {
		FullBleed = React.createElement(Foundation.Sheet.FullBleed, {
			aspectRatio = 16 / 9
		}, {
			FullBleedContent = React.createElement(sduiFeatureEntryPoint, {
				appPage = appPage.EventDetails,
				configKey = v9,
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
	local v24 = {
		appPage = appPage.EventDetails,
		configKey = v9,
		identifier = fFlagSduiPageEntryUseSharedHooks and "event_details_feed" or v9 .. "_event_details_feed",
		onCloseActivated = 0,
		pageTimer = 0,
		includeNavigationHeaderBar = false,
		backgroundStyle = 0,
		disableRootPadding = true,
		scrollingFrameRef = 0,
		snackbarPortalLayoutOrder = 2147483647,
		loadingSlot = 0
	}

	if not fFlagLuaAppSduiEventDetailsSheetFocusNavigation then
		v16 = nil
	end

	v24.onCloseActivated = v16
	v24.pageTimer = v10

	v24.backgroundStyle = v5.Color.None

	v24.scrollingFrameRef = ref

	v24.loadingSlot = React.createElement(EventDetailsFeedSkeleton)
	v21.Content = createElement2(
		content,
		{ scrollingFrameRef = ref },
		createElement3(sduiPageEntryPoint, v24)
	)

	local v25 = if not fFlagLuaAppSduiEventDetailsActionBarInFeed then React.createElement(
		Foundation.Sheet.Actions,
		nil,
		React.createElement(sduiFeatureEntryPoint, {
			appPage = appPage.EventDetails,
			configKey = v9,
			identifier = "event_details_action_bar",
			loadingSlot = React.createElement(EventDetailsActionBarSkeleton),
			shouldDisplayError = false
		})
	) else nil
	v21.Actions = v25
	return createElement(root, v19, v21)
end

return React.memo(SduiEventDetailsPage)
