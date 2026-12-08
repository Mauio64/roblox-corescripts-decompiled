local FriendsCallingService = game:GetService("FriendsCallingService")

local FloatingWindow = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FloatingWindow")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/React")
local Responsive = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/Responsive")
local RobloxAppEnums = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/RobloxAppEnums")
local RobloxAppHooks = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/RobloxAppHooks")

local FriendsCallingExternalContext = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Contexts/FriendsCallingExternalContext")
local FFlagFriendsCallingDebugTraceLua = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Flags/FFlagFriendsCallingDebugTraceLua")
local GetFriendsCallingStore = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Stores/GetFriendsCallingStore")
local logFriendsCallingTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Telemetry/logFriendsCallingTelemetry")
local FriendsCallingTelemetryEvent = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Enums/FriendsCallingTelemetryEvent")
local FriendsCallingTelemetryEventType = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Enums/FriendsCallingTelemetryEventType")
local FriendsCallingTelemetrySurface = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Enums/FriendsCallingTelemetrySurface")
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
		if FFlagFriendsCallingDebugTraceLua then
			logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallPip, FriendsCallingTelemetryEvent.UserEndCall, FriendsCallingTelemetryEventType.UserAction, callId, {
				reason = "LuaEndAction"
			})
		end

		FriendsCallingService:EndCall(callId, "LuaEndAction")
	end, { callId })
	local v11 = FriendsCallingExternalContext.useFriendsCallingExternal()
	local tryMuteExperienceVoice = v11.tryMuteExperienceVoice
	local onOpenChat = v11.onOpenChat
	local conversationId = p2.call.conversationId
	local v12 = React.useCallback(function()
		if onOpenChat == nil or conversationId == "" then
			return
		end

		v5.onCollapse()
		onOpenChat(conversationId)
	end, { conversationId, onOpenChat, v5.onCollapse })
	local status = if v5.selfParticipant then v5.selfParticipant.status else nil
	React.useEffect(function()
		if status == friendsCallingParticipantStatus.Joined then
			if FFlagFriendsCallingDebugTraceLua then
				logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallPip, FriendsCallingTelemetryEvent.AutoMuteExperienceVoice, FriendsCallingTelemetryEventType.CheckPoint, callId)
			end

			tryMuteExperienceVoice(false)
		end
	end, FFlagFriendsCallingDebugTraceLua and { callId, status, tryMuteExperienceVoice } or { status, tryMuteExperienceVoice })

	local v13 = React.useCallback(function(p3)
		if FFlagFriendsCallingDebugTraceLua then
			logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallPip, FriendsCallingTelemetryEvent.UserSetMuted, FriendsCallingTelemetryEventType.UserAction, callId, {
				muted = p3
			})
		end

		if not p3 then
			tryMuteExperienceVoice(true)

			if GetFriendsCallingStore(false).getCallId(false) ~= callId then
				if FFlagFriendsCallingDebugTraceLua then
					logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallPip, FriendsCallingTelemetryEvent.UnmuteAbortedCallChanged, FriendsCallingTelemetryEventType.Error, callId)
				end

				return
			end
		end

		FriendsCallingService:SetMuted(p3)
	end, { callId, tryMuteExperienceVoice })
	local v14 = toggleConversationAudio

	if FFlagFriendsCallingDebugTraceLua then
		v14 = React.useCallback(function(p3)
			logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallPip, FriendsCallingTelemetryEvent.UserSetVolume, FriendsCallingTelemetryEventType.UserAction, callId, {
				muted = p3,
				volume = p3 and 0 or 0.5
			})
			FriendsCallingService:SetVolume(p3 and 0 or 0.5)
		end, { callId })
	end

	local volume = p2.call.volume
	local state2, setState2 = React.useState(nil)
	local v15 = React.useCallback(function(p3)
		local v17 = if p3.kind == FloatingWindow.PlacementKind.Stashed then p3.edge else nil
		setState2(v17)
	end, {})
	local v16

	if FFlagFriendsCallingDebugTraceLua then
		v16 = React.useCallback(function(data)
			v15(data)
			local v17 = { kind = tostring(data.kind) }

			if data.kind == FloatingWindow.PlacementKind.Stashed then
				v17.edge = tostring(data.edge)
			elseif data.kind == FloatingWindow.PlacementKind.CornerDocked then
				v17.corner = tostring(data.corner)
			end

			logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallPip, FriendsCallingTelemetryEvent.PipPlacementChanged, FriendsCallingTelemetryEventType.CheckPoint, callId, v17)
		end, { callId, v15 })
		local ref = React.useRef(false)
		React.useEffect(function()
			if not ref.current and state2 == nil then
				return
			end

			ref.current = true
			logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallPip, FriendsCallingTelemetryEvent.PipStashed, FriendsCallingTelemetryEventType.CheckPoint, callId, {
				edge = state2 == nil and "none" or tostring(state2)
			})
		end, { callId, state2 })
	else
		v16 = v15
	end

	local v17 = resolveCardLayout({
		deviceBounds = v7,
		topStaysOpen = host.isInExperience,
		isPortrait = v8,
		edgeMargin = v6.Padding.Medium
	})

	local stashOptions = v17.collapsed.stashOptions
	local v18

	if isExpanded then
		local createElement = React.createElement
		local v20 = {
			connectedAt = v5.connectedAt,
			hasRoundedCorners = v17.expanded.hasRoundedCorners,
			isRinging = isRinging,
			onCollapse = v5.onCollapse,
			onDragInputTarget = v9,
			onEndCall = v10,
			onOpenChat = 0,
			onToggleConversationAudio = 0,
			onToggleMicrophone = 0,
			participants = 0,
			selfParticipant = 0,
			callVolume = 0,
			topPadding = 0
		}

		if conversationId == "" or onOpenChat == nil then
			v12 = nil
		end

		v20.onOpenChat = v12
		v20.onToggleConversationAudio = v14
		v20.onToggleMicrophone = v13
		v20.participants = participants
		v20.selfParticipant = v5.selfParticipant
		v20.callVolume = volume
		v20.topPadding = v17.expanded.topPadding
		v18 = createElement(ExpandedCallOverlay, v20)
	else
		v18 = React.createElement(CollapsedCallOverlay, {
			isRinging = isRinging,
			onDragInputTarget = v9,
			onToggleConversationAudio = v14,
			onToggleMicrophone = v13,
			participant = participants[1],
			selfParticipant = v5.selfParticipant,
			callVolume = volume
		})
	end

	local createElement = React.createElement
	local window = FloatingWindow.Window
	local v19 = {
		behavior = FloatingWindow.Behaviors.CornerDock,
		boundsInsets = 0,
		children = 0,
		displayOrder = 0,
		dragInputTarget = 0,
		dragThreshold = 0,
		draggable = 0,
		enableStash = 0,
		initialCenter = 0,
		onActivated = 0,
		onPlacementChanged = 0,
		screenInsets = 0,
		size = 0,
		stashOptions = 0,
		testId = "friends-calling-pip"
	}
	local v20 = if isExpanded then v17.expanded.boundsInsets else v17.collapsed.boundsInsets
	v19.boundsInsets = v20

	if state2 ~= nil then
		v18 = renderStashedContent(state2, v9, stashOptions.visiblePixels)
	end

	v19.children = v18

	v19.displayOrder = host.displayOrder
	v19.dragInputTarget = state
	v19.dragThreshold = state2 ~= nil and 10 or nil

	v19.draggable = not (isExpanded and v8)
	v19.enableStash = not isExpanded
	v19.initialCenter = UDim2.fromScale(0.85, 0.2)
	local v21 = if not isExpanded then v5.onExpand else nil
	v19.onActivated = v21
	v19.onPlacementChanged = v16

	v19.screenInsets = Enum.ScreenInsets.None
	local v22 = if state2 == nil then (if isExpanded then v17.expanded.size else udim) else udim2
	v19.size = v22

	v19.stashOptions = stashOptions
	return createElement(window, v19)
end

return CallPipContainer
