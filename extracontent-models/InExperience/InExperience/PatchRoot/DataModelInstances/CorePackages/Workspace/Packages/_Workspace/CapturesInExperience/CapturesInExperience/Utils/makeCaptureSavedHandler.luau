local parent = script.Parent.Parent
local parent2 = parent.Parent

local SocialStopwatch = require(parent2.SocialStopwatch)

local CapturesPolicy = require(parent.App.CapturesPolicy)
local CheckMomentsEligibility = require(parent.Thunks.CheckMomentsEligibility)
local CapturesToastType = require(parent.Enums.CapturesToastType)
local Constants = require(parent.Constants)
local EventNames = require(parent.Analytics.EventNames)
local RetrieveCaptures = require(parent.Thunks.RetrieveCaptures)
local ToastTriggered = require(parent.Actions.ToastTriggered)
local TriggerSourceType = require(parent.Enums.TriggerSourceType)
require(parent.Types)
local WaitForMomentsEligibility = require(parent.Thunks.WaitForMomentsEligibility)

local captureGenerations = require(parent.Utils.captureGenerations)
local fetchCapturesFromGallery = require(parent.Utils.fetchCapturesFromGallery)
local GetLatestCaptureStore = require(parent.Stores.GetLatestCaptureStore)
local findMatchingCapture = require(parent.Utils.findMatchingCapture)
local getCaptureObject = require(parent.Utils.getCaptureObject)
local pendingCaptureToastAction = require(parent.Utils.pendingCaptureToastAction)
local waitForFlashOverlay = require(parent.Utils.waitForFlashOverlay)

local SharedFlags = require(parent2.SharedFlags)
local FFlagBuildExperienceInGameCaptureToChat = SharedFlags.FFlagBuildExperienceInGameCaptureToChat
local FFlagBuildExperienceInGameShellComposer = SharedFlags.FFlagBuildExperienceInGameShellComposer
local MomentsCommon = require(parent2.MomentsCommon)
local GetMomentsCapabilities = MomentsCommon.Stores.GetMomentsCapabilities

local FFlagCapturesControlsGalleryButton = require(parent.Flags.FFlagCapturesControlsGalleryButton)

local FIntCapturesControlsGalleryThumbnailSeconds = require(parent.Flags.FIntCapturesControlsGalleryThumbnailSeconds)
local FFlagCreateMomentsToast = require(parent.Flags.FFlagCreateMomentsToast)
local FFlagMomentsCaptureEndIxpEnabled = require(parent.Flags.FFlagMomentsCaptureEndIxpEnabled)

local FFlagCapturesInExpMomentsEligibilityRetry = require(parent.Flags.FFlagCapturesInExpMomentsEligibilityRetry)

local FFlagCapturesInExpLazyMomentsEligibility = require(parent.Flags.FFlagCapturesInExpLazyMomentsEligibility)

local FIntMomentsInExperienceMinCaptureSeconds = require(parent.Flags.FIntMomentsInExperienceMinCaptureSeconds)

local CaptureType = require(parent.Enums.CaptureType)

local FFlagEnableCapturesGalleryRetrievalCoreScript = require(parent.Flags.FFlagEnableCapturesGalleryRetrievalCoreScript)

local engineFeature = game:GetEngineFeature("CaptureServiceEnableXExperiencePostingApis")

local function triggerDefaultToast(object, flag: boolean, captureInfo, flag2: boolean, callback)
	if flag then
		object:dispatch(ToastTriggered(CapturesToastType.CaptureTaken, { captureInfo = captureInfo }))
	else
		object:dispatch(ToastTriggered(CapturesToastType.ViewCapture))
	end

	if flag2 then
		callback(EventNames.CapturesVideoShareToastViewed)
	end

	callback(EventNames.CapturesShareToastViewed)
end

