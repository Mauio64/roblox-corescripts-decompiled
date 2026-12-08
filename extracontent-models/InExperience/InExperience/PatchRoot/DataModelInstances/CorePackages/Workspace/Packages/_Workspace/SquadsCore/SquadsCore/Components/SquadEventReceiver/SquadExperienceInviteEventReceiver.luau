local SquadsCore = script:FindFirstAncestor("SquadsCore")
local parent = SquadsCore.Parent

local AppStorageService = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local MessageBusService = game:GetService("MessageBusService")
local SquadLocationEnum = require(SquadsCore.Enums.SquadLocationEnum)
local SquadToastActionsAndStates = require(SquadsCore.Enums.SquadToastActionsAndStates)
local SquadToastType = require(SquadsCore.Enums.SquadToastType)
local Logger = require(SquadsCore.Logger)
local NetworkingSquads = require(SquadsCore.Http.NetworkingSquads)
local RoduxSquads = require(SquadsCore.RoduxSquads)
local serializeTable = require(SquadsCore.Utils.serializeTable)
local useCurrentSquadParentChannelId = require(SquadsCore.Hooks.useCurrentSquadParentChannelId)
local GetSquadExperienceInviteStore = require(SquadsCore.Stores.GetSquadExperienceInviteStore)

local Cryo = require(parent.Cryo)
local ExperienceService = require(parent.ExperienceService)
local LocalStorage = require(parent.LocalStorage)
local LocalStorageKey = LocalStorage.Enums.LocalStorageKey
local React = require(parent.React)
local RealtimeDelivery = require(parent.RealtimeDelivery)
local SharedFlags = require(parent.SharedFlags)
local SoundManager = require(parent.SoundManager)

