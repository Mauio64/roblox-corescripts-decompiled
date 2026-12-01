local Chrome = script:FindFirstAncestor("Chrome")

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Service = require(Chrome.Service)
local ChromeUtils = require(Chrome.ChromeShared.Service.ChromeUtils)
local VideoCaptureService = game:GetService("VideoCaptureService")
local FaceAnimatorService = game:GetService("FaceAnimatorService")
local SocialService = game:GetService("SocialService")
local StarterGui = game:GetService("StarterGui")
local CommonIcon = require(Chrome.Integrations.CommonIcon)
local MappedSignal = ChromeUtils.MappedSignal

local CoreGui = game:GetService("CoreGui")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")

local TopBar = RobloxGui.Modules.TopBar
local Constants = require(TopBar.Constants)
local v = Constants.ApplyDisplayScale(Constants.TopBarHeight)

local selfieView = Chrome.Parent.SelfieView
local GetFFlagChromeSelfViewIgnoreCoreGui = require(Chrome.Flags.GetFFlagChromeSelfViewIgnoreCoreGui)

local Chrome2 = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = Chrome2.Enums.SideSheetOpenBehavior
local SideSheetPlacement = Chrome2.Enums.SideSheetPlacement

local Flags = require(Chrome.ChromeShared.Flags)
local FFlagTokenizeUnibarConstantsWithStyleProvider = Flags.FFlagTokenizeUnibarConstantsWithStyleProvider

local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local FFlagUseUIOverlayForCloudPlay = SharedFlags.FFlagUseUIOverlayForCloudPlay
local FFlagAllowGrayUnsupportedFeatures = SharedFlags.FFlagAllowGrayUnsupportedFeatures
local InExperienceCloudPlay = require(CorePackages.Workspace.Packages.InExperienceCloudPlay)
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu

local module = require(selfieView)
local FaceChatUtils = require(selfieView.Utils.FaceChatUtils)
local SizingUtils = require(selfieView.Utils.SizingUtils)
local SelfieViewPolicy = require(selfieView.Utils.SelfieViewPolicy)
local ChromeUtils2 = require(Chrome.ChromeShared.Service.ChromeUtils)
local AvailabilitySignalState = ChromeUtils2.AvailabilitySignalState
local WindowSizeSignal = require(Chrome.ChromeShared.Service.WindowSizeSignal)
local Chrome3 = require(CorePackages.Workspace.Packages.Chrome)
local UnibarStyle = Chrome3.UnibarStyle

local ViewportUtil = require(Chrome.ChromeShared.Service.ViewportUtil)
local size = SizingUtils.getSize(ViewportUtil.screenSize:get(), false)
local windowSize = WindowSizeSignal.new(size.X, size.Y)
local Constants2 = require(Chrome.ChromeShared.Unibar.Constants)

local Analytics = require(RobloxGui.Modules.SelfView.Analytics)
local v2 = Analytics.new()

local SELFIE_VIEW_ID = Constants2.SELFIE_VIEW_ID
local v3

if FFlagUseUIOverlayForCloudPlay and FFlagAllowGrayUnsupportedFeatures then
	v3 = InExperienceCloudPlay.getCloudClientService()
end

local v4

if v3 == nil then
	v4 = false
else
	v4 = v3.IsCloudClient
end

local function showUnsupportedSnackbar()
	InExperienceCloudPlay.showUnsupportedFeatureSnackbar("SelfView")
end

local isActivated = MappedSignal.new(Service:onIntegrationStatusChanged(), function()
	return Service:isWindowOpen(SELFIE_VIEW_ID)
end)

local connection = nil
local connection2 = nil

local v5 = {
	id = SELFIE_VIEW_ID,
	label = "CoreScripts.TopBar.SelfViewLabel",
	sideSheetPlacement = SideSheetPlacement.BelowFold,
	sideSheetOpenBehavior = 0,
	windowSize = 0,
	windowDefaultOpen = false,
	initialAvailability = 0,
	persistWindowState = 0,
	activated = 0,
	disabledActivated = 0,
	isActivated = 0,
	isDisabled = 0,
	draggable = true,
	cachePosition = true,
	components = 0
}
local sideSheetOpenBehavior

if FFlagKeepSideSheetOpenBesideMenu then
	sideSheetOpenBehavior = SideSheetOpenBehavior.CloseSheet
end

v5.sideSheetOpenBehavior = sideSheetOpenBehavior

v5.windowSize = windowSize

v5.initialAvailability = AvailabilitySignalState.Unavailable
v5.persistWindowState = not v4
function v5.activated()
	Service:toggleWindow(SELFIE_VIEW_ID)
end

if not v4 then
	showUnsupportedSnackbar = nil
end

v5.disabledActivated = showUnsupportedSnackbar
v5.isActivated = isActivated
v5.isDisabled = v4 and true or nil

