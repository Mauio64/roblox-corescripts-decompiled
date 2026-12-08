local parent = script.Parent.Parent
local parent2 = parent.Parent

local GuiService = game:GetService("GuiService")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")

local CaptureService = require(parent.Services.CaptureService)
local canCreateMoments = require(parent.Utils.canCreateMoments)
local captureGenerations = require(parent.Utils.captureGenerations)
local captureSnapshotTree = require(parent.Scene3DSnapshot.captureSnapshotTree)
local captureSnapshotTree2 = captureSnapshotTree.captureSnapshotTree
local CapturesToastType = require(parent.Enums.CapturesToastType)
local CheckMomentsEligibility = require(parent.Thunks.CheckMomentsEligibility)
local Constants = require(parent.Constants)
local getAvatarAssets = require(parent.Utils.getAvatarAssets)
local getScreenshotHud = require(parent.Utils.getScreenshotHud)
local getUserMetadata = require(parent.Utils.getUserMetadata)
local isEligibleForMoments = require(parent.Utils.isEligibleForMoments)
local IXPServiceWrapper = require(parent2.IXPServiceWrapper)
local ixpServiceWrapper = IXPServiceWrapper.IXPServiceWrapper
local logCaptureEndLayerExposure = require(parent.Utils.logCaptureEndLayerExposure)
local LogCaptureEndExposureWhenEligible = require(parent.Thunks.LogCaptureEndExposureWhenEligible)
local OverlayActivated = require(parent.Actions.OverlayActivated)
local OverlayDeactivated = require(parent.Actions.OverlayDeactivated)
local OverlayFlashActivated = require(parent.Actions.OverlayFlashActivated)
local OverlayFlashDeactivated = require(parent.Actions.OverlayFlashDeactivated)
local pendingCaptureToastAction = require(parent.Utils.pendingCaptureToastAction)
local removeCoreUI = require(parent.Utils.removeCoreUI)
local saveSnapshotWithScreenshot = require(parent.Scene3DSnapshot.saveSnapshotWithScreenshot)
local ToastTriggered = require(parent.Actions.ToastTriggered)
require(parent.Types)

local SharedFlags = require(parent2.SharedFlags)
local FStringSocialCaptureTakenIXPLayer = SharedFlags.FStringSocialCaptureTakenIXPLayer
local SharedFlags2 = require(parent2.SharedFlags)
local FFlagBuildExperienceInGameCaptureToChat = SharedFlags2.FFlagBuildExperienceInGameCaptureToChat
local FFlagMomentsCaptureEndIxpEnabled = require(parent.Flags.FFlagMomentsCaptureEndIxpEnabled)

local FFlagCapturesInExpAttachScene3DSnapshot = require(parent.Flags.FFlagCapturesInExpAttachScene3DSnapshot)

local FFlagCapturesInExpLazyMomentsEligibility = require(parent.Flags.FFlagCapturesInExpLazyMomentsEligibility)

local defineFastFlag = game:DefineFastFlag("DebugAPPEXP4747B", false)

local function hideGui(p) -- 2 equivalent calls inferred from this helper
	if GuiService:GetGuiIsVisible(p) then
		GuiService:ToggleGuiIsVisibleForCaptures(p)
	end
end

local function showGui(p) -- 2 equivalent calls inferred from this helper
	if not GuiService:GetGuiIsVisible(p) then
		GuiService:ToggleGuiIsVisibleForCaptures(p)
	end
end

local function hidePlayerGui() -- 1 equivalent call inferred from this helper
	if GuiService:GetGuiIsVisible(Enum.GuiType.Custom) then
		GuiService:ToggleGuiIsVisibleForCaptures(Enum.GuiType.Custom)
	end
end

local function showPlayerGui() -- 1 equivalent call inferred from this helper
	if not GuiService:GetGuiIsVisible(Enum.GuiType.Custom) then
		GuiService:ToggleGuiIsVisibleForCaptures(Enum.GuiType.Custom)
	end
end

return function(p)
	return function(object)
		local flag = false
		local flag2 = false

		if FFlagBuildExperienceInGameCaptureToChat then
			local set = pendingCaptureToastAction.set
			local v

			if p then
				v = p.toastAction
			end

			set(v)
		end

		object:dispatch(ToastTriggered(CapturesToastType.None))
		local v

		if FFlagCapturesInExpLazyMomentsEligibility then
			v = captureGenerations.startScreenshot()

			if canCreateMoments() then
				object:dispatch(CheckMomentsEligibility(game.GameId))
			end
		end

		local overrideMouseIconBehavior = UserInputService.OverrideMouseIconBehavior
		UserInputService.OverrideMouseIconBehavior = Enum.OverrideMouseIconBehavior.ForceHide

		local screenshotHud = getScreenshotHud()

		if not defineFastFlag and (not screenshotHud or screenshotHud.HidePlayerGuiForCaptures) then
			hidePlayerGui() -- inferred equivalent call
			flag2 = true
		end

		local v2 = nil

		if not defineFastFlag then
			if not screenshotHud or screenshotHud.HideCoreGuiForCaptures then
				v2 = removeCoreUI()
				flag = true
			end

			hideGui(Enum.GuiType.CustomBillboards) -- inferred equivalent call
			hideGui(Enum.GuiType.PlayerNameplates) -- inferred equivalent call
		end

		object:dispatch(OverlayActivated())

		CaptureService:OnCaptureBegan()

		task.wait(0.1)

		local avatarAssets = getAvatarAssets()
		local userMetadata = getUserMetadata()
		local v3

		if FFlagCapturesInExpAttachScene3DSnapshot then
			v3 = saveSnapshotWithScreenshot.listen()
		end

		if next(avatarAssets) == nil and next(userMetadata) == nil then
			CaptureService:SaveScreenshotCapture()
		else
			if next(avatarAssets) == nil then
				avatarAssets = nil
			end

			if next(userMetadata) == nil then
				userMetadata = nil
			end

			CaptureService:SaveScreenshotCapture(HttpService:JSONEncode({
				avatarItems = avatarAssets,
				userMetadata = userMetadata
			}))
		end

		task.wait()

		object:dispatch(OverlayFlashActivated())

		if FFlagCapturesInExpAttachScene3DSnapshot and v3 ~= nil then
			task.wait()
			task.wait()

			local success, result = pcall(captureSnapshotTree2)

			if not success then
				warn("captureSnapshotTree failed with error:", result)
				result = nil
			end

			v3.attach(result)
		end

		task.wait(0.5)

		CaptureService:OnCaptureEnded()

		object:dispatch(OverlayFlashDeactivated())
		object:dispatch(OverlayDeactivated())

		UserInputService.OverrideMouseIconBehavior = overrideMouseIconBehavior

		if flag2 then
			showPlayerGui() -- inferred equivalent call
		end

		if flag then
			v2()
		end

		showGui(Enum.GuiType.CustomBillboards) -- inferred equivalent call
		showGui(Enum.GuiType.PlayerNameplates) -- inferred equivalent call

		ixpServiceWrapper:LogUserLayerExposure(FStringSocialCaptureTakenIXPLayer)

		if FFlagCapturesInExpLazyMomentsEligibility then
			if FFlagMomentsCaptureEndIxpEnabled then
				object:dispatch(LogCaptureEndExposureWhenEligible(v))
			end
		elseif
			FFlagMomentsCaptureEndIxpEnabled
			and isEligibleForMoments(object:getState()[Constants.RoduxKey].MomentsEligibility)
		then
			logCaptureEndLayerExposure()
		end
	end
end