local SocialExperiments = require(parent.SocialExperiments)
local SquadCoordinationExperienceJoinExperimentation = SocialExperiments.SquadCoordinationExperienceJoinExperimentation
local ToastNotification = require(parent.ToastNotification)
local ToastNotificationsProtocol = require(parent.ToastNotificationsProtocol)
local LuauPolyfill = require(parent.LuauPolyfill)
local RoactUtils = require(parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local RobloxAppHooks = require(parent.RobloxAppHooks)
local useLocalUserId = RobloxAppHooks.useLocalUserId
local RoactUtils2 = require(parent.RoactUtils)
local useSelector = RoactUtils2.Hooks.RoactRodux.useSelector
local SignalsReact = require(parent.SignalsReact)
local useSignalState = SignalsReact.useSignalState

local GameParams = ExperienceService.GameParams
local experienceService = ExperienceService.ExperienceService

local clearInterval = LuauPolyfill.clearInterval
local setInterval = LuauPolyfill.setInterval

local ExperienceInviteState = RoduxSquads.Enums.ExperienceInviteState
local ExperienceInviteVoteType = RoduxSquads.Enums.ExperienceInviteVoteType
local ExperienceInviteType = RoduxSquads.Enums.ExperienceInviteType

local Sounds = SoundManager.Sounds
local soundManager = SoundManager.SoundManager

local SquadExternalContractContext = require(SquadsCore.Components.SquadExternalContractProvider.SquadExternalContractContext)
local EventNames = require(SquadsCore.Analytics.EventNames)

local LifecycleEvents = ToastNotification.LifecycleEvents
local NotificationTypeEnum = ToastNotification.ToastNotificationTypeModule.NotificationTypeEnum

local defineFastInt = game:DefineFastInt("SquadExperienceInvitePollingIntervalSeconds", 4)
local defineFastInt2 = game:DefineFastInt("SquadExperienceInviteTimeoutSeconds", 30)

local FFlagDebugSquadLogsEnabled = SharedFlags.FFlagDebugSquadLogsEnabled
local FFlagSquadLaunchExperienceMobileFix = SharedFlags.FFlagSquadLaunchExperienceMobileFix
local FFlagEnablePrivatePartyAcceptInvite = SharedFlags.FFlagEnablePrivatePartyAcceptInvite
local FFlagUseSignalsForSquadExperienceInvite = SharedFlags.FFlagUseSignalsForSquadExperienceInvite

local defineFastFlag = game:DefineFastFlag("EnableSquadExperienceInviteNotificationFix", false)
local FFlagPioneerHideOtherGameInvites = SharedFlags.FFlagPioneerHideOtherGameInvites
local PioneerInviteFilter

if FFlagPioneerHideOtherGameInvites then
	PioneerInviteFilter = require(parent.PioneerInviteFilter)
else
	PioneerInviteFilter = nil
end

local messageId = MessageBusService:GetMessageId("ToastNotifications", "userActionOnToastNotification")

local function fn(p) -- 2 equivalent calls inferred from this helper
	if FFlagDebugSquadLogsEnabled then
		return HttpService:JSONEncode(p)
	end

	return if p.StatusCode then p.StatusCode else -1
end

return function(p): nil
	local v = useDispatch()
	local v2 = tonumber(useLocalUserId()) or 0
	local v3 = FFlagPioneerHideOtherGameInvites and PioneerInviteFilter.isActive()

	local v4 = React.useContext(SquadExternalContractContext)

	local state, setState = React.useState("")
	React.useEffect(function()
		local success, result = pcall(function()
			return AppStorageService:GetItem(LocalStorageKey.BrowserTrackerId)
		end)

		if success then
			setState(result)
		end

		local itemWasSetConnection = AppStorageService.ItemWasSet:Connect(function(p2, p3)
			if p2 == LocalStorageKey.BrowserTrackerId then
				setState(p3)
			end
		end)
		return function()
			itemWasSetConnection:Disconnect()
		end
	end, { setState })

	local default = ToastNotificationsProtocol.ToastNotificationProtocol.default
	local ref = React.useRef(false)
	local v5 = React.useCallback(function(p2)
		if p2.Squad and p2.Squad.Squad then
			return p2.Squad.Squad.currentExperienceInvite
		end

		return nil
	end, {})
	local v6

	if FFlagUseSignalsForSquadExperienceInvite then
		v6 = useSignalState(GetSquadExperienceInviteStore(false).getCurrentExperienceInvite)
	else
		v6 = useSelector(v5)
	end

	local parentChannelId = useCurrentSquadParentChannelId()

	local model = v6 and v6.model
	local experienceInviteId = model and model.experienceInviteId or ""

	local state2 = model and model.state or ""

	local gameInstanceId = model and model.experienceDetail.gameInstanceId or ""

	local placeId = model and model.experienceDetail.placeId or 0

	local inviterId = model and model.inviterId or 0

	local v7, v8 = React.useMemo(function()
		if v6 and v6.model then
			for _, vote in ipairs(v6.model.votes) do
				if vote.userId == v2 then
					local v7

					if vote.voteIdentifier and vote.voteIdentifier ~= "" then
						v7 = vote.voteIdentifier ~= state
					else
						v7 = false
					end

					return vote.voteType, v7
				end
			end

			return ExperienceInviteVoteType.NoVote, false
		elseif v6 and v6.notification.isInviter then
			return ExperienceInviteVoteType.Accept, false
		else
			return ExperienceInviteVoteType.Invalid, false
		end
	end, { v6, v2, state })

	local v9 = React.useCallback(function(p2: string, flag: boolean)
		if flag then
			default:dismissNotification(p2)
		end

		if FFlagUseSignalsForSquadExperienceInvite then
			GetSquadExperienceInviteStore(false).currentExperienceInviteDismissed(p2)
		else
			v(RoduxSquads.Actions.CurrentExperienceInviteDismissed(p2))
		end

		ref.current = false
	end, { v })

	local v10 = React.useCallback(function(experienceInviteId2, membershipEntityId)
		return v(NetworkingSquads.GetExperienceInvite.API({
			experienceInviteId = experienceInviteId2,
			membershipEntityId = membershipEntityId
		})):catch(function(p2)
			Logger:warning(
				"Error getting experience invite. Error: {}, ExperienceInviteId: {}, MembershipEntityId: {}",
				fn(p2), -- inferred equivalent call
				experienceInviteId2,
				membershipEntityId
			)
		end)
	end, { v })
	local v11 = React.useCallback(function(experienceInviteId2, voteType, membershipEntityId)
		local v11 = {
			parentChannelId = parentChannelId,
			experienceInviteId = experienceInviteId2,
			voteType = voteType
		}

		return v(NetworkingSquads.VoteForExperienceInvite.API({
			experienceInviteId = experienceInviteId2,
			membershipEntityId = membershipEntityId,
			voteIdentifier = state,
			voteType = voteType
		})):andThen(function()
			v4.fireSquadAnalytics(EventNames.SquadVoteApiCall, Cryo.Dictionary.union(v11, {
				isSuccess = true
			}))
		end):catch(function(p2)
			local body = p2.Body
			local success, result = pcall(function()
				return HttpService:JSONDecode(body)
			end)
			local errorType

			if success then
				errorType = result.errorType
			end

			local fireSquadAnalytics = v4.fireSquadAnalytics
			local squadVoteApiCall = EventNames.SquadVoteApiCall
			local union = Cryo.Dictionary.union
			local errorType2

			if p2.StatusCode then
				errorType2 = tostring(p2.StatusCode)
			end

			fireSquadAnalytics(
				squadVoteApiCall,
				union(v11, { isSuccess = false, errorMessage = errorType, errorType = errorType2 })
			)

			Logger:warning(
				"Error voting for experience invite. Error: {}, ExperienceInviteId: {}, MembershipEntityId: {}, VoteType: {}",
				fn(p2), -- inferred equivalent call
				experienceInviteId2,
				membershipEntityId,
				voteType
			)
		end)
	end, { v, state })

	local useCallback = React.useCallback
	local function fn2(joinAttemptId)
		v4.fireSquadAnalytics(EventNames.SquadExperienceInviteStateChange, {
			experienceInviteId = experienceInviteId,
			invitationGameInstanceId = gameInstanceId,
			invitationPlaceId = placeId,
			inviterId = inviterId,
			inviteState = state2,
			parentChannelId = parentChannelId,
			joinAttemptId = joinAttemptId
		})
	end

	local v12

	if SquadCoordinationExperienceJoinExperimentation.getIsSquadLobbySessionEnabled() then
		v12 = v4.fireSquadAnalytics
	end

	local v13 = useCallback(fn2, {
		gameInstanceId,
		experienceInviteId,
		inviterId,
		placeId,
		state2,
		parentChannelId,
		v12
	})

	React.useEffect(function()
		local thread

		if v6 then
			thread = task.delay(defineFastInt2, function()
				v9(v6.notification.notificationId, true)
			end)
		else
			thread = nil
		end

		return function()
			if thread then
				task.cancel(thread)
			end
		end
	end, { v9, v6 })

	local useEffect = React.useEffect
	local function fn3()
		if not v6 or v7 ~= ExperienceInviteVoteType.Accept or ref.current then
			return
		end

		local model2 = v6.model
		local notification = v6.notification

		if not model2 or model2.state ~= ExperienceInviteState.ReservationSuccessful then
			return
		end

		if
			v3
			and model2.inviterId ~= v2
			and not PioneerInviteFilter.isForCurrentGame({
				placeId = model2.experienceDetail.placeId
			})
		then
			v9(notification.notificationId, true)
			return
		end

		local gameInstanceId2 = model2.experienceDetail.gameInstanceId
		local placeId2 = model2.experienceDetail.placeId

		if
			not FFlagEnablePrivatePartyAcceptInvite
			or v6.model.inviteType ~= ExperienceInviteType.PlayWithPartyInPrivatePartyServer
		then
			assert(gameInstanceId2, "Game instance id should exist.")
		end

		ref.current = true
		Logger:debug("Launching experience. GameInstanceId: {}, PlaceId: {}", gameInstanceId2, placeId2)

		local thread = task.delay(1, function()
			v9(notification.notificationId, true)

			if v4.squadLocation == SquadLocationEnum.InExperience and FFlagSquadLaunchExperienceMobileFix then
				game:Shutdown()
			end

			local v14 = v4.squadLocation == SquadLocationEnum.UniversalApp and "SquadExperienceInviteFromUA"
				or v4.squadLocation == SquadLocationEnum.InExperience and "SquadExperienceInviteFromInExp"
				or "SquadExperienceInvite"
			local joinAttemptId

			if SquadCoordinationExperienceJoinExperimentation.getIsSquadLobbySessionEnabled() then
				joinAttemptId = HttpService:GenerateGUID(false)
				v13(joinAttemptId)
			end

			local v15 = GameParams.fromPlaceInstance(placeId2, gameInstanceId2)

			if SquadCoordinationExperienceJoinExperimentation.getIsSquadLobbySessionEnabled() then
				v15.joinAttemptId = joinAttemptId
			end

			if
				FFlagEnablePrivatePartyAcceptInvite
				and v6.model.inviteType == ExperienceInviteType.PlayWithPartyInPrivatePartyServer
			then
				v15.isPrivateParty = true
			end

			experienceService:LaunchExperience(v15, v14, nil)
		end)
		return function()
			task.cancel(thread)
		end
	end
	local squadLocation = v4.squadLocation
	local v14

	if FFlagPioneerHideOtherGameInvites then
		v14 = v2
	end

	local v15

	if SquadCoordinationExperienceJoinExperimentation.getIsSquadLobbySessionEnabled() then
		v15 = v13
	end

	useEffect(fn3, { squadLocation, v6, v9, v7, v14, v15 })

	React.useEffect(function()
		local v16

		if
			v6
			and (not v6.model or v6.model.state == ExperienceInviteState.Active or v6.model.state == ExperienceInviteState.Reserving)
		then
			v16 = setInterval(function()
				v10(v6.notification.experienceInviteId, v6.notification.membershipEntityId)
			end, defineFastInt * 1000)
		else
			v16 = nil
		end

		return function()
			if v16 then
				clearInterval(v16)
			end
		end
	end, { v6, v10 })

	React.useEffect(function()
		if v6 and (p.currentSquadId ~= v6.notification.membershipEntityId or v8) then
			v9(v6.notification.notificationId, true)
		end
	end, { v6, v9, p.currentSquadId, v8 })

	React.useEffect(function()
		if ExperienceInviteState[state2] then
			if SquadCoordinationExperienceJoinExperimentation.getIsSquadLobbySessionEnabled() then
				if ExperienceInviteState[state2] ~= ExperienceInviteState.ReservationSuccessful then
					v13()
				end
			else
				v13()
			end
		end
	end, { state2, v13 })

	local useEffect2 = React.useEffect
	local function fn4()
		if not (v6 and v6.model) then
			return
		end

		Logger:debug("Current experience invite updated: {}", serializeTable(v6.model))

		local notificationId = v6.notification.notificationId
		local state3 = v6.model.state

		if v6.model.inviterId == v2 then
			if state3 == ExperienceInviteState.Active then
				if v6.model.spotsTaken > 1 then
					default:updateNotification(notificationId, v6.model.spotsTaken .. "SpotsFilled")
				end
			else
				if
					state3 == ExperienceInviteState.Reserving
					or state3 == ExperienceInviteState.ReservationSuccessful
				then
					default:updateNotification(notificationId, "launching")
					return
				end

				v9(notificationId, true)

				if state3 ~= ExperienceInviteState.Cancelled and state3 ~= ExperienceInviteState.ReservationFailed then
					Logger:warning("Invitee unexpected squad experience invite state: {}", state3)
				end
			end
		elseif
			FFlagPioneerHideOtherGameInvites
			and v3
			and v7 ~= ExperienceInviteVoteType.Accept
			and not PioneerInviteFilter.isForCurrentGame({
				placeId = v6.model.experienceDetail.placeId
			})
		then
			v9(notificationId, true)
		elseif state3 == ExperienceInviteState.Active then
			if v7 == ExperienceInviteVoteType.Invalid or v7 == ExperienceInviteVoteType.NoVote then
				if v6.model.spotsTaken >= v6.model.totalSpots then
					v4.fireSquadAnalytics(EventNames.SquadToastActions, {
						parentChannelId = parentChannelId,
						experienceInviteId = v6.model.experienceInviteId,
						toastAction = SquadToastActionsAndStates.ExpInvSlotsFull,
						toastType = SquadToastType.ExperienceInvite
					})

					default:updateNotification(notificationId, "slotsFull")
				end
			elseif v7 == ExperienceInviteVoteType.Accept then
				default:updateNotification(notificationId, "waiting")
			elseif v7 == ExperienceInviteVoteType.Decline or v7 == ExperienceInviteVoteType.Dismiss then
				v9(notificationId, true)
			end
		elseif state3 == ExperienceInviteState.Reserving or state3 == ExperienceInviteState.ReservationSuccessful then
			if v7 == ExperienceInviteVoteType.Invalid or v7 == ExperienceInviteVoteType.NoVote then
				v4.fireSquadAnalytics(EventNames.SquadToastActions, {
					parentChannelId = parentChannelId,
					experienceInviteId = v6.model.experienceInviteId,
					toastAction = SquadToastActionsAndStates.ExpInvExpired,
					toastType = SquadToastType.ExperienceInvite
				})

				default:updateNotification(notificationId, "expired")
			elseif v7 == ExperienceInviteVoteType.Accept then
				default:updateNotification(notificationId, "waiting")
			elseif v7 == ExperienceInviteVoteType.Decline or v7 == ExperienceInviteVoteType.Dismiss then
				v9(notificationId, true)
			end
		else
			if state3 == ExperienceInviteState.Cancelled then
				default:updateNotification(notificationId, "cancelled")
				return
			end

			v9(notificationId, true)

			if state3 ~= ExperienceInviteState.ReservationFailed then
				Logger:warning("Inviter unexpected squad experience invite state: {}", state3)
			end
		end
	end

	local fireSquadAnalytics = v4.fireSquadAnalytics
	local v16

	if FFlagPioneerHideOtherGameInvites then
		v16 = v3
	end

	useEffect2(fn4, { v6, parentChannelId, v9, v2, fireSquadAnalytics, v7, v16 })

	RealtimeDelivery.useRealtimeNamespace("ExperienceInviteUpdate", function(p2)
		Logger:debug("Experience invite RTN received. Detail: {}", serializeTable(p2))

		if FFlagUseSignalsForSquadExperienceInvite then
			GetSquadExperienceInviteStore(false).currentExperienceInviteUpdated(p2)
		else
			v(RoduxSquads.Actions.CurrentExperienceInviteUpdated(p2))
		end
	end, { v })

	React.useEffect(function()
		local connection = default:listenToDismissNotification(function(p2)
			if v6 and v6.notification.notificationId == p2.notificationId then
				if v7 ~= ExperienceInviteVoteType.Accept then
					v9(p2.notificationId, false)
				end

				if
					(not v6.model or v6.model.state == ExperienceInviteState.Active)
					and (v7 == ExperienceInviteVoteType.Invalid or v7 == ExperienceInviteVoteType.NoVote)
				then
					v4.fireSquadAnalytics(EventNames.SquadToastActions, {
						parentChannelId = parentChannelId,
						experienceInviteId = v6.notification.experienceInviteId,
						toastAction = SquadToastActionsAndStates.ExpInvDismiss,
						toastType = SquadToastType.ExperienceInvite
					})

					v11(
						v6.notification.experienceInviteId,
						ExperienceInviteVoteType.Dismiss,
						v6.notification.membershipEntityId
					)
				end
			end
		end)

		return function()
			if connection then
				connection:Disconnect()
			end
		end
	end, { v6, parentChannelId, v9, v, v4.fireSquadAnalytics, v7, v11 })

	local useEffect3 = React.useEffect
	local function fn5()
		local connection = default:listenToDisplayNotification(function(data)
			if not data or v2 <= 0 then
				return
			end

			if data.notificationType == NotificationTypeEnum.SquadExperienceInvitation then
				local jsonDecode = HttpService:JSONDecode(data.lifecycleData)

				if FFlagUseSignalsForSquadExperienceInvite then
					GetSquadExperienceInviteStore(false).currentExperienceInviteReceived(
						jsonDecode.experienceInviteId,
						jsonDecode.membershipEntityId,
						data.notificationId,
						jsonDecode.isInviter
					)
				else
					v(RoduxSquads.Actions.CurrentExperienceInviteReceived(
						jsonDecode.experienceInviteId,
						jsonDecode.membershipEntityId,
						data.notificationId,
						jsonDecode.isInviter
					))
				end

				if defineFastFlag or FFlagPioneerHideOtherGameInvites then
					v10(jsonDecode.experienceInviteId, jsonDecode.membershipEntityId)
				end
			end
		end)

		return function()
			if connection then
				connection:Disconnect()
			end
		end
	end

	local v17

	if defineFastFlag or FFlagPioneerHideOtherGameInvites then
		v17 = v10
	end

	useEffect3(fn5, { v2, v17 })

	React.useEffect(function()
		local connection = MessageBusService:Subscribe(messageId, function(data)
			if
				data.notificationType == NotificationTypeEnum.SquadExperienceInvitation
				and data.userActionType == "timerElapsed"
			then
				if v6 then
					assert(v6, "Experience invite must exist to perform actions.")

					if
						(not v6.model or v6.model.state == ExperienceInviteState.Active)
						and (v7 == ExperienceInviteVoteType.Invalid or v7 == ExperienceInviteVoteType.NoVote)
					then
						default:updateNotification(data.notificationId, "expired")
					end
				else
					local jsonDecode = HttpService:JSONDecode(data.parameters)

					if FFlagUseSignalsForSquadExperienceInvite then
						GetSquadExperienceInviteStore(false).currentExperienceInviteReceived(
							jsonDecode.experienceInviteId,
							jsonDecode.membershipEntityId,
							data.notificationId,
							jsonDecode.isInviter
						)
					else
						v(RoduxSquads.Actions.CurrentExperienceInviteReceived(
							jsonDecode.experienceInviteId,
							jsonDecode.membershipEntityId,
							data.notificationId,
							jsonDecode.isInviter
						))
					end

					v(function()
						default:updateNotification(data.notificationId, "expired")
					end)
				end
			end
		end, false, true)

		return function()
			if connection then
				connection:Disconnect()
			end
		end
	end, { v6, v7, v11 })

	React.useEffect(function()
		local callback = LifecycleEvents:RegisterCallback(
			LifecycleEvents.ToastEvents.UserAction,
			NotificationTypeEnum.SquadExperienceInvitation,
			function(data)
				if
					data
					and data.userActionType == "click"
					and data.visualItem
					and data.visualItem.actionEventParams
				then
					local jsonDecode = HttpService:JSONDecode(data.visualItem.actionEventParams)
					local v18 = {
						parentChannelId = parentChannelId,
						experienceInviteId = jsonDecode.experienceInviteId,
						toastType = SquadToastType.ExperienceInvite
					}

					if not v6 then
						if FFlagUseSignalsForSquadExperienceInvite then
							GetSquadExperienceInviteStore(false).currentExperienceInviteReceived(
								jsonDecode.experienceInviteId,
								jsonDecode.membershipEntityId,
								data.notificationData.id,
								jsonDecode.isInviter
							)
						else
							v(RoduxSquads.Actions.CurrentExperienceInviteReceived(
								jsonDecode.experienceInviteId,
								jsonDecode.membershipEntityId,
								data.notificationData.id,
								jsonDecode.isInviter
							))
						end
					end

					if data.visualItem.eventName == "GroupUpSquadExperience" then
						v4.fireSquadAnalytics(
							EventNames.SquadToastActions,
							Cryo.Dictionary.union(v18, {
								toastAction = SquadToastActionsAndStates.ExpInvAccept
							})
						)

						v11(
							jsonDecode.experienceInviteId,
							ExperienceInviteVoteType.Accept,
							jsonDecode.membershipEntityId
						)
					elseif data.visualItem.eventName == "DismissSquadExperienceInvited" then
						v4.fireSquadAnalytics(
							EventNames.SquadToastActions,
							Cryo.Dictionary.union(v18, {
								toastAction = SquadToastActionsAndStates.ExpInvDecline
							})
						)

						v11(
							jsonDecode.experienceInviteId,
							ExperienceInviteVoteType.Decline,
							jsonDecode.membershipEntityId
						)
					elseif data.visualItem.eventName == "CancelSquadExperienceSpotsFilled" then
						v4.fireSquadAnalytics(
							EventNames.SquadToastActions,
							Cryo.Dictionary.union(v18, {
								toastAction = SquadToastActionsAndStates.ExpInvCancel
							})
						)

						v11(
							jsonDecode.experienceInviteId,
							ExperienceInviteVoteType.Cancel,
							jsonDecode.membershipEntityId
						)
					end
				end
			end
		)

		return function()
			callback()
		end
	end, { v6, parentChannelId, v, v4.fireSquadAnalytics, v11 })

	React.useEffect(function()
		local callback = LifecycleEvents:RegisterCallback(
			LifecycleEvents.ToastEvents.Display,
			NotificationTypeEnum.SquadExperienceInvitation,
			function(p2)
				local actionEventParams = p2
					and p2.state
					and p2.state.visualItems
					and p2.state.visualItems.button
					and p2.state.visualItems.button[1]
					and p2.state.visualItems.button[1].actionEventParams

				if actionEventParams then
					local experienceInviteId2 = HttpService:JSONDecode(actionEventParams).experienceInviteId

					v4.fireSquadAnalytics(EventNames.SquadExperienceInviteImpression, {
						experienceInviteId = experienceInviteId2,
						notificationId = p2.id,
						clientTimestamp = os.time()
					})
				end
			end
		)

		return function()
			callback()
		end
	end, { v4.fireSquadAnalytics })

	React.useEffect(function()
		local function fn6(p2)
			if p2.currentState == "invited" then
				soundManager:PlaySound(Sounds.PartyToast.Name)
			end
		end

		local callback = LifecycleEvents:RegisterCallback(
			LifecycleEvents.ToastEvents.Display,
			NotificationTypeEnum.SquadExperienceInvitation,
			fn6
		)

		local callback2 = LifecycleEvents:RegisterCallback(
			LifecycleEvents.ToastEvents.Update,
			NotificationTypeEnum.SquadExperienceInvitation,
			fn6
		)

		return function()
			callback()
			callback2()
		end
	end, {})

	return nil
end