v5.components = {
	Icon = function(_)
		local ICON_SIZE

		if FFlagTokenizeUnibarConstantsWithStyleProvider then
			ICON_SIZE = UnibarStyle.use().ICON_SIZE
		else
			ICON_SIZE = Constants2.ICON_SIZE
		end

		local createElement = React.createElement
		local v6 = {
			Size = UDim2.new(0, ICON_SIZE, 0, ICON_SIZE),
			BackgroundTransparency = 1
		}

		local v7 = { [1] = nil, (CommonIcon("icons/controls/selfieOff", "icons/controls/selfie", isActivated)) }
		local cameraStatusDot

		if module.useCameraOn() and not Service:isWindowOpen(SELFIE_VIEW_ID) then
			cameraStatusDot = React.createElement(module.CameraStatusDot, {
				Position = UDim2.fromScale(0.8, 0.7),
				ZIndex = 2
			})
		end

		v7.CameraStatusDot = cameraStatusDot
		return createElement("Frame", v6, v7, {})
	end,
	Window = function(_)
		local dragConnection = Service:dragConnection(SELFIE_VIEW_ID)
		return React.createElement(module.Window, {
			id = SELFIE_VIEW_ID,
			windowSize = windowSize,
			isDraggedOut = dragConnection ~= nil and dragConnection.connection ~= nil
		}, {})
	end
}
local v6 = Service:register(v5)

ViewportUtil.screenSize:connect(function(p)
	if not Service:isWindowOpen(SELFIE_VIEW_ID) then
		local size2 = SizingUtils.getSize(p, windowSize:getIsLarge())
		windowSize:requestSize(size2.X, size2.Y)
	end
end, true)

local function fn()
	local coreGuiEnabled = StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.SelfView)

	if GetFFlagChromeSelfViewIgnoreCoreGui() or coreGuiEnabled then
		if v4 then
			v6.availability:available()
			return
		end

		local permissions = FaceChatUtils.getPermissions()

		local placeCamEnabled = permissions.placeCamEnabled or permissions.placeMicEnabled
		local userCamEligible = permissions.userCamEligible or permissions.userMicEligible

		if placeCamEnabled and userCamEligible then
			v6.availability:available()
		else
			v6.availability:unavailable()
		end
	else
		if FaceChatUtils.isCameraOn() then
			FaceChatUtils.toggleVideoAnimation()
		end

		v6.availability:unavailable()
	end
end

if FFlagEnableConsoleExpControls and not v4 then
	local v7 = SelfieViewPolicy.PolicyImplementation.read()
	local v8

	if v7 then
		v8 = SelfieViewPolicy.Mapper(v7).eligibleForSelfieViewFeature()
	else
		v8 = false
	end

	if not v8 then
		v6.availability:forceUnavailable()
	end
end

local function fn2() -- 1 equivalent call inferred from this helper
	local permissions = FaceChatUtils.getPermissions()
	v2:reportExperienceSettings(true, permissions.placeCamEnabled, permissions.placeMicEnabled)
	v2:reportUserAccountSettings(permissions.userCamEnabled, permissions.userMicEnabled)
end

if game:GetEngineFeature("VideoCaptureService") then
	fn()
	VideoCaptureService.Started:Connect(fn)
	VideoCaptureService.Stopped:Connect(fn)
	VideoCaptureService.DevicesChanged:Connect(fn)
	FaceAnimatorService:GetPropertyChangedSignal("VideoAnimationEnabled"):Connect(fn)
	FaceAnimatorService:GetPropertyChangedSignal("AudioAnimationEnabled"):Connect(fn)
	fn2() -- inferred equivalent call
end

StarterGui.CoreGuiChangedSignal:Connect(fn)

if not game:GetEngineFeature("EnableSelfViewToggleApi") then
	return v6
end

if connection then
	connection:Disconnect()
end

if connection2 then
	connection2:Disconnect()
end

SocialService.SelfViewVisible:Connect(function(p)
	if v4 then
		return
	end

	local v7 = Constants.ApplyDisplayScale(Constants.ScreenSideOffset)

	if not Service:isWindowOpen(SELFIE_VIEW_ID) then
		local v8 = windowSize:get()
		local v9 = ViewportUtil.screenSize:get()
		local udim = nil

		if p == Enum.SelfViewPosition.TopLeft then
			udim = UDim2.fromOffset(v7, Constants2.WINDOW_DEFAULT_PADDING)
		elseif p == Enum.SelfViewPosition.TopRight then
			udim = UDim2.fromOffset(v9.X - (v8.X.Offset + v7), Constants2.WINDOW_DEFAULT_PADDING)
		elseif p == Enum.SelfViewPosition.BottomLeft then
			udim = UDim2.fromOffset(v7, v9.Y - (v + v8.Y.Offset + Constants2.WINDOW_DEFAULT_PADDING))
		elseif p == Enum.SelfViewPosition.BottomRight then
			udim = UDim2.fromOffset(
				v9.X - (v8.X.Offset + v7),
				v9.Y - (v + v8.Y.Offset + Constants2.WINDOW_DEFAULT_PADDING)
			)
		end

		Service:toggleWindow(SELFIE_VIEW_ID)

		if udim then
			Service:updateWindowPosition(SELFIE_VIEW_ID, udim)
		end
	end
end)
SocialService.SelfViewHidden:Connect(function()
	if Service:isWindowOpen(SELFIE_VIEW_ID) then
		Service:toggleWindow(SELFIE_VIEW_ID)
	end
end)

return v6
