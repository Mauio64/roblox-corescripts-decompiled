local AppStorageService = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local MessageBusService = game:GetService("MessageBusService")
local SquadLocationEnum = require("@game/CorePackages/Workspace/Packages/_Workspace/SquadsCore/SquadsCore/Enums/SquadLocationEnum")
local SquadToastActionsAndStates = require("@game/CorePackages/Workspace/Packages/_Workspace/SquadsCore/SquadsCore/Enums/SquadToastActionsAndStates")
local SquadToastType = require("@game/CorePackages/Workspace/Packages/_Workspace/SquadsCore/SquadsCore/Enums/SquadToastType")
local Logger = require("@game/CorePackages/Workspace/Packages/_Workspace/SquadsCore/SquadsCore/Logger")
local NetworkingSquads = require("@game/CorePackages/Workspace/Packages/_Workspace/SquadsCore/SquadsCore/Http/NetworkingSquads")
local RoduxSquads = require("@game/CorePackages/Workspace/Packages/_Workspace/SquadsCore/SquadsCore/RoduxSquads")
local serializeTable = require("@game/CorePackages/Workspace/Packages/_Workspace/SquadsCore/SquadsCore/Utils/serializeTable")
local useCurrentSquadParentChannelId = require("@game/CorePackages/Workspace/Packages/_Workspace/SquadsCore/SquadsCore/Hooks/useCurrentSquadParentChannelId")
local GetSquadExperienceInviteStore = require("@game/CorePackages/Workspace/Packages/_Workspace/SquadsCore/SquadsCore/Stores/GetSquadExperienceInviteStore")

local Cryo = require("@game/CorePackages/Workspace/Packages/_Workspace/SquadsCore/Cryo")
local ExperienceService = require("@game/CorePackages/Workspace/Packages/_Workspace/SquadsCore/ExperienceService")
local localStorageKey = require("@game/CorePackages/Workspace/Packages/_Workspace/SquadsCore/LocalStorage").Enums.LocalStorageKey
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SquadsCore/React")
local RealtimeDelivery = require("@game/CorePackages/Workspace/Packages/_Workspace/SquadsCore/RealtimeDelivery")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/SquadsCore/SharedFlags")
local SoundManager = require("@game/CorePackages/Workspace/Packages/_Workspace/SquadsCore/SoundManager")

local squadCoordinationExperienceJoinExperimentation = require("@game/CorePackages/Workspace/Packages/_Workspace/SquadsCore/SocialExperiments").SquadCoordinationExperienceJoinExperimentation
local ToastNotification = require("@game/CorePackages/Workspace/Packages/_Workspace/SquadsCore/ToastNotification")
local ToastNotificationsProtocol = require("@game/CorePackages/Workspace/Packages/_Workspace/SquadsCore/ToastNotificationsProtocol")
local LuauPolyfill = require("@game/CorePackages/Workspace/Packages/_Workspace/SquadsCore/LuauPolyfill")
local useDispatch = require("@game/CorePackages/Workspace/Packages/_Workspace/SquadsCore/RoactUtils").Hooks.RoactRodux.useDispatch
local useLocalUserId = require("@game/CorePackages/Workspace/Packages/_Workspace/SquadsCore/RobloxAppHooks").useLocalUserId
local useSelector = require("@game/CorePackages/Workspace/Packages/_Workspace/SquadsCore/RoactUtils").Hooks.RoactRodux.useSelector
local useSignalState = require("@game/CorePackages/Workspace/Packages/_Workspace/SquadsCore/SignalsReact").useSignalState

local gameParams = ExperienceService.GameParams
local experienceService = ExperienceService.ExperienceService

local clearInterval = LuauPolyfill.clearInterval
local setInterval = LuauPolyfill.setInterval

local experienceInviteState = RoduxSquads.Enums.ExperienceInviteState
local experienceInviteVoteType = RoduxSquads.Enums.ExperienceInviteVoteType
local experienceInviteType = RoduxSquads.Enums.ExperienceInviteType

local sounds = SoundManager.Sounds
local soundManager = SoundManager.SoundManager

local SquadExternalContractContext = require("@game/CorePackages/Workspace/Packages/_Workspace/SquadsCore/SquadsCore/Components/SquadExternalContractProvider/SquadExternalContractContext")
local EventNames = require("@game/CorePackages/Workspace/Packages/_Workspace/SquadsCore/SquadsCore/Analytics/EventNames")

local lifecycleEvents = ToastNotification.LifecycleEvents
local notificationTypeEnum = ToastNotification.ToastNotificationTypeModule.NotificationTypeEnum

