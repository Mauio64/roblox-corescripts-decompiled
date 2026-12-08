local HttpService = game:GetService("HttpService")

local GameTile = script:FindFirstAncestor("GameTile")
local parent = GameTile.Parent

local CentralOverlay = require(parent.CentralOverlay)
local Display = require(parent.Display)
local Foundation = require(parent.Foundation)
local Loggers = require(parent.Loggers)
local LoggingProtocol = require(parent.LoggingProtocol)
local Responsive = require(parent.Responsive)
local RobloxAppEnums = require(parent.RobloxAppEnums)
local RobloxAppToastsRodux = require(parent.RobloxAppToastsRodux)
local SharedFlags = require(parent.SharedFlags)
local UserSignals = require(parent.UserSignals)

local AbuseVector = require(parent.GenericAbuseReporting.AbuseVector)
local CircleMinus = Foundation.Enums.IconName.CircleMinus
local CentralOverlayType = RobloxAppEnums.CentralOverlayType
local CloseCentralOverlay = CentralOverlay.Thunks.CloseCentralOverlay
local default = LoggingProtocol.default
local OpenDynamicAbuseReport = require(parent.GenericAbuseReporting.OpenDynamicAbuseReport)
local PostSendUserSignal = UserSignals.PostSendUserSignal
local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local SetNetworkingErrorToast = RobloxAppToastsRodux.Thunks.SetNetworkingErrorToast
local UserSignalTypes = UserSignals.UserSignalTypes
local flaggedMutedError = Loggers.flaggedMutedError
local mutedError = Loggers.mutedError

local getGameTileHiddenStore = require(GameTile.HiddenGameTile.getGameTileHiddenStore)
local NotInterestedUserSignalTelemetryEventConfigs = require(GameTile.NotInterestedUserSignalTelemetryEventConfigs)
local sendNotInterestedFeedbackFormAnalytics = require(GameTile.sendNotInterestedFeedbackFormAnalytics)

local FFlagLuaAppMakeDisclaimerOptInForFeedbackForm = SharedFlags.FFlagLuaAppMakeDisclaimerOptInForFeedbackForm
local FFlagLuaAppNotInterestedFeedbackFormTelemetry = SharedFlags.FFlagLuaAppNotInterestedFeedbackFormTelemetry
local FFlagLuaAppNotInterestedTileFeedbackButton = SharedFlags.FFlagLuaAppNotInterestedTileFeedbackButton
local FFlagLuaAppNotInterestedFeedbackShuffleOptions = SharedFlags.FFlagLuaAppNotInterestedFeedbackShuffleOptions
local FFlagLuaAppNotInterestedMobileSnackbar = SharedFlags.FFlagLuaAppNotInterestedMobileSnackbar

