local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local parent = FriendsCalling.Parent

local HttpService = game:GetService("HttpService")

local React = require(parent.React)
local ToastNotification = require(parent.ToastNotification)
local ToastNotificationsProtocol = require(parent.ToastNotificationsProtocol)

local CallToastUpdate = require(FriendsCalling.Enums.CallToastUpdate)
local FFlagFriendsCallingDebugTraceLua = require(FriendsCalling.Flags.FFlagFriendsCallingDebugTraceLua)
local Logger = require(FriendsCalling.Logger)
local logFriendsCallingTelemetry = require(FriendsCalling.Telemetry.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEvent = require(FriendsCalling.Enums.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventType = require(FriendsCalling.Enums.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurface = require(FriendsCalling.Enums.FriendsCallingTelemetrySurface)

local LifecycleEvents = ToastNotification.LifecycleEvents
local NotificationTypeEnum = ToastNotification.ToastNotificationTypeModule.NotificationTypeEnum
local default = ToastNotificationsProtocol.ToastNotificationProtocol.default

local FriendsCallingEndReason = Enum.FriendsCallingEndReason
local FriendsCallingPhase = Enum.FriendsCallingPhase

local v = { Missed = CallToastUpdate.ShowMissed, Canceled = CallToastUpdate.ShowMissed }

local function getToastUpdateForCall(p) -- 4 equivalent calls inferred from this helper
	if p.Phase == FriendsCallingPhase.Ended and p.EndReason ~= FriendsCallingEndReason.None then
		return v[p.EndReason.Name] or CallToastUpdate.Dismiss
	end

	if p.Phase == FriendsCallingPhase.Active then
		return CallToastUpdate.Dismiss
	end

	return CallToastUpdate.Keep
end

local function findCallById(children, p: string) -- 1 equivalent call inferred from this helper
	for _, item in children do
		if item.ClassName == "FriendsCallingInstance" and item.CallId == p then
			return item
		end
	end

	return nil
end

local function readCallPayload(json: string)
	local success, result = pcall(function()
		return HttpService:JSONDecode(json).callData
	end)

	if not success or typeof(result) ~= "string" then
		logFriendsCallingTelemetry(
			FriendsCallingTelemetrySurface.Toast,
			FriendsCallingTelemetryEvent.ToastPayloadDecodeFailed,
			FriendsCallingTelemetryEventType.Error,
			nil,
			{
				error = success and "missing callData" or tostring(result)
			}
		)

		return nil, nil
	end

	local success2, result2 = pcall(function()
		return HttpService:JSONDecode(result).callId
	end)

	if not success2 then
		logFriendsCallingTelemetry(
			FriendsCallingTelemetrySurface.Toast,
			FriendsCallingTelemetryEvent.ToastPayloadDecodeFailed,
			FriendsCallingTelemetryEventType.Error,
			nil,
			{ error = tostring(result2) }
		)

		return nil, nil
	end

	if typeof(result2) == "string" then
		return result2, result
	end

	logFriendsCallingTelemetry(
		FriendsCallingTelemetrySurface.Toast,
		FriendsCallingTelemetryEvent.ToastPayloadDecodeFailed,
		FriendsCallingTelemetryEventType.Error,
		nil,
		{ error = "missing callId" }
	)

	return nil, result
end

local function applyToastUpdate(p: string, p2) -- 2 equivalent calls inferred from this helper
	if p2 == CallToastUpdate.ShowMissed then
		default:updateNotification(p, "missed")
	elseif p2 == CallToastUpdate.Dismiss then
		default:dismissNotification(p)
	end
end

local function VoiceCallReceivedEventReceiver(p): nil
	local friendsCallingService = p.friendsCallingService or game:GetService("FriendsCallingService")

	local ref = React.useRef({})

	local function stopFollowingToast(notificationId: string) -- 3 equivalent calls inferred from this helper
		for k, v2 in ref.current do
			if v2 == notificationId then
				ref.current[k] = nil
				break
			end
		end
	end

	local function findFollowedCallId(notificationId: string) -- 1 equivalent call inferred from this helper
		for k, v2 in ref.current do
			if v2 == notificationId then
				return k
			end
		end

		return nil
	end

	local function updateToast(callId: string, update)
		local v2 = ref.current[callId]

		if v2 == nil or update == CallToastUpdate.Keep then
			return
		end

		ref.current[callId] = nil
		Logger:debug("{} - toast {}: notificationId={}, callId={}", script.Name, update, v2, callId)
		applyToastUpdate(v2, update) -- inferred equivalent call

		if FFlagFriendsCallingDebugTraceLua then
			logFriendsCallingTelemetry(
				FriendsCallingTelemetrySurface.Toast,
				FriendsCallingTelemetryEvent.ToastUpdated,
				FriendsCallingTelemetryEventType.CheckPoint,
				callId,
				{ update = update }
			)
		end
	end

	React.useEffect(function()
		local connection = default:listenToDisplayNotification(function(data)
			if data == nil or data.notificationType ~= NotificationTypeEnum.VoiceCallReceived then
				return
			end

			local v2, v3

			if FFlagFriendsCallingDebugTraceLua then
				v2, v3 = readCallPayload(data.lifecycleData)

				if v2 == nil or v3 == nil then
					if data.content ~= nil and data.content.currentState == "missed" then
						stopFollowingToast(data.notificationId) -- inferred equivalent call
					end

					return
				end
			else
				v3 = HttpService:JSONDecode(data.lifecycleData).callData
				v2 = HttpService:JSONDecode(v3).callId
			end

			local v4

			if data.content == nil then
				v4 = false
			else
				v4 = data.content.currentState == "missed"
			end

			if v4 then
				if FFlagFriendsCallingDebugTraceLua then
					logFriendsCallingTelemetry(
						FriendsCallingTelemetrySurface.Toast,
						FriendsCallingTelemetryEvent.IncomingToast,
						FriendsCallingTelemetryEventType.CheckPoint,
						v2,
						{ branch = "showingMissed" }
					)
				end

				stopFollowingToast(data.notificationId) -- inferred equivalent call
			else
				local callById = findCallById(friendsCallingService:GetChildren(), v2) -- inferred equivalent call
				Logger:debug(
					"{} - display: notificationId={}, callId={}, phase={}, endReason={}",
					script.Name,
					data.notificationId,
					v2,
					not callById and "<no instance>" or callById.Phase.Name,
					not callById and "" or callById.EndReason.Name
				)
				local v5

				if callById then
					v5 = getToastUpdateForCall(callById) -- inferred equivalent call
				else
					v5 = CallToastUpdate.Keep
				end

				if FFlagFriendsCallingDebugTraceLua then
					logFriendsCallingTelemetry(
						FriendsCallingTelemetrySurface.Toast,
						FriendsCallingTelemetryEvent.IncomingToast,
						FriendsCallingTelemetryEventType.CheckPoint,
						v2,
						{
							branch = callById == nil and "receiveCall" or v5,
							phase = not callById and "none" or callById.Phase.Name
						}
					)
				end

				if v5 == CallToastUpdate.Keep then
					ref.current[v2] = data.notificationId
				else
					applyToastUpdate(data.notificationId, v5) -- inferred equivalent call
				end

				if callById == nil then
					friendsCallingService:ReceiveCall(v3)
				end
			end
		end)

		local connection2 = default:listenToDismissNotification(function(p2)
			if p2 ~= nil then
				Logger:debug("{} - toast dismissed: notificationId={}", script.Name, p2.notificationId)

				if FFlagFriendsCallingDebugTraceLua then
					local followedCallId = findFollowedCallId(p2.notificationId) -- inferred equivalent call

					if followedCallId ~= nil then
						logFriendsCallingTelemetry(
							FriendsCallingTelemetrySurface.Toast,
							FriendsCallingTelemetryEvent.ToastDismissed,
							FriendsCallingTelemetryEventType.CheckPoint,
							followedCallId
						)
					end
				end

				stopFollowingToast(p2.notificationId) -- inferred equivalent call
			end
		end)

		return function()
			connection:Disconnect()
			connection2:Disconnect()
		end
	end, { friendsCallingService })

	React.useEffect(function()
		local v2 = {}

		local function followCall(instance)
			if instance.ClassName ~= "FriendsCallingInstance" or v2[instance] ~= nil then
				return
			end

			local function onCallChanged(p2: string) -- 1 equivalent call inferred from this helper
				Logger:debug(
					"{} - call {}: callId={}, phase={}, endReason={}, followed={}",
					script.Name,
					p2,
					instance.CallId,
					instance.Phase.Name,
					instance.EndReason.Name,
					(tostring(ref.current[instance.CallId] ~= nil))
				)

				updateToast(instance.CallId, getToastUpdateForCall(instance)) -- inferred equivalent call
			end
			v2[instance] = instance.Changed:Connect(onCallChanged)
			onCallChanged("followed") -- inferred equivalent call
		end

		local function onCallReleased(data)
			local connection = v2[data]

			if connection == nil then
				return
			end

			connection:Disconnect()
			v2[data] = nil
			local toastUpdateForCall = getToastUpdateForCall(data) -- inferred equivalent call

			if toastUpdateForCall == CallToastUpdate.Keep then
				toastUpdateForCall = CallToastUpdate.Dismiss
			end

			Logger:debug(
				"{} - call released: callId={}, phase={}, endReason={}, update={}, followed={}",
				script.Name,
				data.CallId,
				data.Phase.Name,
				data.EndReason.Name,
				toastUpdateForCall,
				(tostring(ref.current[data.CallId] ~= nil))
			)

			updateToast(data.CallId, toastUpdateForCall)
		end

		local childAddedConnection = friendsCallingService.ChildAdded:Connect(followCall)
		local childRemovedConnection = friendsCallingService.ChildRemoved:Connect(onCallReleased)

		for _, child in friendsCallingService:GetChildren() do
			if not (child.ClassName == "FriendsCallingInstance" and v2[child] == nil) then
				continue
			end

			local function onCallChanged(p2: string) -- 1 equivalent call inferred from this helper
				Logger:debug(
					"{} - call {}: callId={}, phase={}, endReason={}, followed={}",
					script.Name,
					p2,
					child.CallId,
					child.Phase.Name,
					child.EndReason.Name,
					(tostring(ref.current[child.CallId] ~= nil))
				)

				updateToast(child.CallId, getToastUpdateForCall(child)) -- inferred equivalent call
			end
			v2[child] = child.Changed:Connect(onCallChanged)
			onCallChanged("followed") -- inferred equivalent call
		end

		return function()
			childAddedConnection:Disconnect()
			childRemovedConnection:Disconnect()

			for _, connection in v2 do
				connection:Disconnect()
			end
		end
	end, { friendsCallingService })

	React.useEffect(function()
		return LifecycleEvents:RegisterCallback(
			LifecycleEvents.ToastEvents.UserAction,
			NotificationTypeEnum.VoiceCallReceived,
			function(p2)
				local visualItem = p2 and p2.visualItem

				if p2 == nil or p2.userActionType ~= "click" or visualItem == nil then
					return
				end

				local v2, v3

				if FFlagFriendsCallingDebugTraceLua then
					v2, v3 = readCallPayload(visualItem.actionEventParams)

					if v3 == nil or v2 == nil and visualItem.visualItemName ~= "Call" then
						return
					end
				else
					v3 = HttpService:JSONDecode(visualItem.actionEventParams).callData
					v2 = HttpService:JSONDecode(v3).callId
				end

				Logger:debug("{} - toast button: {}, callId={}", script.Name, visualItem.visualItemName, v2)

				if visualItem.visualItemName == "AnswerCall" then
					if FFlagFriendsCallingDebugTraceLua then
						logFriendsCallingTelemetry(
							FriendsCallingTelemetrySurface.Toast,
							FriendsCallingTelemetryEvent.UserToastAnswer,
							FriendsCallingTelemetryEventType.UserAction,
							v2
						)
					end

					friendsCallingService:AnswerCall(v2)
				elseif visualItem.visualItemName == "DeclineCall" then
					if FFlagFriendsCallingDebugTraceLua then
						logFriendsCallingTelemetry(
							FriendsCallingTelemetrySurface.Toast,
							FriendsCallingTelemetryEvent.UserToastDecline,
							FriendsCallingTelemetryEventType.UserAction,
							v2
						)
					end

					friendsCallingService:EndCall(v2, "ToastEndAction")
				elseif visualItem.visualItemName == "Call" then
					local jsonDecode = HttpService:JSONDecode(v3)
					local conversationId = jsonDecode.conversationId
					local hasConversation

					if conversationId == nil then
						hasConversation = false
					else
						hasConversation = conversationId ~= ""
					end

					if FFlagFriendsCallingDebugTraceLua then
						logFriendsCallingTelemetry(
							FriendsCallingTelemetrySurface.Toast,
							FriendsCallingTelemetryEvent.UserToastCallBack,
							FriendsCallingTelemetryEventType.UserAction,
							v2,
							{ hasConversation = hasConversation }
						)
					end

					if hasConversation or jsonDecode.inviterUserId ~= nil then
						local v4 = hasConversation and { conversationId = conversationId } or {
							participantIds = { jsonDecode.inviterUserId }
						}
						local success, result = pcall(function()
							friendsCallingService:StartCall(v4)
						end)

						if not success then
							if FFlagFriendsCallingDebugTraceLua then
								logFriendsCallingTelemetry(
									FriendsCallingTelemetrySurface.Toast,
									FriendsCallingTelemetryEvent.UserToastCallBackFailed,
									FriendsCallingTelemetryEventType.Error,
									v2,
									{ error = tostring(result) }
								)
							end

							Logger:warning("{} - Calling back {} failed: {}", script.Name, v2, (tostring(result)))
						end
					else
						if FFlagFriendsCallingDebugTraceLua then
							logFriendsCallingTelemetry(
								FriendsCallingTelemetrySurface.Toast,
								FriendsCallingTelemetryEvent.UserToastCallBackFailed,
								FriendsCallingTelemetryEventType.Error,
								v2,
								{ error = "no conversation or caller" }
							)
						end

						Logger:warning("{} - Cannot call back {}: no conversation or caller", script.Name, v2)
					end
				end
			end
		)
	end, { friendsCallingService })

	return nil
end

return VoiceCallReceivedEventReceiver
