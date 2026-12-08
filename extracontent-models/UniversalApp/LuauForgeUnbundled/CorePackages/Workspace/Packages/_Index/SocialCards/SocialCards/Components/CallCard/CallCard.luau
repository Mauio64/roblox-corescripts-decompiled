local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/Foundation")
local FFlagFriendsCallingDebugTraceLua = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/FriendsCalling/FFlagFriendsCallingDebugTraceLua")
local GetFriendsCallingStore = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/FriendsCalling/GetFriendsCallingStore")
local logFriendsCallingTelemetry = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/FriendsCalling/logFriendsCallingTelemetry")
local FriendsCallingTelemetryEvent = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/FriendsCalling/FriendsCallingTelemetryEvent")
local FriendsCallingTelemetryEventType = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/FriendsCalling/FriendsCallingTelemetryEventType")
local FriendsCallingTelemetrySurface = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/FriendsCalling/FriendsCallingTelemetrySurface")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/React")
local v5 = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/Loggers").Logger:new("CallCard")

local icon = Foundation.Icon
local iconSize = Foundation.Enums.IconSize
local text = Foundation.Text
local view = Foundation.View
local useTokens = Foundation.Hooks.useTokens

local CallCardStatus = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/CallCard/CallCardStatus")
local CallDetailsDialog = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/CallCard/CallDetailsDialog")
local mapCallCard = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/CallCard/mapCallCard")
local parseCallCard = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/CallCard/parseCallCard")
local RingingIndicator = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/CallCard/RingingIndicator")
local useCallCard = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/CallCard/useCallCard")

local FriendsCallingService = game:GetService("FriendsCallingService")

local udim = UDim.new(0, 20)

