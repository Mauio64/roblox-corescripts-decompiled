local HttpService = game:GetService("HttpService")

local CentralOverlay = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/CentralOverlay")
local Display = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/Display")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/Foundation")
local Loggers = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/Loggers")
local LoggingProtocol = require("@game/CorePackages/Workspace/Packages/_Index/GameTile/LoggingProtocol")
local Responsive = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/Responsive")
local RobloxAppEnums = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/RobloxAppEnums")
local RobloxAppToastsRodux = require("@game/CorePackages/Workspace/Packages/_Index/GameTile/RobloxAppToastsRodux")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/SharedFlags")
local UserSignals = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/UserSignals")

local AbuseVector = require("@game/CorePackages/Workspace/Packages/_Index/GameTile/GenericAbuseReporting/AbuseVector")
local circleMinus = Foundation.Enums.IconName.CircleMinus
local centralOverlayType = RobloxAppEnums.CentralOverlayType
local closeCentralOverlay = CentralOverlay.Thunks.CloseCentralOverlay
local default = LoggingProtocol.default
local OpenDynamicAbuseReport = require("@game/CorePackages/Workspace/Packages/_Index/GameTile/GenericAbuseReporting/OpenDynamicAbuseReport")
local postSendUserSignal = UserSignals.PostSendUserSignal
local setCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local setNetworkingErrorToast = RobloxAppToastsRodux.Thunks.SetNetworkingErrorToast
local userSignalTypes = UserSignals.UserSignalTypes
local flaggedMutedError = Loggers.flaggedMutedError
local mutedError = Loggers.mutedError

local getGameTileHiddenStore = require("@game/CorePackages/Workspace/Packages/_Index/GameTile/GameTile/HiddenGameTile/getGameTileHiddenStore")
local NotInterestedUserSignalTelemetryEventConfigs = require("@game/CorePackages/Workspace/Packages/_Index/GameTile/GameTile/NotInterestedUserSignalTelemetryEventConfigs")
local sendNotInterestedFeedbackFormAnalytics = require("@game/CorePackages/Workspace/Packages/_Index/GameTile/GameTile/sendNotInterestedFeedbackFormAnalytics")

local fFlagLuaAppMakeDisclaimerOptInForFeedbackForm = SharedFlags.FFlagLuaAppMakeDisclaimerOptInForFeedbackForm
local fFlagLuaAppNotInterestedFeedbackFormTelemetry = SharedFlags.FFlagLuaAppNotInterestedFeedbackFormTelemetry
local fFlagLuaAppNotInterestedTileFeedbackButton = SharedFlags.FFlagLuaAppNotInterestedTileFeedbackButton
local fFlagLuaAppNotInterestedFeedbackShuffleOptions = SharedFlags.FFlagLuaAppNotInterestedFeedbackShuffleOptions
local fFlagLuaAppNotInterestedMobileSnackbar = SharedFlags.FFlagLuaAppNotInterestedMobileSnackbar

