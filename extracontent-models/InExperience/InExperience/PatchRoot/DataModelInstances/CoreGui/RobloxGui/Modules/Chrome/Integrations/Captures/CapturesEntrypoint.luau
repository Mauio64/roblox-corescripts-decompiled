local Chrome = script:FindFirstAncestor("Chrome")

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local StarterGui = game:GetService("StarterGui")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")

local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local CapturesApp = require(RobloxGui.Modules.Captures.CapturesApp)
local CapturesInExperience = require(CorePackages.Workspace.Packages.CapturesInExperience)
local CapturesPolicy = CapturesInExperience.CapturesPolicy
local Service = require(Chrome.Service)
local ChromeUtils = require(Chrome.ChromeShared.Service.ChromeUtils)
local CommonIcon = require(Chrome.Integrations.CommonIcon)
local MappedSignal = ChromeUtils.MappedSignal
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local FFlagUseUIOverlayForCloudPlay = SharedFlags.FFlagUseUIOverlayForCloudPlay
local FFlagAllowGrayUnsupportedFeatures = SharedFlags.FFlagAllowGrayUnsupportedFeatures
local InExperienceCloudPlay = require(CorePackages.Workspace.Packages.InExperienceCloudPlay)
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu

local Chrome2 = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = Chrome2.Enums.SideSheetOpenBehavior
local SideSheetPlacement = Chrome2.Enums.SideSheetPlacement

local Available = Service.AvailabilitySignal.Available
local initialAvailability

if StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.All) or StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Captures) then
	initialAvailability = Service.AvailabilitySignal.Available
else
	initialAvailability = Service.AvailabilitySignal.Unavailable
end

local v

if FFlagUseUIOverlayForCloudPlay and FFlagAllowGrayUnsupportedFeatures then
	v = InExperienceCloudPlay.getCloudClientService()
end

local v2 = not (v == nil) and v.IsCloudClient

local function showUnsupportedSnackbar()
	InExperienceCloudPlay.showUnsupportedFeatureSnackbar("Captures")
end

local isActivated = MappedSignal.new(CapturesApp.onIsActiveChanged, function()
	return CapturesApp.getIsActive()
end)

local v3 = {
	initialAvailability = initialAvailability,
	id = "camera_entrypoint",
	label = "Feature.SettingsHub.Label.Captures",
	sideSheetPlacement = SideSheetPlacement.BelowFold,
	sideSheetOpenBehavior = 0,
	activated = 0,
	disabledActivated = 0,
	isActivated = 0,
	isDisabled = 0,
	components = 0
}
local sideSheetOpenBehavior

if FFlagKeepSideSheetOpenBesideMenu then
	sideSheetOpenBehavior = SideSheetOpenBehavior.CloseSheet
end

v3.sideSheetOpenBehavior = sideSheetOpenBehavior
function v3.activated(_)
	CapturesApp.onToggleActivationFromChrome()
end

if not v2 then
	showUnsupportedSnackbar = nil
end

v3.disabledActivated = showUnsupportedSnackbar
v3.isActivated = isActivated
v3.isDisabled = v2 and true or nil
v3.components = {
	Icon = function(_)
		return CommonIcon("icons/controls/cameraOff", "icons/controls/cameraOn", isActivated)
	end
}
local v4 = Service:register(v3)

ChromeUtils.setCoreGuiAvailability(v4, Enum.CoreGuiType.Captures)

if FFlagEnableConsoleExpControls and not v2 then
	local v5 = CapturesPolicy.PolicyImplementation.read()
	local v6

	if v5 then
		v6 = CapturesPolicy.Mapper(v5).eligibleForCapturesFeature()
	else
		v6 = false
	end

	if not v6 then
		v4.availability:forceUnavailable()
	end
end

return v4
