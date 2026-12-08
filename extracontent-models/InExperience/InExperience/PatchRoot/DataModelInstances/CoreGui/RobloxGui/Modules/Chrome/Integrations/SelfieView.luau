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
local topBarHeight = Constants.ApplyDisplayScale(Constants.TopBarHeight)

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

local FFlagSelfieViewUseExtractedModules = require(RobloxGui.Modules.Flags.FFlagSelfieViewUseExtractedModules)
local getSelfieViewAvailability = require(selfieView.Utils.getSelfieViewAvailability)
local getSelfViewCornerPosition = require(selfieView.Utils.getSelfViewCornerPosition)

local Analytics = require(RobloxGui.Modules.SelfView.Analytics)
local v = Analytics.new()

local SELFIE_VIEW_ID = Constants2.SELFIE_VIEW_ID
local v2

if FFlagUseUIOverlayForCloudPlay and FFlagAllowGrayUnsupportedFeatures then
	v2 = InExperienceCloudPlay.getCloudClientService()
end

local isUnsupportedInCloudPlay

if v2 == nil then
	isUnsupportedInCloudPlay = false
else
	isUnsupportedInCloudPlay = v2.IsCloudClient
end

local function showUnsupportedSnackbar()
	InExperienceCloudPlay.showUnsupportedFeatureSnackbar("SelfView")
end

local isActivated = MappedSignal.new(Service:onIntegrationStatusChanged(), function()
	return Service:isWindowOpen(SELFIE_VIEW_ID)
end)

local connection = nil
local connection2 = nil

