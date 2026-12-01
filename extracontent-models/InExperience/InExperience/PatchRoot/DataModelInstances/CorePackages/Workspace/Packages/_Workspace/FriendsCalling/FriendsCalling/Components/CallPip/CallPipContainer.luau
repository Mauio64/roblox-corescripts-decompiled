local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local parent = FriendsCalling.Parent

local FriendsCallingService = game:GetService("FriendsCallingService")

local FloatingWindow = require(parent.FloatingWindow)
local Foundation = require(parent.Foundation)
local React = require(parent.React)
local Responsive = require(parent.Responsive)
local RobloxAppEnums = require(parent.RobloxAppEnums)
local RobloxAppHooks = require(parent.RobloxAppHooks)

local FriendsCallingExternalContext = require(FriendsCalling.Contexts.FriendsCallingExternalContext)
local GetFriendsCallingStore = require(FriendsCalling.Stores.GetFriendsCallingStore)
local passInputThrough = require(FriendsCalling.Utils.passInputThrough)
local CollapsedCallOverlay = require(script.Parent.CollapsedCallOverlay)
local ExpandedCallOverlay = require(script.Parent.ExpandedCallOverlay)
local resolveCardLayout = require(script.Parent.resolveCardLayout)
local useCallPipViewModel = require(script.Parent.useCallPipViewModel)

local DeviceOrientationMode = RobloxAppEnums.DeviceOrientationMode
local FriendsCallingParticipantStatus = Enum.FriendsCallingParticipantStatus
local useDeviceInsets = Responsive.useDeviceInsets
local useDeviceOrientation = RobloxAppHooks.useDeviceOrientation
local useTokens = Foundation.Hooks.useTokens

local udim = UDim2.fromOffset(120, 160)
local udim2 = UDim2.fromOffset(44, 120)

local function renderStashedContent(state, ref, visiblePixels: number)
	local v = udim2.X.Offset - visiblePixels
	local createElement = React.createElement
	local view = Foundation.View

	local v2 = {
		Padding = React.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, state ~= FloatingWindow.Edge.Left and 0 or v),
			PaddingRight = UDim.new(0, state ~= FloatingWindow.Edge.Right and 0 or v)
		}),
		Icon = 0
	}

	local createElement2 = React.createElement
	local icon = Foundation.Icon
	local name

	if state == FloatingWindow.Edge.Left then
		name = Foundation.Enums.IconName.ChevronLargeRight
	else
		name = Foundation.Enums.IconName.ChevronLargeLeft
	end

	v2.Icon = createElement2(icon, {
		name = name,
		ref = passInputThrough,
		size = Foundation.Enums.IconSize.XLarge
	})
	return createElement(
		view,
		{
			ref = ref,
			tag = "size-full col align-x-center align-y-center radius-large clip bg-surface-200 stroke-standard stroke-default",
			testId = "friends-calling-pip-stashed"
		},
		v2
	)
end

local function noop() end

local function toggleMicrophone(flag: boolean) -- 1 equivalent call inferred from this helper
	FriendsCallingService:SetMuted(flag)
end

local function toggleConversationAudio(flag: boolean)
	FriendsCallingService:SetVolume(flag and 0 or 0.5)
end