local function shuffleCheckboxItems(items)
	local v5 = {}
	local result = {}

	for k, item in items do
		local v6 = if item.triggersOtherTextbox then v5 else result
		table.insert(v6, item)
	end

	local random = Random.new()

	for i = #result, 2, -1 do
		local integer = random:NextInteger(1, i)
		local v6 = result[integer]
		local v7 = result[i]
		result[i] = v6
		result[integer] = v7
	end

	table.move(v5, 1, #v5, #result + 1, result)
	return result
end

local function sendFeedbackFormAnalytics(p2, p3, p4, p5)
	if not fFlagLuaAppNotInterestedFeedbackFormTelemetry then
		return
	end

	sendNotInterestedFeedbackFormAnalytics({ universeId = p3, sortId = p4, actionType = p5 }, p2)
end

local function onFeedbackFormClosed(p2, p3, p4, p5)
	if p2 or not fFlagLuaAppNotInterestedFeedbackFormTelemetry then
		return
	end

	sendNotInterestedFeedbackFormAnalytics(
		{
			universeId = p4,
			sortId = p5,
			actionType = "NotInterestedFeedbackFormClosedWithoutSubmit"
		},
		p3
	)
end

local function onFeedbackFormSubmitted(p2, p3, items, p4, p5, callback, p6, p7, p8, p9, p10)
	local v5 = if p8 then userSignalTypes.AssetType.SponsoredGame else userSignalTypes.AssetType.Game
	local v6 = {}
	local flag = false

	for k, item in items do
		local v7 = p2[item.id] or false
		table.insert(v6, { id = item.id, selected = v7 })

		if item.id == userSignalTypes.NotInterestedFeedbackItem.InappropriateContent and v7 then
			flag = true
		end
	end

	if flag then
		if p7 == nil or p7 == "" then
			flaggedMutedError("NotInterestedReportPlaceIdMissing", "Place report opened without a place id")
		else
			callback(OpenDynamicAbuseReport({
				abuseVector = AbuseVector.Place,
				targetId = p7,
				onClose = function()
					callback(closeCentralOverlay())
				end
			}))
		end
	end

	local success, result = pcall(function()
		local v7 = postSendUserSignal(p6, {
			stringValue = HttpService:JSONEncode({
				formId = userSignalTypes.NotInterestedFeedbackFormId.NotInterestedFeedback1,
				titleId = userSignalTypes.NotInterestedFeedbackFormTitleId.WhyHideExperience,
				textResponse = p3,
				items = v6
			})
		}, {
			id = p9,
			assetType = v5,
			signalOrigin = {
				productSurface = p4,
				topicId = p5,
				subIds = { p5 }
			}
		}, userSignalTypes.SignalValueType.String, userSignalTypes.SignalType.NotInterestedFeedback)

		if fFlagLuaAppNotInterestedTileFeedbackButton and p10 then
			v7 = v7:andThen(function()
				local v8 = getGameTileHiddenStore(p5)

				if v8.getFeedbackOpeners(false)[p9] == p10 then
					v8.setGameFeedbackOpener(p9, nil)
				end
			end)
		end

		v7:catch(function(p11)
			callback(setNetworkingErrorToast(p11))
			default:logRobloxTelemetryCounter(NotInterestedUserSignalTelemetryEventConfigs.NotInterestedUserSignalFailed, 1)
		end)
	end)

	if not success then
		mutedError(result)
	end

	if not fFlagLuaAppNotInterestedFeedbackFormTelemetry then
		return
	end

	sendNotInterestedFeedbackFormAnalytics({
		universeId = p9,
		sortId = p5,
		actionType = "NotInterestedFeedbackFormSubmitted"
	}, p4)
end

local function activateGameNotInterested(data): boolean
	local appPage = data.appPage

	if appPage then
		local collectionId = data.collectionId
		local dispatch = data.dispatch
		local networking = data.networking
		local placeId = data.placeId
		local universeId = data.universeId
		local v5

		if data.isSponsored then
			v5 = userSignalTypes.AssetType.SponsoredGame
		else
			v5 = userSignalTypes.AssetType.Game
		end

		local localizedStrings = data.localizedStrings
		local v6 = {
			{
				id = userSignalTypes.NotInterestedFeedbackItem.TooRepetitive,
				text = localizedStrings.tooRepetitive
			},
			{
				id = userSignalTypes.NotInterestedFeedbackItem.DontLikeGame,
				text = localizedStrings.dontLikeGame
			},
			{
				id = userSignalTypes.NotInterestedFeedbackItem.DontLikeImage,
				text = localizedStrings.dontLikeImage
			},
			{
				id = userSignalTypes.NotInterestedFeedbackItem.InappropriateContent,
				text = localizedStrings.inappropriateContent
			},
			{
				id = userSignalTypes.NotInterestedFeedbackItem.SomethingElse,
				text = localizedStrings.somethingElse,
				triggersOtherTextbox = true
			}
		}

		if fFlagLuaAppNotInterestedFeedbackShuffleOptions then
			v6 = shuffleCheckboxItems(v6)
		end

		data.setGameHidden(universeId, true)
		local fn
		local v7 = {
			dialogTitle = localizedStrings.dialogTitle,
			dialogText = localizedStrings.dialogText,
			checkboxListTitle = localizedStrings.checkboxListTitle,
			checkboxItems = v6,
			onSubmit = function(p2, p3)
				onFeedbackFormSubmitted(
					p2,
					p3,
					v6,
					appPage,
					collectionId,
					dispatch,
					networking,
					placeId,
					data.isSponsored,
					universeId,
					if fFlagLuaAppNotInterestedTileFeedbackButton then fn else nil
				)
			end,
			onClose = fFlagLuaAppNotInterestedFeedbackFormTelemetry and function(p2)
				if p2 or not fFlagLuaAppNotInterestedFeedbackFormTelemetry then
					return
				end

				sendNotInterestedFeedbackFormAnalytics(
					{
						universeId = universeId,
						sortId = collectionId,
						actionType = "NotInterestedFeedbackFormClosedWithoutSubmit"
					},
					appPage
				)
			end or nil,
			showTermsOfUseDisclaimer = if fFlagLuaAppMakeDisclaimerOptInForFeedbackForm then false else nil
		}

		local fn2 = fFlagLuaAppNotInterestedFeedbackFormTelemetry and function()
			if not fFlagLuaAppNotInterestedFeedbackFormTelemetry then
				return
			end

			sendNotInterestedFeedbackFormAnalytics(
				{
					universeId = universeId,
					sortId = collectionId,
					actionType = "NotInterestedFeedbackFormOpened"
				},
				appPage
			)
		end or nil

		if fFlagLuaAppNotInterestedTileFeedbackButton then
			fn = function()
				if fFlagLuaAppNotInterestedFeedbackFormTelemetry and fn2 then
					task.spawn(fn2)
				end

				dispatch(setCentralOverlay(centralOverlayType.CheckboxFeedbackFormModal, v7))
			end
			getGameTileHiddenStore(collectionId).setGameFeedbackOpener(universeId, fn)
		else
			dispatch(setCentralOverlay(centralOverlayType.ProvideFeedbackToast, {
				feedbackFormProps = v7,
				toastIcon = circleMinus,
				onToastActivated = fn2
			}))
		end

		local fn3

		if fFlagLuaAppNotInterestedMobileSnackbar and localizedStrings.suggestLessOften then
			local viewportSize = Display.GetDisplayStore(false).getViewportSize(false)
			local preferredInputType = Responsive.GetInputModeStore(false).getPreferredInputType(false)

			if Responsive.getIsCompactTouch(viewportSize, preferredInputType) then
				local v9 = {
					feedbackFormProps = v7,
					hideToastButton = true,
					toastIcon = Foundation.Enums.IconName.CircleCheck,
					toastTitle = localizedStrings.suggestLessOften
				}

				dispatch(setCentralOverlay(centralOverlayType.ProvideFeedbackToast, v9))
				fn3 = function()
					dispatch(function(object)
						if object:getState().CentralOverlay.Arguments == v9 then
							object:dispatch(closeCentralOverlay())
						end
					end)
				end
			end
		end

		local success, result = pcall(function()
			postSendUserSignal(networking, { boolValue = true }, {
				id = universeId,
				assetType = v5,
				signalOrigin = {
					productSurface = appPage,
					topicId = collectionId,
					subIds = { collectionId }
				}
			}, userSignalTypes.SignalValueType.Bool, userSignalTypes.SignalType.NotInterested):catch(function(p2)
				data.setGameHidden(universeId, false)

				if fFlagLuaAppNotInterestedTileFeedbackButton then
					getGameTileHiddenStore(collectionId).setGameFeedbackOpener(universeId, nil)
				end

				if fFlagLuaAppNotInterestedMobileSnackbar and fn3 then
					fn3()
				end

				dispatch(setNetworkingErrorToast(p2))
				default:logRobloxTelemetryCounter(NotInterestedUserSignalTelemetryEventConfigs.NotInterestedUserSignalFailed, 1)
			end)
		end)

		if success then
			return true
		end

		data.setGameHidden(universeId, false)

		if fFlagLuaAppNotInterestedTileFeedbackButton then
			getGameTileHiddenStore(collectionId).setGameFeedbackOpener(universeId, nil)
		end

		if fFlagLuaAppNotInterestedMobileSnackbar and fn3 then
			fn3()
		end

		mutedError(result)

		return true
	end

	default:logRobloxTelemetryCounter(NotInterestedUserSignalTelemetryEventConfigs.NotInterestedMissingAppPage, 1)

	data.dispatch(setNetworkingErrorToast())
	return false
end

return activateGameNotInterested