local defineFastInt = game:DefineFastInt("SquadExperienceInvitePollingIntervalSeconds", 4)
local defineFastInt2 = game:DefineFastInt("SquadExperienceInviteTimeoutSeconds", 30)

local fFlagDebugSquadLogsEnabled = SharedFlags.FFlagDebugSquadLogsEnabled
local fFlagSquadLaunchExperienceMobileFix = SharedFlags.FFlagSquadLaunchExperienceMobileFix
local fFlagEnablePrivatePartyAcceptInvite = SharedFlags.FFlagEnablePrivatePartyAcceptInvite
local fFlagUseSignalsForSquadExperienceInvite = SharedFlags.FFlagUseSignalsForSquadExperienceInvite

local defineFastFlag = game:DefineFastFlag("EnableSquadExperienceInviteNotificationFix", false)
local fFlagPioneerHideOtherGameInvites = SharedFlags.FFlagPioneerHideOtherGameInvites

local v5 = if fFlagPioneerHideOtherGameInvites then require("@game/CorePackages/Workspace/Packages/_Workspace/SquadsCore/PioneerInviteFilter") else nil

local messageId = MessageBusService:GetMessageId("ToastNotifications", "userActionOnToastNotification")

return function(p2): nil
	local v6 = useDispatch()
	local v7 = tonumber(useLocalUserId()) or 0
	local v8 = fFlagPioneerHideOtherGameInvites and v5.isActive()

	local v9 = React.useContext(SquadExternalContractContext)

	local state, setState = React.useState("")
	React.useEffect(function()
		local success, result = pcall(function()
			return AppStorageService:GetItem(localStorageKey.BrowserTrackerId)
		end)

		if success then
			setState(result)
		end

		local itemWasSetConnection = AppStorageService.ItemWasSet:Connect(function(p3, p4)
			if p3 == localStorageKey.BrowserTrackerId then
				setState(p4)
			end
		end)
		return function()
			itemWasSetConnection:Disconnect()
		end
	end, { setState })

	local default = ToastNotificationsProtocol.ToastNotificationProtocol.default
	local ref = React.useRef(false)
	local v10 = React.useCallback(function(p3)
		if p3.Squad and p3.Squad.Squad then
			return p3.Squad.Squad.currentExperienceInvite
		end

		return nil
	end, {})
	local v11

	if fFlagUseSignalsForSquadExperienceInvite then
		v11 = useSignalState(GetSquadExperienceInviteStore(false).getCurrentExperienceInvite)
	else
		v11 = useSelector(v10)
	end

	local v12 = useCurrentSquadParentChannelId()

	local model = v11 and v11.model
	local experienceInviteId = model and model.experienceInviteId or ""

	local state2 = model and model.state or ""

	local gameInstanceId = model and model.experienceDetail.gameInstanceId or ""

	local placeId = model and model.experienceDetail.placeId or 0

	local inviterId = model and model.inviterId or 0

	local v13, v14 = React.useMemo(function()
		if v11 and v11.model then
			for i, vote in ipairs(v11.model.votes) do
				if vote.userId == v7 then
					local v15 = if vote.voteIdentifier and vote.voteIdentifier ~= "" then vote.voteIdentifier ~= state else false

					return vote.voteType, v15
				end
			end

			return experienceInviteVoteType.NoVote, false
		elseif v11 and v11.notification.isInviter then
			return experienceInviteVoteType.Accept, false
		else
			return experienceInviteVoteType.Invalid, false
		end
	end, { v11, v7, state })

	local v15 = React.useCallback(function(p3, p4)
		if p4 then
			default:dismissNotification(p3)
		end

		if fFlagUseSignalsForSquadExperienceInvite then
			GetSquadExperienceInviteStore(false).currentExperienceInviteDismissed(p3)
		else
			v6(RoduxSquads.Actions.CurrentExperienceInviteDismissed(p3))
		end

		ref.current = false
	end, { v6 })

	local v16 = React.useCallback(function(p3, p4)
		return v6(NetworkingSquads.GetExperienceInvite.API({
			experienceInviteId = p3,
			membershipEntityId = p4
		})):catch(function(p5)
			local v19 = if fFlagDebugSquadLogsEnabled then HttpService:JSONEncode(p5) else not p5.StatusCode and -1 or p5.StatusCode

			Logger:warning(
				"Error getting experience invite. Error: {}, ExperienceInviteId: {}, MembershipEntityId: {}",
				v19,
				p3,
				p4
			)
		end)
	end, { v6 })
	local v17 = React.useCallback(function(p3, p4, p5)
		local v18 = { parentChannelId = v12, experienceInviteId = p3, voteType = p4 }

		return v6(NetworkingSquads.VoteForExperienceInvite.API({
			experienceInviteId = p3,
			membershipEntityId = p5,
			voteIdentifier = state,
			voteType = p4
		})):andThen(function()
			v9.fireSquadAnalytics(
				EventNames.SquadVoteApiCall,
				Cryo.Dictionary.union(v18, { isSuccess = true })
			)
		end):catch(function(p6)
			local body = p6.Body
			local success, result = pcall(function()
				return HttpService:JSONDecode(body)
			end)

			local errorType = if success then result.errorType else nil

			local fireSquadAnalytics = v9.fireSquadAnalytics
			local squadVoteApiCall = EventNames.SquadVoteApiCall
			local union = Cryo.Dictionary.union

			local v21 = if p6.StatusCode then tostring(p6.StatusCode) else nil
			fireSquadAnalytics(
				squadVoteApiCall,
				union(v18, {
					isSuccess = false,
					errorMessage = errorType,
					errorType = v21
				})
			)
			local v24 = if fFlagDebugSquadLogsEnabled then HttpService:JSONEncode(p6) else not p6.StatusCode and -1 or p6.StatusCode

			Logger:warning(
				"Error voting for experience invite. Error: {}, ExperienceInviteId: {}, MembershipEntityId: {}, VoteType: {}",
				v24,
				p3,
				p5,
				p4
			)
		end)
	end, { v6, state })

	local useCallback = React.useCallback
	local function fn(p3)
		v9.fireSquadAnalytics(EventNames.SquadExperienceInviteStateChange, {
			experienceInviteId = experienceInviteId,
			invitationGameInstanceId = gameInstanceId,
			invitationPlaceId = placeId,
			inviterId = inviterId,
			inviteState = state2,
			parentChannelId = v12,
			joinAttemptId = p3
		})
	end

	local v19 = if squadCoordinationExperienceJoinExperimentation.getIsSquadLobbySessionEnabled() then v9.fireSquadAnalytics else nil
	local v20 = useCallback(fn, {
		gameInstanceId,
		experienceInviteId,
		inviterId,
		placeId,
		state2,
		v12,
		v19
	})

	React.useEffect(function()
		local thread

		if v11 then
			thread = task.delay(defineFastInt2, function()
				v15(v11.notification.notificationId, true)
			end)
		else
			thread = nil
		end

		return function()
			if thread then
				task.cancel(thread)
			end
		end
	end, { v15, v11 })

	local useEffect = React.useEffect
	local function fn2()
		if not v11 or v13 ~= experienceInviteVoteType.Accept or ref.current then
			return
		end

		local model2 = v11.model
		local notification = v11.notification

		if not model2 or model2.state ~= experienceInviteState.ReservationSuccessful then
			return
		end

		if
			v8
			and model2.inviterId ~= v7
			and not v5.isForCurrentGame({ placeId = model2.experienceDetail.placeId })
		then
			v15(notification.notificationId, true)
			return
		end

		local gameInstanceId2 = model2.experienceDetail.gameInstanceId
		local placeId2 = model2.experienceDetail.placeId

		if
			not fFlagEnablePrivatePartyAcceptInvite
			or v11.model.inviteType ~= experienceInviteType.PlayWithPartyInPrivatePartyServer
		then
			assert(gameInstanceId2, "Game instance id should exist.")
		end

		ref.current = true
		Logger:debug("Launching experience. GameInstanceId: {}, PlaceId: {}", gameInstanceId2, placeId2)

		local thread = task.delay(1, function()
			v15(notification.notificationId, true)

			if v9.squadLocation == SquadLocationEnum.InExperience and fFlagSquadLaunchExperienceMobileFix then
				game:Shutdown()
			end

			local v21 = v9.squadLocation == SquadLocationEnum.UniversalApp and "SquadExperienceInviteFromUA"
				or v9.squadLocation == SquadLocationEnum.InExperience and "SquadExperienceInviteFromInExp"
				or "SquadExperienceInvite"
			local v22

			if squadCoordinationExperienceJoinExperimentation.getIsSquadLobbySessionEnabled() then
				v22 = HttpService:GenerateGUID(false)
				v20(v22)
			end

			local v23 = gameParams.fromPlaceInstance(placeId2, gameInstanceId2)

			if squadCoordinationExperienceJoinExperimentation.getIsSquadLobbySessionEnabled() then
				v23.joinAttemptId = v22
			end

			if
				fFlagEnablePrivatePartyAcceptInvite
				and v11.model.inviteType == experienceInviteType.PlayWithPartyInPrivatePartyServer
			then
				v23.isPrivateParty = true
			end

			experienceService:LaunchExperience(v23, v21, nil)
		end)
		return function()
			task.cancel(thread)
		end
	end
	local squadLocation = v9.squadLocation
	local v22 = if fFlagPioneerHideOtherGameInvites then v7 else nil
	local v23 = if squadCoordinationExperienceJoinExperimentation.getIsSquadLobbySessionEnabled() then v20 else nil
	useEffect(fn2, { squadLocation, v11, v15, v13, v22, v23 })

	React.useEffect(function()
		local v24 = defineFastInt
		local v25

		if
			v11
			and (not v11.model or v11.model.state == experienceInviteState.Active or v11.model.state == experienceInviteState.Reserving)
		then
			v25 = setInterval(function()
				v16(v11.notification.experienceInviteId, v11.notification.membershipEntityId)
			end, v24 * 1000)
		else
			v25 = nil
		end

		return function()
			if v25 then
				clearInterval(v25)
			end
		end
	end, { v11, v16 })

	React.useEffect(function()
		if v11 and (p2.currentSquadId ~= v11.notification.membershipEntityId or v14) then
			v15(v11.notification.notificationId, true)
		end
	end, { v11, v15, p2.currentSquadId, v14 })

	React.useEffect(function()
		if experienceInviteState[state2] then
			if squadCoordinationExperienceJoinExperimentation.getIsSquadLobbySessionEnabled() then
				if experienceInviteState[state2] ~= experienceInviteState.ReservationSuccessful then
					v20()
				end
			else
				v20()
			end
		end
	end, { state2, v20 })

	local function fn3()
		if not (v11 and v11.model) then
			return
		end

		Logger:debug("Current experience invite updated: {}", serializeTable(v11.model))

		local notificationId = v11.notification.notificationId
		local state3 = v11.model.state

		if v11.model.inviterId == v7 then
			if state3 == experienceInviteState.Active then
				if v11.model.spotsTaken > 1 then
					default:updateNotification(notificationId, v11.model.spotsTaken .. "SpotsFilled")
				end
			else
				if
					state3 == experienceInviteState.Reserving
					or state3 == experienceInviteState.ReservationSuccessful
				then
					default:updateNotification(notificationId, "launching")
					return
				end

				v15(notificationId, true)

				if
					state3 ~= experienceInviteState.Cancelled
					and state3 ~= experienceInviteState.ReservationFailed
				then
					Logger:warning("Invitee unexpected squad experience invite state: {}", state3)
				end
			end
		elseif
			fFlagPioneerHideOtherGameInvites
			and v8
			and v13 ~= experienceInviteVoteType.Accept
			and not v5.isForCurrentGame({ placeId = v11.model.experienceDetail.placeId })
		then
			v15(notificationId, true)
		elseif state3 == experienceInviteState.Active then
			if v13 == experienceInviteVoteType.Invalid or v13 == experienceInviteVoteType.NoVote then
				if v11.model.spotsTaken >= v11.model.totalSpots then
					v9.fireSquadAnalytics(EventNames.SquadToastActions, {
						parentChannelId = v12,
						experienceInviteId = v11.model.experienceInviteId,
						toastAction = SquadToastActionsAndStates.ExpInvSlotsFull,
						toastType = SquadToastType.ExperienceInvite
					})

					default:updateNotification(notificationId, "slotsFull")
				end
			elseif v13 == experienceInviteVoteType.Accept then
				default:updateNotification(notificationId, "waiting")
			elseif v13 == experienceInviteVoteType.Decline or v13 == experienceInviteVoteType.Dismiss then
				v15(notificationId, true)
			end
		elseif
			state3 == experienceInviteState.Reserving
			or state3 == experienceInviteState.ReservationSuccessful
		then
			if v13 == experienceInviteVoteType.Invalid or v13 == experienceInviteVoteType.NoVote then
				v9.fireSquadAnalytics(EventNames.SquadToastActions, {
					parentChannelId = v12,
					experienceInviteId = v11.model.experienceInviteId,
					toastAction = SquadToastActionsAndStates.ExpInvExpired,
					toastType = SquadToastType.ExperienceInvite
				})

				default:updateNotification(notificationId, "expired")
			elseif v13 == experienceInviteVoteType.Accept then
				default:updateNotification(notificationId, "waiting")
			elseif v13 == experienceInviteVoteType.Decline or v13 == experienceInviteVoteType.Dismiss then
				v15(notificationId, true)
			end
		else
			if state3 == experienceInviteState.Cancelled then
				default:updateNotification(notificationId, "cancelled")
				return
			end

			v15(notificationId, true)

			if state3 ~= experienceInviteState.ReservationFailed then
				Logger:warning("Inviter unexpected squad experience invite state: {}", state3)
			end
		end
	end

	React.useEffect(fn3, {
		v11,
		v12,
		v15,
		v7,
		v9.fireSquadAnalytics,
		v13,
		if fFlagPioneerHideOtherGameInvites then v8 else nil
	})

	RealtimeDelivery.useRealtimeNamespace("ExperienceInviteUpdate", function(p3)
		Logger:debug("Experience invite RTN received. Detail: {}", serializeTable(p3))

		if fFlagUseSignalsForSquadExperienceInvite then
			GetSquadExperienceInviteStore(false).currentExperienceInviteUpdated(p3)
		else
			v6(RoduxSquads.Actions.CurrentExperienceInviteUpdated(p3))
		end
	end, { v6 })

	React.useEffect(function()
		local connection = default:listenToDismissNotification(function(p3)
			if v11 and v11.notification.notificationId == p3.notificationId then
				if v13 ~= experienceInviteVoteType.Accept then
					v15(p3.notificationId, false)
				end

				if
					(not v11.model or v11.model.state == experienceInviteState.Active)
					and (v13 == experienceInviteVoteType.Invalid or v13 == experienceInviteVoteType.NoVote)
				then
					v9.fireSquadAnalytics(EventNames.SquadToastActions, {
						parentChannelId = v12,
						experienceInviteId = v11.notification.experienceInviteId,
						toastAction = SquadToastActionsAndStates.ExpInvDismiss,
						toastType = SquadToastType.ExperienceInvite
					})

					v17(
						v11.notification.experienceInviteId,
						experienceInviteVoteType.Dismiss,
						v11.notification.membershipEntityId
					)
				end
			end
		end)

		return function()
			if connection then
				connection:Disconnect()
			end
		end
	end, { v11, v12, v15, v6, v9.fireSquadAnalytics, v13, v17 })

	local function fn4()
		local connection = default:listenToDisplayNotification(function(data)
			if not data or v7 <= 0 then
				return
			end

			if data.notificationType == notificationTypeEnum.SquadExperienceInvitation then
				local jsonDecode = HttpService:JSONDecode(data.lifecycleData)

				if fFlagUseSignalsForSquadExperienceInvite then
					GetSquadExperienceInviteStore(false).currentExperienceInviteReceived(
						jsonDecode.experienceInviteId,
						jsonDecode.membershipEntityId,
						data.notificationId,
						jsonDecode.isInviter
					)
				else
					v6(RoduxSquads.Actions.CurrentExperienceInviteReceived(
						jsonDecode.experienceInviteId,
						jsonDecode.membershipEntityId,
						data.notificationId,
						jsonDecode.isInviter
					))
				end

				if defineFastFlag or fFlagPioneerHideOtherGameInvites then
					v16(jsonDecode.experienceInviteId, jsonDecode.membershipEntityId)
				end
			end
		end)

		return function()
			if connection then
				connection:Disconnect()
			end
		end
	end

	local v27 = if defineFastFlag or fFlagPioneerHideOtherGameInvites then v16 else nil
	React.useEffect(fn4, { v7, v27 })

	React.useEffect(function()
		local connection = MessageBusService:Subscribe(messageId, function(data)
			if
				data.notificationType == notificationTypeEnum.SquadExperienceInvitation
				and data.userActionType == "timerElapsed"
			then
				if v11 then
					assert(v11, "Experience invite must exist to perform actions.")

					if
						(not v11.model or v11.model.state == experienceInviteState.Active)
						and (v13 == experienceInviteVoteType.Invalid or v13 == experienceInviteVoteType.NoVote)
					then
						default:updateNotification(data.notificationId, "expired")
					end
				else
					local jsonDecode = HttpService:JSONDecode(data.parameters)

					if fFlagUseSignalsForSquadExperienceInvite then
						GetSquadExperienceInviteStore(false).currentExperienceInviteReceived(
							jsonDecode.experienceInviteId,
							jsonDecode.membershipEntityId,
							data.notificationId,
							jsonDecode.isInviter
						)
					else
						v6(RoduxSquads.Actions.CurrentExperienceInviteReceived(
							jsonDecode.experienceInviteId,
							jsonDecode.membershipEntityId,
							data.notificationId,
							jsonDecode.isInviter
						))
					end

					v6(function()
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
	end, { v11, v13, v17 })

	React.useEffect(function()
		local callback = lifecycleEvents:RegisterCallback(
			lifecycleEvents.ToastEvents.UserAction,
			notificationTypeEnum.SquadExperienceInvitation,
			function(data)
				if
					data
					and data.userActionType == "click"
					and data.visualItem
					and data.visualItem.actionEventParams
				then
					local jsonDecode = HttpService:JSONDecode(data.visualItem.actionEventParams)
					local v28 = {
						parentChannelId = v12,
						experienceInviteId = jsonDecode.experienceInviteId,
						toastType = SquadToastType.ExperienceInvite
					}

					if not v11 then
						if fFlagUseSignalsForSquadExperienceInvite then
							GetSquadExperienceInviteStore(false).currentExperienceInviteReceived(
								jsonDecode.experienceInviteId,
								jsonDecode.membershipEntityId,
								data.notificationData.id,
								jsonDecode.isInviter
							)
						else
							v6(RoduxSquads.Actions.CurrentExperienceInviteReceived(
								jsonDecode.experienceInviteId,
								jsonDecode.membershipEntityId,
								data.notificationData.id,
								jsonDecode.isInviter
							))
						end
					end

					if data.visualItem.eventName == "GroupUpSquadExperience" then
						v9.fireSquadAnalytics(
							EventNames.SquadToastActions,
							Cryo.Dictionary.union(v28, {
								toastAction = SquadToastActionsAndStates.ExpInvAccept
							})
						)

						v17(
							jsonDecode.experienceInviteId,
							experienceInviteVoteType.Accept,
							jsonDecode.membershipEntityId
						)
					elseif data.visualItem.eventName == "DismissSquadExperienceInvited" then
						v9.fireSquadAnalytics(
							EventNames.SquadToastActions,
							Cryo.Dictionary.union(v28, {
								toastAction = SquadToastActionsAndStates.ExpInvDecline
							})
						)

						v17(
							jsonDecode.experienceInviteId,
							experienceInviteVoteType.Decline,
							jsonDecode.membershipEntityId
						)
					elseif data.visualItem.eventName == "CancelSquadExperienceSpotsFilled" then
						v9.fireSquadAnalytics(
							EventNames.SquadToastActions,
							Cryo.Dictionary.union(v28, {
								toastAction = SquadToastActionsAndStates.ExpInvCancel
							})
						)

						v17(
							jsonDecode.experienceInviteId,
							experienceInviteVoteType.Cancel,
							jsonDecode.membershipEntityId
						)
					end
				end
			end
		)

		return function()
			callback()
		end
	end, { v11, v12, v6, v9.fireSquadAnalytics, v17 })

	React.useEffect(function()
		local callback = lifecycleEvents:RegisterCallback(
			lifecycleEvents.ToastEvents.Display,
			notificationTypeEnum.SquadExperienceInvitation,
			function(p3)
				local actionEventParams = p3
					and p3.state
					and p3.state.visualItems
					and p3.state.visualItems.button
					and p3.state.visualItems.button[1]
					and p3.state.visualItems.button[1].actionEventParams

				if actionEventParams then
					local experienceInviteId2 = HttpService:JSONDecode(actionEventParams).experienceInviteId

					v9.fireSquadAnalytics(EventNames.SquadExperienceInviteImpression, {
						experienceInviteId = experienceInviteId2,
						notificationId = p3.id,
						clientTimestamp = os.time()
					})
				end
			end
		)

		return function()
			callback()
		end
	end, { v9.fireSquadAnalytics })

	React.useEffect(function()
		local function fn5(p3)
			if p3.currentState == "invited" then
				soundManager:PlaySound(sounds.PartyToast.Name)
			end
		end

		local callback = lifecycleEvents:RegisterCallback(
			lifecycleEvents.ToastEvents.Display,
			notificationTypeEnum.SquadExperienceInvitation,
			fn5
		)

		local callback2 = lifecycleEvents:RegisterCallback(
			lifecycleEvents.ToastEvents.Update,
			notificationTypeEnum.SquadExperienceInvitation,
			fn5
		)

		return function()
			callback()
			callback2()
		end
	end, {})

	return nil
end
