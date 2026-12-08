local HttpService = game:GetService("HttpService")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/React")
local ToastNotification = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/ToastNotification")
local ToastNotificationsProtocol = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/ToastNotificationsProtocol")

local CallToastUpdate = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Enums/CallToastUpdate")
local FFlagFriendsCallingDebugTraceLua = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Flags/FFlagFriendsCallingDebugTraceLua")
local Logger = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Logger")
local logFriendsCallingTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Telemetry/logFriendsCallingTelemetry")
local FriendsCallingTelemetryEvent = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Enums/FriendsCallingTelemetryEvent")
local FriendsCallingTelemetryEventType = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Enums/FriendsCallingTelemetryEventType")
local FriendsCallingTelemetrySurface = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Enums/FriendsCallingTelemetrySurface")

local lifecycleEvents = ToastNotification.LifecycleEvents
local notificationTypeEnum = ToastNotification.ToastNotificationTypeModule.NotificationTypeEnum
local default = ToastNotificationsProtocol.ToastNotificationProtocol.default

local friendsCallingEndReason = Enum.FriendsCallingEndReason
local friendsCallingPhase = Enum.FriendsCallingPhase

local v5 = { Missed = CallToastUpdate.ShowMissed, Canceled = CallToastUpdate.ShowMissed }

local function getToastUpdateForCall(p2)
	if p2.Phase == friendsCallingPhase.Ended and p2.EndReason ~= friendsCallingEndReason.None then
		return v5[p2.EndReason.Name] or CallToastUpdate.Dismiss
	end

	if p2.Phase == friendsCallingPhase.Active then
		return CallToastUpdate.Dismiss
	end

	return CallToastUpdate.Keep
end

local function findCallById(items, p2)
	for k, item in items do
		if item.ClassName == "FriendsCallingInstance" and item.CallId == p2 then
			return item
		end
	end

	return nil
end

local function readCallPayload(json)
	local success, result = pcall(function()
		return HttpService:JSONDecode(json).callData
	end)

	if not success or typeof(result) ~= "string" then
		logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.Toast, FriendsCallingTelemetryEvent.ToastPayloadDecodeFailed, FriendsCallingTelemetryEventType.Error, nil, {
			error = success and "missing callData" or tostring(result)
		})

		return nil, nil
	end

	local success2, result2 = pcall(function()
		return HttpService:JSONDecode(result).callId
	end)

	if not success2 then
		logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.Toast, FriendsCallingTelemetryEvent.ToastPayloadDecodeFailed, FriendsCallingTelemetryEventType.Error, nil, {
			error = tostring(result2)
		})

		return nil, nil
	end

	if typeof(result2) == "string" then
		return result2, result
	end

	logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.Toast, FriendsCallingTelemetryEvent.ToastPayloadDecodeFailed, FriendsCallingTelemetryEventType.Error, nil, {
		error = "missing callId"
	})

	return nil, result
end

local function applyToastUpdate(p2, p3)
	if p3 == CallToastUpdate.ShowMissed then
		default:updateNotification(p2, "missed")
	elseif p3 == CallToastUpdate.Dismiss then
		default:dismissNotification(p2)
	end
end