local function shuffleCheckboxItems(items)
	local v = {}
	local result = {}

	for _, item in items do
		local v2 = if item.triggersOtherTextbox then v else result
		table.insert(v2, item)
	end

	local random = Random.new()

	for i = #result, 2, -1 do
		local integer = random:NextInteger(1, i)
		local v2 = result[integer]
		local v3 = result[i]
		result[i] = v2
		result[integer] = v3
	end

	table.move(v, 1, #v, #result + 1, result)
	return result
end

local function sendFeedbackFormAnalytics(p: string, universeId: string, sortId: string, actionType: string) -- 3 equivalent calls inferred from this helper
	if not FFlagLuaAppNotInterestedFeedbackFormTelemetry then
		return
	end

	sendNotInterestedFeedbackFormAnalytics({
		universeId = universeId,
		sortId = sortId,
		actionType = actionType
	}, p)
end

local function onFeedbackFormClosed(flag: boolean?, appPage: string, universeId: string, collectionId: string) -- 1 equivalent call inferred from this helper
	if flag then
		return
	end

	sendFeedbackFormAnalytics(appPage, universeId, collectionId, "NotInterestedFeedbackFormClosedWithoutSubmit") -- inferred equivalent call
end

local function onFeedbackFormSubmitted(p, textResponse: string, items, appPage: string, collectionId: string, dispatch, networking, placeId: string?, isSponsored: boolean?, universeId: string, callback)
	local assetType

	if isSponsored then
		assetType = UserSignalTypes.AssetType.SponsoredGame
	else
		assetType = UserSignalTypes.AssetType.Game
	end

	local items2 = {}
	local flag = false

	for _, item in items do
		local selected = p[item.id] or false
		table.insert(items2, { id = item.id, selected = selected })

		if item.id == UserSignalTypes.NotInterestedFeedbackItem.InappropriateContent and selected then
			flag = true
		end
	end

	if flag then
		if placeId == nil or placeId == "" then
			flaggedMutedError("NotInterestedReportPlaceIdMissing", "Place report opened without a place id")
		else
			dispatch(OpenDynamicAbuseReport({
				abuseVector = AbuseVector.Place,
				targetId = placeId,
				onClose = function()
					dispatch(CloseCentralOverlay())
				end
			}))
		end
	end

	local success, result = pcall(function()
		local postSendUserSignal = PostSendUserSignal(networking, {
			stringValue = HttpService:JSONEncode({
				formId = UserSignalTypes.NotInterestedFeedbackFormId.NotInterestedFeedback1,
				titleId = UserSignalTypes.NotInterestedFeedbackFormTitleId.WhyHideExperience,
				textResponse = textResponse,
				items = items2
			})
		}, {
			id = universeId,
			assetType = assetType,
			signalOrigin = {
				productSurface = appPage,
				topicId = collectionId,
				subIds = { collectionId }
			}
		}, UserSignalTypes.SignalValueType.String, UserSignalTypes.SignalType.NotInterestedFeedback)

		if FFlagLuaAppNotInterestedTileFeedbackButton and callback then
			postSendUserSignal = postSendUserSignal:andThen(function()
				local gameTileHiddenStore = getGameTileHiddenStore(collectionId)

				if gameTileHiddenStore.getFeedbackOpeners(false)[universeId] == callback then
					gameTileHiddenStore.setGameFeedbackOpener(universeId, nil)
				end
			end)
		end

		postSendUserSignal:catch(function(p2)
			dispatch(SetNetworkingErrorToast(p2))
			default:logRobloxTelemetryCounter(
				NotInterestedUserSignalTelemetryEventConfigs.NotInterestedUserSignalFailed,
				1
			)
		end)
	end)

	if not success then
		mutedError(result)
	end

	sendFeedbackFormAnalytics(appPage, universeId, collectionId, "NotInterestedFeedbackFormSubmitted") -- inferred equivalent call
end

local function activateGameNotInterested(data): boolean
	local appPage = data.appPage

	if appPage then
		local collectionId = data.collectionId
		local dispatch = data.dispatch
		local networking = data.networking
		local placeId = data.placeId
		local universeId = data.universeId
		local assetType

		if data.isSponsored then
			assetType = UserSignalTypes.AssetType.SponsoredGame
		else
			assetType = UserSignalTypes.AssetType.Game
		end

		local localizedStrings = data.localizedStrings
		local checkboxItems = {
			{
				id = UserSignalTypes.NotInterestedFeedbackItem.TooRepetitive,
				text = localizedStrings.tooRepetitive
			},
			{
				id = UserSignalTypes.NotInterestedFeedbackItem.DontLikeGame,
				text = localizedStrings.dontLikeGame
			},
			{
				id = UserSignalTypes.NotInterestedFeedbackItem.DontLikeImage,
				text = localizedStrings.dontLikeImage
			},
			{
				id = UserSignalTypes.NotInterestedFeedbackItem.InappropriateContent,
				text = localizedStrings.inappropriateContent
			},
			{
				id = UserSignalTypes.NotInterestedFeedbackItem.SomethingElse,
				text = localizedStrings.somethingElse,
				triggersOtherTextbox = true
			}
		}

		if FFlagLuaAppNotInterestedFeedbackShuffleOptions then
			checkboxItems = shuffleCheckboxItems(checkboxItems)
		end

		data.setGameHidden(universeId, true)
		local fn
		local feedbackFormProps = {
			dialogTitle = localizedStrings.dialogTitle,
			dialogText = localizedStrings.dialogText,
			checkboxListTitle = localizedStrings.checkboxListTitle,
			checkboxItems = checkboxItems,
			onSubmit = function(p, textResponse)
				local isSponsored = data.isSponsored
				local v

				if FFlagLuaAppNotInterestedTileFeedbackButton then
					v = fn
				end

				onFeedbackFormSubmitted(
					p,
					textResponse,
					checkboxItems,
					appPage,
					collectionId,
					dispatch,
					networking,
					placeId,
					isSponsored,
					universeId,
					v
				)
			end,
			onClose = FFlagLuaAppNotInterestedFeedbackFormTelemetry and function(p)
				onFeedbackFormClosed(p, appPage, universeId, collectionId) -- inferred equivalent call
			end or nil,
			showTermsOfUseDisclaimer = not FFlagLuaAppMakeDisclaimerOptInForFeedbackForm and nil
		}

		local fn2 = FFlagLuaAppNotInterestedFeedbackFormTelemetry and function()
			sendFeedbackFormAnalytics(appPage, universeId, collectionId, "NotInterestedFeedbackFormOpened") -- inferred equivalent call
		end or nil

		if FFlagLuaAppNotInterestedTileFeedbackButton then
			fn = function()
				if FFlagLuaAppNotInterestedFeedbackFormTelemetry and fn2 then
					task.spawn(fn2)
				end

				dispatch(SetCentralOverlay(CentralOverlayType.CheckboxFeedbackFormModal, feedbackFormProps))
			end
			getGameTileHiddenStore(collectionId).setGameFeedbackOpener(universeId, fn)
		else
			dispatch(SetCentralOverlay(CentralOverlayType.ProvideFeedbackToast, {
				feedbackFormProps = feedbackFormProps,
				toastIcon = CircleMinus,
				onToastActivated = fn2
			}))
		end

		local fn3

		if FFlagLuaAppNotInterestedMobileSnackbar and localizedStrings.suggestLessOften then
			local viewportSize = Display.GetDisplayStore(false).getViewportSize(false)
			local preferredInputType = Responsive.GetInputModeStore(false).getPreferredInputType(false)

			if Responsive.getIsCompactTouch(viewportSize, preferredInputType) then
				local v = {
					feedbackFormProps = feedbackFormProps,
					hideToastButton = true,
					toastIcon = Foundation.Enums.IconName.CircleCheck,
					toastTitle = localizedStrings.suggestLessOften
				}

				dispatch(SetCentralOverlay(CentralOverlayType.ProvideFeedbackToast, v))
				fn3 = function()
					dispatch(function(object)
						if object:getState().CentralOverlay.Arguments == v then
							object:dispatch(CloseCentralOverlay())
						end
					end)
				end
			end
		end

		local success, result = pcall(function()
			PostSendUserSignal(networking, { boolValue = true }, {
				id = universeId,
				assetType = assetType,
				signalOrigin = {
					productSurface = appPage,
					topicId = collectionId,
					subIds = { collectionId }
				}
			}, UserSignalTypes.SignalValueType.Bool, UserSignalTypes.SignalType.NotInterested):catch(function(p)
				data.setGameHidden(universeId, false)

				if FFlagLuaAppNotInterestedTileFeedbackButton then
					getGameTileHiddenStore(collectionId).setGameFeedbackOpener(universeId, nil)
				end

				if FFlagLuaAppNotInterestedMobileSnackbar and fn3 then
					fn3()
				end

				dispatch(SetNetworkingErrorToast(p))
				default:logRobloxTelemetryCounter(
					NotInterestedUserSignalTelemetryEventConfigs.NotInterestedUserSignalFailed,
					1
				)
			end)
		end)

		if success then
			return true
		end

		data.setGameHidden(universeId, false)

		if FFlagLuaAppNotInterestedTileFeedbackButton then
			getGameTileHiddenStore(collectionId).setGameFeedbackOpener(universeId, nil)
		end

		if FFlagLuaAppNotInterestedMobileSnackbar and fn3 then
			fn3()
		end

		mutedError(result)

		return true
	end

	default:logRobloxTelemetryCounter(NotInterestedUserSignalTelemetryEventConfigs.NotInterestedMissingAppPage, 1)

	data.dispatch(SetNetworkingErrorToast())
	return false
end

return activateGameNotInterested
