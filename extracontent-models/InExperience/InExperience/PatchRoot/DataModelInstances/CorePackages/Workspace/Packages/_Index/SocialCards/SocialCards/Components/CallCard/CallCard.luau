local SocialCards = script:FindFirstAncestor("SocialCards")
local parent = SocialCards.Parent

local Foundation = require(parent.Foundation)
local FFlagFriendsCallingDebugTraceLua = require(parent.FriendsCalling.FFlagFriendsCallingDebugTraceLua)
local GetFriendsCallingStore = require(parent.FriendsCalling.GetFriendsCallingStore)
local logFriendsCallingTelemetry = require(parent.FriendsCalling.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEvent = require(parent.FriendsCalling.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventType = require(parent.FriendsCalling.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurface = require(parent.FriendsCalling.FriendsCallingTelemetrySurface)
local React = require(parent.React)
local Loggers = require(parent.Loggers)
local v = Loggers.Logger:new(script.Name)

local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize
local Text = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

local CallCardStatus = require(SocialCards.Components.CallCard.CallCardStatus)
local CallDetailsDialog = require(SocialCards.Components.CallCard.CallDetailsDialog)
local mapCallCard = require(SocialCards.Components.CallCard.mapCallCard)
local parseCallCard = require(SocialCards.Components.CallCard.parseCallCard)
local RingingIndicator = require(SocialCards.Components.CallCard.RingingIndicator)
local useCallCard = require(SocialCards.Components.CallCard.useCallCard)

local FriendsCallingService = game:GetService("FriendsCallingService")

local udim = UDim.new(0, 20)

local function CallCard(props)
	local v2 = useTokens()
	local v3, v4, hasLocalCall, v5, cardSource = useCallCard((React.useMemo(function()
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
	local callId = v3.callId
	local conversationId = props.conversationId
	local state, setState = React.useState(false)
	local v6 = React.useCallback(function()
		if FFlagFriendsCallingDebugTraceLua then
			logFriendsCallingTelemetry(
				FriendsCallingTelemetrySurface.CallCard,
				FriendsCallingTelemetryEvent.UserExpandPip,
				FriendsCallingTelemetryEventType.UserAction,
				callId
			)
		end

		GetFriendsCallingStore(false).expand()
	end, FFlagFriendsCallingDebugTraceLua and { callId } or {})
	local onAccept = React.useCallback(function()
		setState(false)

		if FFlagFriendsCallingDebugTraceLua then
			logFriendsCallingTelemetry(
				FriendsCallingTelemetrySurface.CallCard,
				FriendsCallingTelemetryEvent.UserAnswerCall,
				FriendsCallingTelemetryEventType.UserAction,
				callId
			)
		end

		local success, result = pcall(function()
			FriendsCallingService:AnswerCall(callId)
		end)

		if not success and FFlagFriendsCallingDebugTraceLua then
			logFriendsCallingTelemetry(
				FriendsCallingTelemetrySurface.CallCard,
				FriendsCallingTelemetryEvent.UserAnswerCallFailed,
				FriendsCallingTelemetryEventType.Error,
				callId,
				{ error = tostring(result) }
			)
		end
	end, { callId })
	local onDecline = React.useCallback(function()
		setState(false)
		pcall(function()
			FriendsCallingService:EndCall(callId, "LuaEndAction")
		end)
	end, { callId })
	local onCall = React.useCallback(function()
		setState(false)

		if FFlagFriendsCallingDebugTraceLua then
			logFriendsCallingTelemetry(
				FriendsCallingTelemetrySurface.CallCard,
				FriendsCallingTelemetryEvent.UserStartCall,
				FriendsCallingTelemetryEventType.UserAction,
				nil,
				{ conversationId = conversationId }
			)
		end

		local success, result = pcall(function()
			FriendsCallingService:StartCall({ conversationId = conversationId })
		end)

		if not success then
			if FFlagFriendsCallingDebugTraceLua then
				logFriendsCallingTelemetry(
					FriendsCallingTelemetrySurface.CallCard,
					FriendsCallingTelemetryEvent.UserStartCallFailed,
					FriendsCallingTelemetryEventType.Error,
					nil,
					{ conversationId = conversationId, error = tostring(result) }
				)
			end

			v:debug("FriendsCallingService:StartCall failed: {}", result)
		end
	end, { conversationId })
	local v7 = React.useCallback(function()
		setState(true)
	end, {})
	local onClose = React.useCallback(function()
		setState(false)
	end, {})

	if FFlagFriendsCallingDebugTraceLua then
		React.useEffect(function()
			logFriendsCallingTelemetry(
				FriendsCallingTelemetrySurface.CallCard,
				FriendsCallingTelemetryEvent.CallCardRendered,
				FriendsCallingTelemetryEventType.CheckPoint,
				callId,
				{
					cardSource = cardSource,
					liveStatus = v5 == nil and "none" or v5,
					status = v3.status
				}
			)
		end, { callId, v3.status, cardSource, v5 })
	end

	local v8

	if hasLocalCall and v4 == nil then
		v8 = onAccept
	end

	local v9

	if v4 == nil then
		v9 = onCall
	end

	local v10

	if hasLocalCall then
		v10 = v6
	end

	local v11 = mapCallCard(v3, v8, v9, v10)

	React.useEffect(function()
		setState(false)
	end, { callId, v3.status, v4 })
	local v12

	if v3.status == CallCardStatus.Ongoing then
		v12 = v11.onActivated
	else
		v12 = v7
	end

	local fn = FFlagFriendsCallingDebugTraceLua and v11.onActivated ~= nil and v12 ~= nil and function()
		local branch

		if v12 == v7 then
			branch = "openDialog"
		elseif v12 == onAccept then
			branch = "answer"
		elseif v12 == v6 then
			branch = "expand"
		else
			branch = "startCall"
		end

		logFriendsCallingTelemetry(
			FriendsCallingTelemetrySurface.CallCard,
			FriendsCallingTelemetryEvent.UserCallCardClicked,
			FriendsCallingTelemetryEventType.UserAction,
			callId,
			{
				branch = branch,
				cardSource = cardSource,
				conversationId = conversationId,
				description = v11.description,
				durationSeconds = v3.durationSeconds,
				enableJoin = v3.enableJoin,
				hasLocalCall = hasLocalCall,
				hasOtherCall = v4 ~= nil,
				isInitiator = v3.isInitiator,
				isRinging = v11.isRinging,
				liveStatus = v5 == nil and "none" or v5,
				status = v3.status,
				title = v11.title
			}
		)

		v12()
	end or v12

	local createElement = React.createElement
	local v13 = {
		Size = UDim2.fromOffset(200, 0),
		cornerRadius = udim,
		onActivated = 0,
		tag = "row align-y-center gap-small auto-y padding-x-medium padding-y-small bg-shift-400",
		testId = 0
	}

	if v11.onActivated == nil then
		fn = nil
	end

	v13.onActivated = fn

	v13.testId = props.testId
	local v14 = {
		Icon = React.createElement(Icon, {
			LayoutOrder = 1,
			name = v11.icon,
			size = IconSize.Large,
			style = v2.Color.Content.Muted
		}),
		Content = 0,
		Dialog = 0
	}

	local createElement2 = React.createElement

	local v15 = {
		Title = React.createElement(Text, {
			LayoutOrder = 1,
			Text = v11.title,
			tag = "size-full-0 auto-y text-title-medium text-no-wrap text-align-x-left text-truncate-end content-emphasis"
		}),
		Status = 0
	}
	local status

	if v11.description ~= nil then
		local createElement3 = React.createElement

		local v16 = {
			Description = React.createElement(Text, {
				LayoutOrder = 1,
				Text = v11.description,
				tag = "shrink auto-xy text-body-medium text-no-wrap text-align-x-left text-truncate-end content-default"
			}),
			Ringing = 0
		}
		local ringing

		if v11.isRinging then
			ringing = React.createElement(RingingIndicator, { LayoutOrder = 2 })
		end

		v16.Ringing = ringing
		status = createElement3(
			View,
			{ LayoutOrder = 2, tag = "row align-y-center gap-xsmall size-full-0 auto-y" },
			v16
		)
	end

	v15.Status = status
	v14.Content = createElement2(View, { LayoutOrder = 2, tag = "col fill auto-y" }, v15)
	local dialog

	if state then
		dialog = React.createElement(CallDetailsDialog, {
			participantIds = props.otherParticipantIds,
			isIncoming = v11.isRinging,
			onAccept = onAccept,
			onDecline = onDecline,
			onCall = onCall,
			onClose = onClose
		})
	end

	v14.Dialog = dialog
	return createElement(View, v13, v14)
end

return CallCard