local v3 = {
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

v3.sideSheetOpenBehavior = sideSheetOpenBehavior

v3.windowSize = windowSize

v3.initialAvailability = AvailabilitySignalState.Unavailable
v3.persistWindowState = not isUnsupportedInCloudPlay
function v3.activated()
	Service:toggleWindow(SELFIE_VIEW_ID)
end

if not isUnsupportedInCloudPlay then
	showUnsupportedSnackbar = nil
end

v3.disabledActivated = showUnsupportedSnackbar
v3.isActivated = isActivated
v3.isDisabled = isUnsupportedInCloudPlay and true or nil

v3.components = {
	Icon = function(_)
		local ICON_SIZE

		if FFlagTokenizeUnibarConstantsWithStyleProvider then
			ICON_SIZE = UnibarStyle.use().ICON_SIZE
		else
			ICON_SIZE = Constants2.ICON_SIZE
		end

		local createElement = React.createElement
		local v4 = {
			Size = UDim2.new(0, ICON_SIZE, 0, ICON_SIZE),
			BackgroundTransparency = 1
		}

		local v5 = { [1] = nil, (CommonIcon("icons/controls/selfieOff", "icons/controls/selfie", isActivated)) }
		local cameraStatusDot

		if module.useCameraOn() and not Service:isWindowOpen(SELFIE_VIEW_ID) then
			cameraStatusDot = React.createElement(module.CameraStatusDot, {
				Position = UDim2.fromScale(0.8, 0.7),
				ZIndex = 2
			})
		end

		v5.CameraStatusDot = cameraStatusDot
		return createElement("Frame", v4, v5, {})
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
local v4 = Service:register(v3)

ViewportUtil.screenSize:connect(function(p)
	if not Service:isWindowOpen(SELFIE_VIEW_ID) then
		local size2 = SizingUtils.getSize(p, windowSize:getIsLarge())
		windowSize:requestSize(size2.X, size2.Y)
	end
end, true)

local function fn()
	local coreGuiEnabled = StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.SelfView)

	if FFlagSelfieViewUseExtractedModules then
		local ignoreCoreGui = GetFFlagChromeSelfViewIgnoreCoreGui()

		if not ignoreCoreGui and not coreGuiEnabled and FaceChatUtils.isCameraOn() then
			FaceChatUtils.toggleVideoAnimation()
		end

		local v5 = {
			coreGuiEnabled = coreGuiEnabled,
			ignoreCoreGui = ignoreCoreGui,
			isUnsupportedInCloudPlay = isUnsupportedInCloudPlay,
			permissions = 0
		}
		local permissions

		if (ignoreCoreGui or coreGuiEnabled) and not isUnsupportedInCloudPlay then
			permissions = FaceChatUtils.getPermissions()
		end

		v5.permissions = permissions

		if getSelfieViewAvailability(v5) == "available" then
			v4.availability:available()
		else
			v4.availability:unavailable()
		end
	elseif GetFFlagChromeSelfViewIgnoreCoreGui() or coreGuiEnabled then
		if isUnsupportedInCloudPlay then
			v4.availability:available()
			return
		end

		local permissions = FaceChatUtils.getPermissions()

		local placeCamEnabled = permissions.placeCamEnabled or permissions.placeMicEnabled
		local userCamEligible = permissions.userCamEligible or permissions.userMicEligible

		if placeCamEnabled and userCamEligible then
			v4.availability:available()
		else
			v4.availability:unavailable()
		end
	else
		if FaceChatUtils.isCameraOn() then
			FaceChatUtils.toggleVideoAnimation()
		end

		v4.availability:unavailable()
	end
end

if FFlagEnableConsoleExpControls and not isUnsupportedInCloudPlay then
	local v5 = SelfieViewPolicy.PolicyImplementation.read()
	local v6

	if v5 then
		v6 = SelfieViewPolicy.Mapper(v5).eligibleForSelfieViewFeature()
	else
		v6 = false
	end

	if not v6 then
		v4.availability:forceUnavailable()
	end
end

local function fn2() -- 1 equivalent call inferred from this helper
	local permissions = FaceChatUtils.getPermissions()
	v:reportExperienceSettings(true, permissions.placeCamEnabled, permissions.placeMicEnabled)
	v:reportUserAccountSettings(permissions.userCamEnabled, permissions.userMicEnabled)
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
	return v4
end

if connection then
	connection:Disconnect()
end

if connection2 then
	connection2:Disconnect()
end

SocialService.SelfViewVisible:Connect(function(p)
	if isUnsupportedInCloudPlay then
		return
	end

	local screenSideOffset = Constants.ApplyDisplayScale(Constants.ScreenSideOffset)

	if not Service:isWindowOpen(SELFIE_VIEW_ID) then
		local windowSize2 = windowSize:get()
		local screenSize = ViewportUtil.screenSize:get()
		local v5 = nil

		if FFlagSelfieViewUseExtractedModules then
			v5 = getSelfViewCornerPosition(p, {
				screenSize = screenSize,
				windowSize = windowSize2,
				topBarHeight = topBarHeight,
				screenSideOffset = screenSideOffset,
				windowPadding = Constants2.WINDOW_DEFAULT_PADDING
			})
		elseif p == Enum.SelfViewPosition.TopLeft then
			v5 = UDim2.fromOffset(screenSideOffset, Constants2.WINDOW_DEFAULT_PADDING)
		elseif p == Enum.SelfViewPosition.TopRight then
			v5 = UDim2.fromOffset(
				screenSize.X - (windowSize2.X.Offset + screenSideOffset),
				Constants2.WINDOW_DEFAULT_PADDING
			)
		elseif p == Enum.SelfViewPosition.BottomLeft then
			v5 = UDim2.fromOffset(
				screenSideOffset,
				screenSize.Y - (topBarHeight + windowSize2.Y.Offset + Constants2.WINDOW_DEFAULT_PADDING)
			)
		elseif p == Enum.SelfViewPosition.BottomRight then
			v5 = UDim2.fromOffset(
				screenSize.X - (windowSize2.X.Offset + screenSideOffset),
				screenSize.Y - (topBarHeight + windowSize2.Y.Offset + Constants2.WINDOW_DEFAULT_PADDING)
			)
		end

		Service:toggleWindow(SELFIE_VIEW_ID)

		if v5 then
			Service:updateWindowPosition(SELFIE_VIEW_ID, v5)
		end
	end
end)
SocialService.SelfViewHidden:Connect(function()
	if Service:isWindowOpen(SELFIE_VIEW_ID) then
		Service:toggleWindow(SELFIE_VIEW_ID)
	end
end)

return v4
