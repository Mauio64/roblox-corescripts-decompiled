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
local FFlagFriendsCallingDebugTraceLua = require(FriendsCalling.Flags.FFlagFriendsCallingDebugTraceLua)
local GetFriendsCallingStore = require(FriendsCalling.Stores.GetFriendsCallingStore)
local logFriendsCallingTelemetry = require(FriendsCalling.Telemetry.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEvent = require(FriendsCalling.Enums.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventType = require(FriendsCalling.Enums.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurface = require(FriendsCalling.Enums.FriendsCallingTelemetrySurface)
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

local function toggleMicrophone(flag: boolean) -- 1 equivalent call inferred from this helper
	FriendsCallingService:SetMuted(flag)
end

local function toggleConversationAudio(flag: boolean) -- 1 equivalent call inferred from this helper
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
		if FFlagFriendsCallingDebugTraceLua then
			logFriendsCallingTelemetry(
				FriendsCallingTelemetrySurface.CallPip,
				FriendsCallingTelemetryEvent.UserEndCall,
				FriendsCallingTelemetryEventType.UserAction,
				callId,
				{ reason = "LuaEndAction" }
			)
		end

		FriendsCallingService:EndCall(callId, "LuaEndAction")
	end, { callId })
	local v3 = FriendsCallingExternalContext.useFriendsCallingExternal()
	local tryMuteExperienceVoice = v3.tryMuteExperienceVoice
	local onOpenChat = v3.onOpenChat
	local conversationId = p.call.conversationId
	local onOpenChat2 = React.useCallback(function()
		if onOpenChat == nil or conversationId == "" then
			return
		end

		v.onCollapse()
		onOpenChat(conversationId)
	end, { conversationId, onOpenChat, v.onCollapse })
	local status

	if v.selfParticipant then
		status = v.selfParticipant.status
	else
		status = nil
	end

	React.useEffect(function()
		if status == FriendsCallingParticipantStatus.Joined then
			if FFlagFriendsCallingDebugTraceLua then
				logFriendsCallingTelemetry(
					FriendsCallingTelemetrySurface.CallPip,
					FriendsCallingTelemetryEvent.AutoMuteExperienceVoice,
					FriendsCallingTelemetryEventType.CheckPoint,
					callId
				)
			end

			tryMuteExperienceVoice(false)
		end
	end, FFlagFriendsCallingDebugTraceLua and { callId, status, tryMuteExperienceVoice } or {
		status,
		tryMuteExperienceVoice
	})

	local onToggleMicrophone = React.useCallback(function(muted: boolean)
		if FFlagFriendsCallingDebugTraceLua then
			logFriendsCallingTelemetry(
				FriendsCallingTelemetrySurface.CallPip,
				FriendsCallingTelemetryEvent.UserSetMuted,
				FriendsCallingTelemetryEventType.UserAction,
				callId,
				{ muted = muted }
			)
		end

		if not muted then
			tryMuteExperienceVoice(true)

			if GetFriendsCallingStore(false).getCallId(false) ~= callId then
				if FFlagFriendsCallingDebugTraceLua then
					logFriendsCallingTelemetry(
						FriendsCallingTelemetrySurface.CallPip,
						FriendsCallingTelemetryEvent.UnmuteAbortedCallChanged,
						FriendsCallingTelemetryEventType.Error,
						callId
					)
				end

				return
			end
		end

		toggleMicrophone(muted) -- inferred equivalent call
	end, { callId, tryMuteExperienceVoice })
	local onToggleConversationAudio = toggleConversationAudio

	if FFlagFriendsCallingDebugTraceLua then
		onToggleConversationAudio = React.useCallback(function(muted: boolean)
			logFriendsCallingTelemetry(
				FriendsCallingTelemetrySurface.CallPip,
				FriendsCallingTelemetryEvent.UserSetVolume,
				FriendsCallingTelemetryEventType.UserAction,
				callId,
				{
					muted = muted,
					volume = muted and 0 or 0.5
				}
			)
			toggleConversationAudio(muted) -- inferred equivalent call
		end, { callId })
	end

	local volume = p.call.volume
	local state2, setState2 = React.useState(nil)
	local v4 = React.useCallback(function(p2)
		local v4

		if p2.kind == FloatingWindow.PlacementKind.Stashed then
			v4 = p2.edge
		end

		setState2(v4)
	end, {})
	local onPlacementChanged

	if FFlagFriendsCallingDebugTraceLua then
		onPlacementChanged = React.useCallback(function(data)
			v4(data)
			local v5 = { kind = tostring(data.kind) }

			if data.kind == FloatingWindow.PlacementKind.Stashed then
				v5.edge = tostring(data.edge)
			elseif data.kind == FloatingWindow.PlacementKind.CornerDocked then
				v5.corner = tostring(data.corner)
			end

			logFriendsCallingTelemetry(
				FriendsCallingTelemetrySurface.CallPip,
				FriendsCallingTelemetryEvent.PipPlacementChanged,
				FriendsCallingTelemetryEventType.CheckPoint,
				callId,
				v5
			)
		end, { callId, v4 })
		local ref = React.useRef(false)
		React.useEffect(function()
			if not ref.current and state2 == nil then
				return
			end

			ref.current = true
			logFriendsCallingTelemetry(
				FriendsCallingTelemetrySurface.CallPip,
				FriendsCallingTelemetryEvent.PipStashed,
				FriendsCallingTelemetryEventType.CheckPoint,
				callId,
				{
					edge = state2 == nil and "none" or tostring(state2)
				}
			)
		end, { callId, state2 })
	else
		onPlacementChanged = v4
	end

	local cardLayout = resolveCardLayout({
		deviceBounds = deviceBounds,
		topStaysOpen = host.isInExperience,
		isPortrait = isPortrait,
		edgeMargin = v2.Padding.Medium
	})

	local stashOptions = cardLayout.collapsed.stashOptions
	local children

	if isExpanded then
		local createElement = React.createElement
		local v5 = {
			connectedAt = v.connectedAt,
			hasRoundedCorners = cardLayout.expanded.hasRoundedCorners,
			isRinging = isRinging,
			onCollapse = v.onCollapse,
			onDragInputTarget = onDragInputTarget,
			onEndCall = onEndCall,
			onOpenChat = 0,
			onToggleConversationAudio = 0,
			onToggleMicrophone = 0,
			participants = 0,
			selfParticipant = 0,
			callVolume = 0,
			topPadding = 0
		}

		if conversationId == "" or onOpenChat == nil then
			onOpenChat2 = nil
		end

		v5.onOpenChat = onOpenChat2
		v5.onToggleConversationAudio = onToggleConversationAudio
		v5.onToggleMicrophone = onToggleMicrophone
		v5.participants = participants
		v5.selfParticipant = v.selfParticipant
		v5.callVolume = volume
		v5.topPadding = cardLayout.expanded.topPadding
		children = createElement(ExpandedCallOverlay, v5)
	else
		children = React.createElement(CollapsedCallOverlay, {
			isRinging = isRinging,
			onDragInputTarget = onDragInputTarget,
			onToggleConversationAudio = onToggleConversationAudio,
			onToggleMicrophone = onToggleMicrophone,
			participant = participants[1],
			selfParticipant = v.selfParticipant,
			callVolume = volume
		})
	end

	local createElement = React.createElement
	local window = FloatingWindow.Window
	local v5 = {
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
	local boundsInsets

	if isExpanded then
		boundsInsets = cardLayout.expanded.boundsInsets
	else
		boundsInsets = cardLayout.collapsed.boundsInsets
	end

	v5.boundsInsets = boundsInsets

	if state2 ~= nil then
		children = renderStashedContent(state2, onDragInputTarget, stashOptions.visiblePixels)
	end

	v5.children = children

	v5.displayOrder = host.displayOrder
	v5.dragInputTarget = state
	v5.dragThreshold = state2 ~= nil and 10 or nil

	v5.draggable = not (isExpanded and isPortrait)
	v5.enableStash = not isExpanded
	v5.initialCenter = UDim2.fromScale(0.85, 0.2)
	local onActivated

	if not isExpanded then
		onActivated = v.onExpand
	end

	v5.onActivated = onActivated
	v5.onPlacementChanged = onPlacementChanged

	v5.screenInsets = Enum.ScreenInsets.None
	local size

	if state2 == nil then
		size = if isExpanded then cardLayout.expanded.size else udim
	else
		size = udim2
	end

	v5.size = size

	v5.stashOptions = stashOptions
	return createElement(window, v5)
end

return CallPipContainer