local function CallPipContainer(p)
	local host = p.host
	local v = useCallPipViewModel(p.call)
	local isExpanded = v.isExpanded
	local isRinging = v.isRinging
	local participants = v.participants
	local v2 = useTokens()
	local deviceBounds = useDeviceInsets()
	local isPortrait = useDeviceOrientation() ~= DeviceOrientationMode.Landscape
	local state, setState = React.useState(nil)
	local onDragInputTarget = React.useCallback(function(p2)
		setState(p2)
	end, {})
	local callId = p.call.callId
	local onEndCall = React.useCallback(function()
		FriendsCallingService:EndCall(callId, "LuaEndAction")
	end, { callId })
	local tryMuteExperienceVoice = FriendsCallingExternalContext.useFriendsCallingExternal().tryMuteExperienceVoice
	local status

	if v.selfParticipant then
		status = v.selfParticipant.status
	else
		status = nil
	end

	React.useEffect(function()
		if status == FriendsCallingParticipantStatus.Joined then
			tryMuteExperienceVoice(false)
		end
	end, { status, tryMuteExperienceVoice })
	local onToggleMicrophone = React.useCallback(function(flag: boolean)
		if not flag then
			tryMuteExperienceVoice(true)

			if GetFriendsCallingStore(false).getCallId(false) ~= callId then
				return
			end
		end

		toggleMicrophone(flag) -- inferred equivalent call
	end, { callId, tryMuteExperienceVoice })
	local volume = p.call.volume
	local state2, setState2 = React.useState(nil)
	local onPlacementChanged = React.useCallback(function(p2)
		local v3

		if p2.kind == FloatingWindow.PlacementKind.Stashed then
			v3 = p2.edge
		end

		setState2(v3)
	end, {})
	local cardLayout = resolveCardLayout({
		deviceBounds = deviceBounds,
		topStaysOpen = host.isInExperience,
		isPortrait = isPortrait,
		edgeMargin = v2.Padding.Medium
	})

	local stashOptions = cardLayout.collapsed.stashOptions
	local children

	if isExpanded then
		children = React.createElement(ExpandedCallOverlay, {
			connectedAt = v.connectedAt,
			hasRoundedCorners = cardLayout.expanded.hasRoundedCorners,
			isRinging = isRinging,
			onCollapse = v.onCollapse,
			onDragInputTarget = onDragInputTarget,
			onEndCall = onEndCall,
			onOpenChat = noop,
			onToggleConversationAudio = toggleConversationAudio,
			onToggleMicrophone = onToggleMicrophone,
			participants = participants,
			selfParticipant = v.selfParticipant,
			callVolume = volume,
			topPadding = cardLayout.expanded.topPadding
		})
	else
		children = React.createElement(CollapsedCallOverlay, {
			isRinging = isRinging,
			onDragInputTarget = onDragInputTarget,
			onToggleConversationAudio = toggleConversationAudio,
			onToggleMicrophone = onToggleMicrophone,
			participant = participants[1],
			selfParticipant = v.selfParticipant,
			callVolume = volume
		})
	end

	local createElement = React.createElement
	local window = FloatingWindow.Window
	local behavior

	if isExpanded then
		behavior = FloatingWindow.Behaviors.Contained
	else
		behavior = FloatingWindow.Behaviors.CornerDock
	end

	local boundsInsets

	if isExpanded then
		boundsInsets = cardLayout.expanded.boundsInsets
	else
		boundsInsets = cardLayout.collapsed.boundsInsets
	end

	if state2 ~= nil then
		children = renderStashedContent(state2, onDragInputTarget, stashOptions.visiblePixels)
	end

	local v3 = {
		behavior = behavior,
		boundsInsets = boundsInsets,
		children = children,
		displayOrder = host.displayOrder,
		dragInputTarget = state,
		dragThreshold = state2 ~= nil and 10 or nil,
		draggable = not (isExpanded and isPortrait),
		enableStash = not isExpanded,
		initialCenter = UDim2.fromScale(0.85, 0.2),
		onActivated = 0,
		onPlacementChanged = 0,
		screenInsets = 0,
		size = 0,
		stashOptions = 0,
		testId = "friends-calling-pip"
	}
	local onActivated

	if not isExpanded then
		onActivated = v.onExpand
	end

	v3.onActivated = onActivated
	v3.onPlacementChanged = onPlacementChanged

	v3.screenInsets = Enum.ScreenInsets.None
	local size

	if state2 == nil then
		size = if isExpanded then cardLayout.expanded.size else udim
	else
		size = udim2
	end

	v3.size = size

	v3.stashOptions = stashOptions
	return createElement(window, v3)
end

return CallPipContainer