local function CallCard(props)
	local v6 = useTokens()
	local v8, v9, v10, v11, v12 = useCallCard((React.useMemo(function()
		return parseCallCard.parseMessageCard({
			call_id = props.call_id,
			duration_seconds = props.duration_seconds,
			enable_join = props.enable_join,
			is_initiator = props.is_initiator,
			status = props.status
		})
	end, {
		props.call_id,
		props.duration_seconds,
		props.enable_join,
		props.is_initiator,
		props.status
	})))
	local callId = v8.callId
	local conversationId = props.conversationId
	local state, setState = React.useState(false)
	local v13 = React.useCallback(function()
		if FFlagFriendsCallingDebugTraceLua then
			logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallCard, FriendsCallingTelemetryEvent.UserExpandPip, FriendsCallingTelemetryEventType.UserAction, callId)
		end

		GetFriendsCallingStore(false).expand()
	end, FFlagFriendsCallingDebugTraceLua and { callId } or {})
	local v14 = React.useCallback(function()
		setState(false)

		if FFlagFriendsCallingDebugTraceLua then
			logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallCard, FriendsCallingTelemetryEvent.UserAnswerCall, FriendsCallingTelemetryEventType.UserAction, callId)
		end

		local success, result = pcall(function()
			FriendsCallingService:AnswerCall(callId)
		end)

		if not success and FFlagFriendsCallingDebugTraceLua then
			logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallCard, FriendsCallingTelemetryEvent.UserAnswerCallFailed, FriendsCallingTelemetryEventType.Error, callId, {
				error = tostring(result)
			})
		end
	end, { callId })
	local v15 = React.useCallback(function()
		setState(false)
		pcall(function()
			FriendsCallingService:EndCall(callId, "LuaEndAction")
		end)
	end, { callId })
	local v16 = React.useCallback(function()
		setState(false)

		if FFlagFriendsCallingDebugTraceLua then
			logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallCard, FriendsCallingTelemetryEvent.UserStartCall, FriendsCallingTelemetryEventType.UserAction, nil, {
				conversationId = conversationId
			})
		end

		local success, result = pcall(function()
			FriendsCallingService:StartCall({ conversationId = conversationId })
		end)

		if not success then
			if FFlagFriendsCallingDebugTraceLua then
				logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallCard, FriendsCallingTelemetryEvent.UserStartCallFailed, FriendsCallingTelemetryEventType.Error, nil, {
					conversationId = conversationId,
					error = tostring(result)
				})
			end

			v5:debug("FriendsCallingService:StartCall failed: {}", result)
		end
	end, { conversationId })
	local v17 = React.useCallback(function()
		setState(true)
	end, {})
	local v18 = React.useCallback(function()
		setState(false)
	end, {})

	if FFlagFriendsCallingDebugTraceLua then
		React.useEffect(function()
			logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallCard, FriendsCallingTelemetryEvent.CallCardRendered, FriendsCallingTelemetryEventType.CheckPoint, callId, {
				cardSource = v12,
				liveStatus = v11 == nil and "none" or v11,
				status = v8.status
			})
		end, { callId, v8.status, v12, v11 })
	end

	local v20 = if v10 and v9 == nil then v14 else nil
	local v21 = if v9 == nil then v16 else nil
	local v22 = if v10 then v13 else nil
	local v23 = mapCallCard(v8, v20, v21, v22)

	React.useEffect(function()
		setState(false)
	end, { callId, v8.status, v9 })
	local v24 = if v8.status == CallCardStatus.Ongoing then v23.onActivated else v17
	local fn = FFlagFriendsCallingDebugTraceLua and v23.onActivated ~= nil and v24 ~= nil and function()
		local v25

		if v24 == v17 then
			v25 = "openDialog"
		else
			v25 = if v24 == v14 then "answer" elseif v24 == v13 then "expand" else "startCall"
		end

		logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallCard, FriendsCallingTelemetryEvent.UserCallCardClicked, FriendsCallingTelemetryEventType.UserAction, callId, {
			branch = v25,
			cardSource = v12,
			conversationId = conversationId,
			description = v23.description,
			durationSeconds = v8.durationSeconds,
			enableJoin = v8.enableJoin,
			hasLocalCall = v10,
			hasOtherCall = v9 ~= nil,
			isInitiator = v8.isInitiator,
			isRinging = v23.isRinging,
			liveStatus = v11 == nil and "none" or v11,
			status = v8.status,
			title = v23.title
		})

		v24()
	end or v24

	local createElement = React.createElement
	local v26 = {
		Size = UDim2.fromOffset(200, 0),
		cornerRadius = udim,
		onActivated = 0,
		tag = "row align-y-center gap-small auto-y padding-x-medium padding-y-small bg-shift-400",
		testId = 0
	}

	if v23.onActivated == nil then
		fn = nil
	end

	v26.onActivated = fn

	v26.testId = props.testId
	local v27 = {
		Icon = React.createElement(icon, {
			LayoutOrder = 1,
			name = v23.icon,
			size = iconSize.Large,
			style = v6.Color.Content.Muted
		}),
		Content = 0,
		Dialog = 0
	}

	local createElement2 = React.createElement

	local v30 = {
		Title = React.createElement(text, {
			LayoutOrder = 1,
			Text = v23.title,
			tag = "size-full-0 auto-y text-title-medium text-no-wrap text-align-x-left text-truncate-end content-emphasis"
		}),
		Status = 0
	}
	local v31

	if v23.description ~= nil then
		local createElement3 = React.createElement

		local v34 = {
			Description = React.createElement(text, {
				LayoutOrder = 1,
				Text = v23.description,
				tag = "shrink auto-xy text-body-medium text-no-wrap text-align-x-left text-truncate-end content-default"
			}),
			Ringing = 0
		}

		local v35 = if v23.isRinging then React.createElement(RingingIndicator, {
			LayoutOrder = 2
		}) else nil
		v34.Ringing = v35
		v31 = createElement3(
			view,
			{
				LayoutOrder = 2,
				tag = "row align-y-center gap-xsmall size-full-0 auto-y"
			},
			v34
		)
	end

	v30.Status = v31
	v27.Content = createElement2(view, { LayoutOrder = 2, tag = "col fill auto-y" }, v30)

	local v32 = if state then React.createElement(CallDetailsDialog, {
		participantIds = props.otherParticipantIds,
		isIncoming = v23.isRinging,
		onAccept = v14,
		onDecline = v15,
		onCall = v16,
		onClose = v18
	}) else nil
	v27.Dialog = v32
	return createElement(view, v26, v27)
end

return CallCard