local function makeCaptureSavedHandler(object, _, callback)
	local function waitForSavedCaptureEligibility(gameId: number, p: number?)
		local latestScreenshot = captureGenerations.getLatestScreenshot()
		local v = object:getState()[Constants.RoduxKey]
		local toast = v.Toast
		local v2 = object:dispatch((WaitForMomentsEligibility(gameId, Constants.MomentsEligibilityTimeout, p)))

		if captureGenerations.getLatestScreenshot() ~= latestScreenshot then
			return false, v2
		end

		local v3 = object:getState()[Constants.RoduxKey]
		local v4 = v3.Carousel.IsOpen and not v.Carousel.IsOpen
		local v5 = v.IsActive and not v3.IsActive

		if v4 or v5 then
			return false, v2
		end

		local toast2 = v3.Toast

		if toast2 == toast or toast2.ToastType == CapturesToastType.None or toast2.IsDismissed then
			return true, v2
		end

		return false, v2
	end

	local function captureSavedHandler(captureInfo, p)
		local v

		if FFlagEnableCapturesGalleryRetrievalCoreScript then
			v = captureInfo.CaptureType == Enum.CaptureType.Video
		else
			v = captureInfo.type == CaptureType.Video
		end

		local v2

		if FFlagCapturesInExpLazyMomentsEligibility and p == TriggerSourceType.UserSave then
			v2 = captureGenerations.takeExpectedSave(v)
		end

		if p == TriggerSourceType.UserSave and not v then
			local v3 = SocialStopwatch.Stopwatch.stop(SocialStopwatch.Events.CaptureTaken)
			local capturesEntrypointLatency = EventNames.CapturesEntrypointLatency
			local statValue

			if v3 then
				statValue = v3.timeElapsed
			end

			callback(capturesEntrypointLatency, { statValue = statValue })
		end

		object:dispatch(RetrieveCaptures())
		waitForFlashOverlay(object)

		if
			FFlagCapturesControlsGalleryButton
			and p == TriggerSourceType.UserSave
			and not object:getState()[Constants.RoduxKey].IsMenuOpen
		then
			local latestCaptureStore = GetLatestCaptureStore(false)
			local captureObject = getCaptureObject(captureInfo)
			local v3

			if typeof(captureInfo) == "table" then
				v3 = captureInfo.filePath
			end

			latestCaptureStore.setLatestCapture(captureObject, v3)

			task.delay(FIntCapturesControlsGalleryThumbnailSeconds, function()
				if latestCaptureStore.getLatestCapture(false) == captureObject then
					latestCaptureStore.clearLatestCapture()
				end
			end)
		end

		if FFlagBuildExperienceInGameCaptureToChat and p == TriggerSourceType.UserSave then
			local toastAction = pendingCaptureToastAction.consume()
			local captureInfo2

			if toastAction then
				captureInfo2 = getCaptureObject(captureInfo)
			end

			if
				FFlagBuildExperienceInGameShellComposer
				and captureInfo2 ~= nil
				and toastAction ~= nil
				and toastAction.autoActivate == true
			then
				toastAction.onActivated(captureInfo2)
				return
			end

			if captureInfo2 ~= nil then
				object:dispatch(ToastTriggered(CapturesToastType.CaptureTakenWithAction, {
					captureInfo = captureInfo2,
					toastAction = toastAction
				}))

				return
			end
		end

		if p == TriggerSourceType.PromptedShare then
			return
		end

		local v3 = CapturesPolicy.PolicyImplementation.read()
		local v4

		if v3 then
			v4 = CapturesPolicy.Mapper(v3).enableShareCaptureCTA()
		else
			v4 = false
		end

		local captureInfo2 = getCaptureObject(captureInfo)

		local v5 = false
		local gameId

		if FFlagCreateMomentsToast then
			gameId = game.GameId
		end

		local canCreateMoments = GetMomentsCapabilities(false).getCanCreateMoments(false)

		if FFlagCreateMomentsToast and engineFeature and canCreateMoments then
			local v6

			if captureInfo2 == nil then
				v6 = false
			else
				v6 = captureInfo2.CaptureType == Enum.CaptureType.Video
			end

			local timeLength

			if v6 then
				timeLength = captureInfo2.TimeLength
			end

			if captureInfo2 == nil then
				v5 = false
			else
				v5 = not v6

				if not v5 then
					if type(timeLength) == "number" then
						v5 = FIntMomentsInExperienceMinCaptureSeconds <= timeLength
					else
						v5 = false
					end
				end
			end
		end

		if
			FFlagMomentsCaptureEndIxpEnabled
			and FFlagCapturesInExpMomentsEligibilityRetry
			and not (FFlagCreateMomentsToast or FFlagCapturesInExpLazyMomentsEligibility)
		then
			object:dispatch((CheckMomentsEligibility(game.GameId)))
		end

		if not v5 or gameId == nil then
			triggerDefaultToast(object, v4, captureInfo, v, callback)
			return
		end

		if FFlagCapturesInExpLazyMomentsEligibility then
			local v6, v7 = waitForSavedCaptureEligibility(gameId, v2)

			if not v6 then
				return
			end

			if not (v7 and GetMomentsCapabilities(false).getCanCreateMoments(false)) then
				triggerDefaultToast(object, v4, captureInfo, v, callback)
				return
			end
		elseif FFlagCapturesInExpMomentsEligibilityRetry then
			object:dispatch((CheckMomentsEligibility(gameId)))
		end

		if object:getState()[Constants.RoduxKey].MomentsEligibility.byUniverseId[gameId] ~= true then
			triggerDefaultToast(object, v4, captureInfo, v, callback)
			return
		end

		if FFlagCreateMomentsToast and captureInfo2 then
			captureInfo2 = findMatchingCapture(fetchCapturesFromGallery(), captureInfo2) or captureInfo2
		end

		object:dispatch(ToastTriggered(CapturesToastType.CaptureTakenWithMomentsCTA, {
			captureInfo = captureInfo2
		}))

		callback(EventNames.CapturesCreateMomentToastViewed)
	end

	return captureSavedHandler
end

return makeCaptureSavedHandler
