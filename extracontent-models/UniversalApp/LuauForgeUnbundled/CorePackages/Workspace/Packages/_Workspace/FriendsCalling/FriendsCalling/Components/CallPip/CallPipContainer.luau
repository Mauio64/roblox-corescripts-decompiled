local FriendsCallingService = game:GetService("FriendsCallingService")

local FloatingWindow = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FloatingWindow")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/React")
local Responsive = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/Responsive")
local RobloxAppEnums = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/RobloxAppEnums")
local RobloxAppHooks = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/RobloxAppHooks")

local FriendsCallingExternalContext = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Contexts/FriendsCallingExternalContext")
local GetFriendsCallingStore = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Stores/GetFriendsCallingStore")
local passInputThrough = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Utils/passInputThrough")
local CollapsedCallOverlay = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Components/CallPip/CollapsedCallOverlay")
local ExpandedCallOverlay = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Components/CallPip/ExpandedCallOverlay")
local resolveCardLayout = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Components/CallPip/resolveCardLayout")
local useCallPipViewModel = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Components/CallPip/useCallPipViewModel")

local deviceOrientationMode = RobloxAppEnums.DeviceOrientationMode
local friendsCallingParticipantStatus = Enum.FriendsCallingParticipantStatus
local useDeviceInsets = Responsive.useDeviceInsets
local useDeviceOrientation = RobloxAppHooks.useDeviceOrientation
local useTokens = Foundation.Hooks.useTokens

local udim = UDim2.fromOffset(120, 160)
local udim2 = UDim2.fromOffset(44, 120)

local function renderStashedContent(state, p2, visiblePixels)
	local v5 = udim2.X.Offset - visiblePixels
	local createElement = React.createElement
	local view = Foundation.View

	local v7 = {
		Padding = React.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, state ~= FloatingWindow.Edge.Left and 0 or v5),
			PaddingRight = UDim.new(0, state ~= FloatingWindow.Edge.Right and 0 or v5)
		}),
		Icon = 0
	}

	local createElement2 = React.createElement
	local icon = Foundation.Icon
	local v9 = if state == FloatingWindow.Edge.Left then Foundation.Enums.IconName.ChevronLargeRight else Foundation.Enums.IconName.ChevronLargeLeft
	v7.Icon = createElement2(icon, {
		name = v9,
		ref = passInputThrough,
		size = Foundation.Enums.IconSize.XLarge
	})
	return createElement(
		view,
		{
			ref = p2,
			tag = "size-full col align-x-center align-y-center radius-large clip bg-surface-200 stroke-standard stroke-default",
			testId = "friends-calling-pip-stashed"
		},
		v7
	)
end

local function noop() end

local function toggleMicrophone(p2)
	FriendsCallingService:SetMuted(p2)
end

local function toggleConversationAudio(p2)
	FriendsCallingService:SetVolume(p2 and 0 or 0.5)
end

local function CallPipContainer(p2)
	local host = p2.host
	local v5 = useCallPipViewModel(p2.call)
	local isExpanded = v5.isExpanded
	local isRinging = v5.isRinging
	local participants = v5.participants
	local v6 = useTokens()
	local v7 = useDeviceInsets()
	local v8 = useDeviceOrientation() ~= deviceOrientationMode.Landscape
	local state, setState = React.useState(nil)
	local v9 = React.useCallback(function(p3)
		setState(p3)
	end, {})
	local callId = p2.call.callId
	local v10 = React.useCallback(function()
		FriendsCallingService:EndCall(callId, "LuaEndAction")
	end, { callId })
	local tryMuteExperienceVoice = FriendsCallingExternalContext.useFriendsCallingExternal().tryMuteExperienceVoice
	local status = if v5.selfParticipant then v5.selfParticipant.status else nil
	React.useEffect(function()
		if status == friendsCallingParticipantStatus.Joined then
			tryMuteExperienceVoice(false)
		end
	end, { status, tryMuteExperienceVoice })
	local v11 = React.useCallback(function(p3)
		if not p3 then
			tryMuteExperienceVoice(true)

			if GetFriendsCallingStore(false).getCallId(false) ~= callId then
				return
			end
		end

		FriendsCallingService:SetMuted(p3)
	end, { callId, tryMuteExperienceVoice })
	local volume = p2.call.volume
	local state2, setState2 = React.useState(nil)
	local v12 = React.useCallback(function(p3)
		local v14 = if p3.kind == FloatingWindow.PlacementKind.Stashed then p3.edge else nil
		setState2(v14)
	end, {})
	local v13 = resolveCardLayout({
		deviceBounds = v7,
		topStaysOpen = host.isInExperience,
		isPortrait = v8,
		edgeMargin = v6.Padding.Medium
	})

	local stashOptions = v13.collapsed.stashOptions
	local v14

	if isExpanded then
		v14 = React.createElement(ExpandedCallOverlay, {
			connectedAt = v5.connectedAt,
			hasRoundedCorners = v13.expanded.hasRoundedCorners,
			isRinging = isRinging,
			onCollapse = v5.onCollapse,
			onDragInputTarget = v9,
			onEndCall = v10,
			onOpenChat = noop,
			onToggleConversationAudio = toggleConversationAudio,
			onToggleMicrophone = v11,
			participants = participants,
			selfParticipant = v5.selfParticipant,
			callVolume = volume,
			topPadding = v13.expanded.topPadding
		})
	else
		v14 = React.createElement(CollapsedCallOverlay, {
			isRinging = isRinging,
			onDragInputTarget = v9,
			onToggleConversationAudio = toggleConversationAudio,
			onToggleMicrophone = v11,
			participant = participants[1],
			selfParticipant = v5.selfParticipant,
			callVolume = volume
		})
	end

	local createElement = React.createElement
	local window = FloatingWindow.Window

	local v16 = if isExpanded then FloatingWindow.Behaviors.Contained else FloatingWindow.Behaviors.CornerDock
	local v17 = if isExpanded then v13.expanded.boundsInsets else v13.collapsed.boundsInsets

	if state2 ~= nil then
		v14 = renderStashedContent(state2, v9, stashOptions.visiblePixels)
	end

	local v15 = {
		behavior = v16,
		boundsInsets = v17,
		children = v14,
		displayOrder = host.displayOrder,
		dragInputTarget = state,
		dragThreshold = state2 ~= nil and 10 or nil,
		draggable = not (isExpanded and v8),
		enableStash = not isExpanded,
		initialCenter = UDim2.fromScale(0.85, 0.2),
		onActivated = 0,
		onPlacementChanged = 0,
		screenInsets = 0,
		size = 0,
		stashOptions = 0,
		testId = "friends-calling-pip"
	}
	local v18 = if not isExpanded then v5.onExpand else nil
	v15.onActivated = v18
	v15.onPlacementChanged = v12

	v15.screenInsets = Enum.ScreenInsets.None
	local v19 = if state2 == nil then (if isExpanded then v13.expanded.size else udim) else udim2
	v15.size = v19

	v15.stashOptions = stashOptions
	return createElement(window, v15)
end

return CallPipContainer