local function VoiceCallReceivedEventReceiver(p2): nil
	local friendsCallingService = p2.friendsCallingService or game:GetService("FriendsCallingService")

	local ref = React.useRef({})

	local function stopFollowingToast(p3)
		for k, v6 in ref.current do
			if v6 == p3 then
				ref.current[k] = nil
				break
			end
		end
	end

	local function findFollowedCallId(p3)
		for k, v6 in ref.current do
			if v6 == p3 then
				return k
			end
		end

		return nil
	end

	local function updateToast(callId, p3)
		local v6 = ref.current[callId]

		if v6 == nil or p3 == CallToastUpdate.Keep then
			return
		end

		ref.current[callId] = nil
		Logger:debug(
			"{} - toast {}: notificationId={}, callId={}",
			"VoiceCallReceivedEventReceiver",
			p3,
			v6,
			callId
		)

		if p3 == CallToastUpdate.ShowMissed then
			default:updateNotification(v6, "missed")
		elseif p3 == CallToastUpdate.Dismiss then
			default:dismissNotification(v6)
		end

		if FFlagFriendsCallingDebugTraceLua then
			logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.Toast, FriendsCallingTelemetryEvent.ToastUpdated, FriendsCallingTelemetryEventType.CheckPoint, callId, {
				update = p3
			})
		end
	end

	React.useEffect(function()
		local connection = default:listenToDisplayNotification(function(data)
			if data == nil or data.notificationType ~= notificationTypeEnum.VoiceCallReceived then
				return
			end

			local v6, v7

			if FFlagFriendsCallingDebugTraceLua then
				v6, v7 = readCallPayload(data.lifecycleData)

				if v6 == nil or v7 == nil then
					if data.content == nil or data.content.currentState ~= "missed" then
						return
					end

					local notificationId = data.notificationId

					for k, v8 in ref.current do
						if v8 == notificationId then
							ref.current[k] = nil
							return
						end
					end

					return
				end
			else
				v7 = HttpService:JSONDecode(data.lifecycleData).callData
				v6 = HttpService:JSONDecode(v7).callId
			end

			local v8 = not (data.content == nil) and data.content.currentState == "missed"

			if v8 then
				if FFlagFriendsCallingDebugTraceLua then
					logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.Toast, FriendsCallingTelemetryEvent.IncomingToast, FriendsCallingTelemetryEventType.CheckPoint, v6, {
						branch = "showingMissed"
					})
				end

				local notificationId = data.notificationId

				for k, v9 in ref.current do
					if v9 == notificationId then
						ref.current[k] = nil
						return
					end
				end
			else
				local children = friendsCallingService:GetChildren()
				local v9 = nil

				for k, child in children do
					if child.ClassName == "FriendsCallingInstance" and child.CallId == v6 then
						v9 = child
						break
					end
				end

				Logger:debug(
					"{} - display: notificationId={}, callId={}, phase={}, endReason={}",
					"VoiceCallReceivedEventReceiver",
					data.notificationId,
					v6,
					not v9 and "<no instance>" or v9.Phase.Name,
					not v9 and "" or v9.EndReason.Name
				)
				local v11

				if v9 then
					if
						v9.Phase == friendsCallingPhase.Ended
						and v9.EndReason ~= friendsCallingEndReason.None
					then
						v11 = v5[v9.EndReason.Name] or CallToastUpdate.Dismiss
					else
						v11 = if v9.Phase == friendsCallingPhase.Active then CallToastUpdate.Dismiss else CallToastUpdate.Keep
					end
				else
					v11 = CallToastUpdate.Keep
				end

				if FFlagFriendsCallingDebugTraceLua then
					logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.Toast, FriendsCallingTelemetryEvent.IncomingToast, FriendsCallingTelemetryEventType.CheckPoint, v6, {
						branch = v9 == nil and "receiveCall" or v11,
						phase = not v9 and "none" or v9.Phase.Name
					})
				end

				if v11 == CallToastUpdate.Keep then
					ref.current[v6] = data.notificationId
				else
					local notificationId = data.notificationId

					if v11 == CallToastUpdate.ShowMissed then
						default:updateNotification(notificationId, "missed")
					elseif v11 == CallToastUpdate.Dismiss then
						default:dismissNotification(notificationId)
					end
				end

				if v9 == nil then
					friendsCallingService:ReceiveCall(v7)
				end
			end
		end)

		local connection2 = default:listenToDismissNotification(function(p3)
			if p3 ~= nil then
				Logger:debug(
					"{} - toast dismissed: notificationId={}",
					"VoiceCallReceivedEventReceiver",
					p3.notificationId
				)

				if FFlagFriendsCallingDebugTraceLua then
					local notificationId = p3.notificationId
					local v6 = nil

					for k, v8 in ref.current do
						if v8 == notificationId then
							v6 = k
							break
						end
					end

					if v6 ~= nil then
						logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.Toast, FriendsCallingTelemetryEvent.ToastDismissed, FriendsCallingTelemetryEventType.CheckPoint, v6)
					end
				end

				local notificationId = p3.notificationId

				for k, v6 in ref.current do
					if v6 == notificationId then
						ref.current[k] = nil
						return
					end
				end
			end
		end)

		return function()
			connection:Disconnect()
			connection2:Disconnect()
		end
	end, { friendsCallingService })

	React.useEffect(function()
		local v6 = {}

		local function followCall(instance)
			if instance.ClassName ~= "FriendsCallingInstance" or v6[instance] ~= nil then
				return
			end

			local function onCallChanged(p3)
				Logger:debug(
					"{} - call {}: callId={}, phase={}, endReason={}, followed={}",
					"VoiceCallReceivedEventReceiver",
					p3,
					instance.CallId,
					instance.Phase.Name,
					instance.EndReason.Name,
					(tostring(ref.current[instance.CallId] ~= nil))
				)

				local callId = instance.CallId
				local v8 = instance
				local v9

				if
					v8.Phase == friendsCallingPhase.Ended
					and v8.EndReason ~= friendsCallingEndReason.None
				then
					v9 = v5[v8.EndReason.Name] or CallToastUpdate.Dismiss
				else
					v9 = if v8.Phase == friendsCallingPhase.Active then CallToastUpdate.Dismiss else CallToastUpdate.Keep
				end

				updateToast(callId, v9)
			end
			v6[instance] = instance.Changed:Connect(onCallChanged)
			Logger:debug(
				"{} - call {}: callId={}, phase={}, endReason={}, followed={}",
				"VoiceCallReceivedEventReceiver",
				"followed",
				instance.CallId,
				instance.Phase.Name,
				instance.EndReason.Name,
				(tostring(ref.current[instance.CallId] ~= nil))
			)

			local callId = instance.CallId
			local v8

			if
				instance.Phase == friendsCallingPhase.Ended
				and instance.EndReason ~= friendsCallingEndReason.None
			then
				v8 = v5[instance.EndReason.Name] or CallToastUpdate.Dismiss
			else
				v8 = if instance.Phase == friendsCallingPhase.Active then CallToastUpdate.Dismiss else CallToastUpdate.Keep
			end

			updateToast(callId, v8)
		end

		local function onCallReleased(data)
			local connection = v6[data]

			if connection == nil then
				return
			end

			connection:Disconnect()
			v6[data] = nil
			local v7

			if
				data.Phase == friendsCallingPhase.Ended
				and data.EndReason ~= friendsCallingEndReason.None
			then
				v7 = v5[data.EndReason.Name] or CallToastUpdate.Dismiss
			else
				v7 = if data.Phase == friendsCallingPhase.Active then CallToastUpdate.Dismiss else CallToastUpdate.Keep
			end

			if v7 == CallToastUpdate.Keep then
				v7 = CallToastUpdate.Dismiss
			end

			Logger:debug(
				"{} - call released: callId={}, phase={}, endReason={}, update={}, followed={}",
				"VoiceCallReceivedEventReceiver",
				data.CallId,
				data.Phase.Name,
				data.EndReason.Name,
				v7,
				(tostring(ref.current[data.CallId] ~= nil))
			)

			updateToast(data.CallId, v7)
		end

		local childAddedConnection = friendsCallingService.ChildAdded:Connect(followCall)
		local childRemovedConnection = friendsCallingService.ChildRemoved:Connect(onCallReleased)

		for i, child in friendsCallingService:GetChildren() do
			if not (child.ClassName == "FriendsCallingInstance" and v6[child] == nil) then
				continue
			end

			local function onCallChanged(p3)
				Logger:debug(
					"{} - call {}: callId={}, phase={}, endReason={}, followed={}",
					"VoiceCallReceivedEventReceiver",
					p3,
					child.CallId,
					child.Phase.Name,
					child.EndReason.Name,
					(tostring(ref.current[child.CallId] ~= nil))
				)

				local callId = child.CallId
				local v8 = child
				local v9

				if
					v8.Phase == friendsCallingPhase.Ended
					and v8.EndReason ~= friendsCallingEndReason.None
				then
					v9 = v5[v8.EndReason.Name] or CallToastUpdate.Dismiss
				else
					v9 = if v8.Phase == friendsCallingPhase.Active then CallToastUpdate.Dismiss else CallToastUpdate.Keep
				end

				updateToast(callId, v9)
			end
			v6[child] = child.Changed:Connect(onCallChanged)
			Logger:debug(
				"{} - call {}: callId={}, phase={}, endReason={}, followed={}",
				"VoiceCallReceivedEventReceiver",
				"followed",
				child.CallId,
				child.Phase.Name,
				child.EndReason.Name,
				(tostring(ref.current[child.CallId] ~= nil))
			)

			local callId = child.CallId
			local v8

			if
				child.Phase == friendsCallingPhase.Ended
				and child.EndReason ~= friendsCallingEndReason.None
			then
				v8 = v5[child.EndReason.Name] or CallToastUpdate.Dismiss
			else
				v8 = if child.Phase == friendsCallingPhase.Active then CallToastUpdate.Dismiss else CallToastUpdate.Keep
			end

			updateToast(callId, v8)
		end

		return function()
			childAddedConnection:Disconnect()
			childRemovedConnection:Disconnect()

			for k, connection in v6 do
				connection:Disconnect()
			end
		end
	end, { friendsCallingService })

	React.useEffect(function()
		return lifecycleEvents:RegisterCallback(
			lifecycleEvents.ToastEvents.UserAction,
			notificationTypeEnum.VoiceCallReceived,
			function(p3)
				local visualItem = p3 and p3.visualItem

				if p3 == nil or p3.userActionType ~= "click" or visualItem == nil then
					return
				end

				local v6, v7

				if FFlagFriendsCallingDebugTraceLua then
					v6, v7 = readCallPayload(visualItem.actionEventParams)

					if v7 == nil or v6 == nil and visualItem.visualItemName ~= "Call" then
						return
					end
				else
					v7 = HttpService:JSONDecode(visualItem.actionEventParams).callData
					v6 = HttpService:JSONDecode(v7).callId
				end

				Logger:debug(
					"{} - toast button: {}, callId={}",
					"VoiceCallReceivedEventReceiver",
					visualItem.visualItemName,
					v6
				)

				if visualItem.visualItemName == "AnswerCall" then
					if FFlagFriendsCallingDebugTraceLua then
						logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.Toast, FriendsCallingTelemetryEvent.UserToastAnswer, FriendsCallingTelemetryEventType.UserAction, v6)
					end

					friendsCallingService:AnswerCall(v6)
				elseif visualItem.visualItemName == "DeclineCall" then
					if FFlagFriendsCallingDebugTraceLua then
						logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.Toast, FriendsCallingTelemetryEvent.UserToastDecline, FriendsCallingTelemetryEventType.UserAction, v6)
					end

					friendsCallingService:EndCall(v6, "ToastEndAction")
				elseif visualItem.visualItemName == "Call" then
					local jsonDecode = HttpService:JSONDecode(v7)
					local conversationId = jsonDecode.conversationId
					local v8 = not (conversationId == nil) and conversationId ~= ""

					if FFlagFriendsCallingDebugTraceLua then
						logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.Toast, FriendsCallingTelemetryEvent.UserToastCallBack, FriendsCallingTelemetryEventType.UserAction, v6, {
							hasConversation = v8
						})
					end

					if v8 or jsonDecode.inviterUserId ~= nil then
						local v9 = v8 and { conversationId = conversationId } or {
							participantIds = { jsonDecode.inviterUserId }
						}
						local success, result = pcall(function()
							friendsCallingService:StartCall(v9)
						end)

						if not success then
							if FFlagFriendsCallingDebugTraceLua then
								logFriendsCallingTelemetry(
									FriendsCallingTelemetrySurface.Toast,
									FriendsCallingTelemetryEvent.UserToastCallBackFailed,
									FriendsCallingTelemetryEventType.Error,
									v6,
									{ error = tostring(result) }
								)
							end

							Logger:warning(
								"{} - Calling back {} failed: {}",
								"VoiceCallReceivedEventReceiver",
								v6,
								(tostring(result))
							)
						end
					else
						if FFlagFriendsCallingDebugTraceLua then
							logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.Toast, FriendsCallingTelemetryEvent.UserToastCallBackFailed, FriendsCallingTelemetryEventType.Error, v6, {
								error = "no conversation or caller"
							})
						end

						Logger:warning(
							"{} - Cannot call back {}: no conversation or caller",
							"VoiceCallReceivedEventReceiver",
							v6
						)
					end
				end
			end
		)
	end, { friendsCallingService })

	return nil
end

return VoiceCallReceivedEventReceiver
