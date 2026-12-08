local Chrome = script:FindFirstAncestor("Chrome")

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Players = game:GetService("Players")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")

local React = require(CorePackages.Packages.React)
local Signals = require(CorePackages.Packages.Signals)
local SignalsReact = require(CorePackages.Packages.SignalsReact)

local Foundation = require(CorePackages.Packages.Foundation)

local VoiceChatServiceManager = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager)
local default = VoiceChatServiceManager.default
local VoiceIndicatorFunc = require(RobloxGui.Modules.VoiceChat.Components.VoiceIndicatorFunc)
local showVoiceRestrictionEndedSnackbar = require(RobloxGui.Modules.VoiceChat.Helpers.showVoiceRestrictionEndedSnackbar)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu
local FFlagProactiveVoiceRestrictionsUFR = SharedFlags.FFlagProactiveVoiceRestrictionsUFR
local FFlagReactiveVoiceRestrictionsUFR = SharedFlags.FFlagReactiveVoiceRestrictionsUFR
local FFlagMicIndicatorRequiresVoiceDevice = SharedFlags.FFlagMicIndicatorRequiresVoiceDevice
local VoiceAnalytics = require(RobloxGui.Modules.Settings.Analytics.VoiceAnalytics)
local GetFFlagEnableVoiceMuteAnalytics = require(RobloxGui.Modules.Flags.GetFFlagEnableVoiceMuteAnalytics)
local engineFeature = game:GetEngineFeature("AudioFocusManagement")
local defineFastFlag = game:DefineFastFlag("EnableChromeAudioFocusManagement", false)
local v = engineFeature and defineFastFlag

local defineFastFlag2 = game:DefineFastFlag("MicConsumerRegistry", false)

local Chrome2 = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = Chrome2.Enums.SideSheetOpenBehavior
local SideSheetPlacement = Chrome2.Enums.SideSheetPlacement

local Flags = require(Chrome.ChromeShared.Flags)
local FFlagTokenizeUnibarConstantsWithStyleProvider = Flags.FFlagTokenizeUnibarConstantsWithStyleProvider
local Service = require(Chrome.Service)
local ChromeUtils = require(Chrome.ChromeShared.Service.ChromeUtils)
local isVoiceChatSupported = require(Chrome.Integrations.isVoiceChatSupported)
local RedVoiceDot = require(Chrome.Integrations.RedVoiceDot)
local Chrome3 = require(CorePackages.Workspace.Packages.Chrome)
local UnibarStyle = Chrome3.UnibarStyle
local useIsPlaytestMode = require(Chrome.ChromeShared.Hooks.useIsPlaytestMode)

local SharedFlags2 = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnablePlaytestModeUnibar = SharedFlags2.FFlagEnablePlaytestModeUnibar
local MappedSignal = ChromeUtils.MappedSignal
local isActivated

if FFlagProactiveVoiceRestrictionsUFR then
	isActivated = ChromeUtils.ObservableValue.new(false)
else
	isActivated = MappedSignal.new(default.muteChanged.Event, function(): boolean
		return default.localMuted == false
	end)
end

local Constants = require(Chrome.ChromeShared.Unibar.Constants)

local Analytics = require(RobloxGui.Modules.SelfView.Analytics)
local v2 = Analytics.new()
local v3

if GetFFlagEnableVoiceMuteAnalytics() then
	v3 = VoiceAnalytics.new(RbxAnalyticsService, "Chrome.Integrations.ToggleMic")
else
	v3 = nil
end

local function handleRestrictedActivation(): boolean -- 3 equivalent calls inferred from this helper
	local voiceRestrictionState = default:GetVoiceRestrictionState(false)

	if voiceRestrictionState == "restricted" then
		default:ShowVoiceRestriction()
	elseif FFlagReactiveVoiceRestrictionsUFR and voiceRestrictionState == "hiddenUntilRejoin" then
		showVoiceRestrictionEndedSnackbar()
	end

	return voiceRestrictionState ~= "normal"
end

local function fn(_)
	if FFlagProactiveVoiceRestrictionsUFR and handleRestrictedActivation() then -- inferred equivalent call
		return
	end

	if defineFastFlag2 then
		local micManager = default:GetMicManager()

		if micManager and not micManager:HasConsumer("voice_chat") and micManager:GetConsumerCount() > 0 then
			micManager:SetMicActiveForAllConsumers(micManager.localMuted ~= false, "ChromeIntegrationsToggleMic")
			v2:setLastCtx("SelfView")
			return
		end
	end

	default:ToggleMic("ChromeIntegrationsToggleMic")
	v2:setLastCtx("SelfView")

	if v3 then
		v3:onToggleMuteSelf(not default.localMuted)
	end
end

local function fn2(_)
	if FFlagProactiveVoiceRestrictionsUFR and handleRestrictedActivation() then -- inferred equivalent call
		return
	end

	default:RejoinPreviousChannel()
end

local function fn3(_)
	if FFlagProactiveVoiceRestrictionsUFR and handleRestrictedActivation() then -- inferred equivalent call
		return
	end

	default:ShowVoiceChatLoadingMessage()
end

local FFlagChangeToggleMicText = require(Chrome.Flags.FFlagChangeToggleMicText)
local FFlagHideMicWhileJoinVoiceShown = SharedFlags.FFlagHideMicWhileJoinVoiceShown

local v4 = {
	id = "toggle_mic_mute",
	label = FFlagChangeToggleMicText and "CoreScripts.TopBar.Mic" or "CoreScripts.TopBar.ToggleMic",
	sideSheetPlacement = SideSheetPlacement.Unibar,
	sideSheetOpenBehavior = 0,
	activated = 0,
	isActivated = 0,
	components = 0
}
local sideSheetOpenBehavior

if FFlagKeepSideSheetOpenBesideMenu then
	sideSheetOpenBehavior = SideSheetOpenBehavior.CloseSheet
end

v4.sideSheetOpenBehavior = sideSheetOpenBehavior
v4.activated = fn
v4.isActivated = isActivated
v4.components = {
	Icon = function(_)
		local ICON_SIZE

		if FFlagTokenizeUnibarConstantsWithStyleProvider then
			ICON_SIZE = UnibarStyle.use().ICON_SIZE
		else
			ICON_SIZE = Constants.ICON_SIZE
		end

		local v5

		if FFlagEnablePlaytestModeUnibar then
			v5 = useIsPlaytestMode()
		end

		local iconStyle = FFlagEnablePlaytestModeUnibar and v5 and "MicDark" or "MicLight"
		local v6 = nil

		if defineFastFlag2 then
			local micManager = default:GetMicManager()
			local v7 = not (micManager and micManager:HasConsumer("voice_chat"))
				and micManager
				and micManager:GetConsumerCount() > 0
			local v8

			if micManager then
				v8 = micManager.localMuted
			end

			local state, setState = React.useState(v8 ~= false)
			local v9, v10 = React.useBinding(0)
			local _, setState2 = React.useState(0)
			React.useEffect(function()
				if not micManager then
					return
				end

				local eventConnection = micManager.muteChanged.Event:Connect(function(p)
					setState(p ~= false)
				end)
				local eventConnection2 = micManager.levelChanged.Event:Connect(function(p)
					v10(p)
				end)
				local eventConnection3 = micManager.hasConsumersChanged.Event:Connect(function()
					setState2(function(p)
						return p + 1
					end)
				end)
				return function()
					eventConnection:Disconnect()
					eventConnection2:Disconnect()
					eventConnection3:Disconnect()
				end
			end, { micManager })
			local v11 = state and "Muted" or "Unmuted"
			local image = v9:map(function(p)
				return default:GetIcon(v11 .. tostring(p), iconStyle)
			end)

			if v7 then
				local createElement = React.createElement
				local v12 = {
					Size = UDim2.new(0, ICON_SIZE, 0, ICON_SIZE),
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Image = 0
				}

				if state then
					image = default:GetIcon(v11, iconStyle)
				end

				v12.Image = image
				v6 = createElement("ImageLabel", v12)
			end
		end

		local v7 = not FFlagProactiveVoiceRestrictionsUFR and "normal" or SignalsReact.useSignalState(function(p)
			return default:GetVoiceRestrictionState(p)
		end)

		if FFlagProactiveVoiceRestrictionsUFR and v7 == "restricted" then
			return React.createElement(Foundation.Image, {
				Image = "icons/controls/microphoneMute",
				imageStyle = { Transparency = 0.5 },
				Size = UDim2.fromOffset(ICON_SIZE, ICON_SIZE)
			})
		end

		if FFlagReactiveVoiceRestrictionsUFR and v7 == "hiddenUntilRejoin" then
			return React.createElement("ImageLabel", {
				Size = UDim2.new(0, ICON_SIZE, 0, ICON_SIZE),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Image = default:GetIcon("Muted", iconStyle)
			})
		end

		if v6 then
			return v6
		end

		return React.createElement(
			"Frame",
			{
				Size = UDim2.new(0, ICON_SIZE, 0, ICON_SIZE),
				BackgroundTransparency = 1
			},
			{
				React.createElement(VoiceIndicatorFunc, {
					userId = tostring(Players.LocalPlayer.UserId),
					hideOnError = false,
					iconStyle = iconStyle,
					selectable = false,
					size = UDim2.new(0, ICON_SIZE, 0, ICON_SIZE),
					showConnectingShimmer = true
				}),
				(React.createElement(RedVoiceDot, { position = UDim2.new(1, -7, 1, -7) }))
			}
		)
	end
}
local v5 = Service:register(v4)

local function updateMicActivated(p: string)
	isActivated:set(p == "normal" and default.localMuted == false)
end

local function applyRestrictionState(): boolean -- 5 equivalent calls inferred from this helper
	if default:GetVoiceRestrictionState(false) == "normal" then
		return false
	end

	v5.activated = handleRestrictedActivation

	if FFlagReactiveVoiceRestrictionsUFR then
		v5.availability:pinned()
	else
		v5.availability:unavailable()
	end

	return true
end

local function observeMicPresentation()
	local effect = Signals.createEffect(function(p)
		isActivated:set(default:GetVoiceRestrictionState(p) == "normal" and default.localMuted == false)
		applyRestrictionState() -- inferred equivalent call
	end)

	local eventConnection = default.muteChanged.Event:Connect(function()
		isActivated:set(default:GetVoiceRestrictionState(false) == "normal" and default.localMuted == false)
	end)

	return function()
		effect()
		eventConnection:Disconnect()
	end
end

local function hasNonVoiceMicConsumer(): boolean -- 5 equivalent calls inferred from this helper
	local micManager = default:GetMicManager()

	if defineFastFlag2 and micManager then
		return (micManager:HasConsumer("voice_chat") and 1 or 0) < micManager:GetConsumerCount()
	end

	return false
end

local function pinVoiceMicWhenDeviceReady()
	if not default:HasLocalVoiceDevice() and not hasNonVoiceMicConsumer() then -- inferred equivalent call
		v5.availability:unavailable()

		return
	end

	v5.availability:pinned()
end

local function applyVoiceUIVisibility()
	if FFlagProactiveVoiceRestrictionsUFR and applyRestrictionState() then -- inferred equivalent call
		return
	end

	if FFlagMicIndicatorRequiresVoiceDevice and default.voiceUIVisible then
		if not default:HasLocalVoiceDevice() and not hasNonVoiceMicConsumer() then -- inferred equivalent call
			v5.availability:unavailable()

			return
		end

		v5.availability:pinned()
	elseif FFlagMicIndicatorRequiresVoiceDevice and hasNonVoiceMicConsumer() then -- inferred equivalent call
		v5.availability:pinned()
	elseif default.voiceUIVisible then
		v5.availability:pinned()
	else
		v5.availability:unavailable()
	end
end

local v6 = nil

local function isJoinVoiceShownWithoutVoiceChat(): boolean -- 2 equivalent calls inferred from this helper
	local micManager = default:GetMicManager()

	return v6 ~= nil
		and micManager ~= nil
		and v6.availability:get() ~= Service.AvailabilitySignal.Unavailable
		and not micManager:HasConsumer("voice_chat")
end

local function updateMicAvailabilityFromConsumers()
	if FFlagProactiveVoiceRestrictionsUFR and applyRestrictionState() then -- inferred equivalent call
		return
	end

	local micManager = default:GetMicManager()

	if FFlagHideMicWhileJoinVoiceShown and isJoinVoiceShownWithoutVoiceChat() then -- inferred equivalent call
		v5.availability:unavailable()
	elseif micManager and micManager:GetConsumerCount() > 0 then
		v5.availability:pinned()
	elseif not default.voiceUIVisible then
		v5.availability:unavailable()
	end
end

local function updateMicIndicatorReady() -- 3 equivalent calls inferred from this helper
	local micManager = default:GetMicManager()

	if micManager then
		micManager:SetMicIndicatorReady(micManager:GetConsumerCount() > 0 and not isJoinVoiceShownWithoutVoiceChat()) -- inferred equivalent call
	end
end

local function updateVoiceState(_, voiceChatState)
	if FFlagProactiveVoiceRestrictionsUFR and applyRestrictionState() then -- inferred equivalent call
		return
	end

	if voiceChatState ~= Enum.VoiceChatState.Ended then
		if v then
			applyVoiceUIVisibility()
		elseif FFlagMicIndicatorRequiresVoiceDevice then
			if default:HasLocalVoiceDevice() then
				v5.availability:pinned()
			elseif hasNonVoiceMicConsumer() then -- inferred equivalent call
				v5.availability:pinned()
			else
				v5.availability:unavailable()
			end
		else
			v5.availability:pinned()
		end
	elseif defineFastFlag2 then
		updateMicAvailabilityFromConsumers()
	else
		v5.availability:unavailable()
	end

	local v7 = voiceChatState == Enum.VoiceChatState.Failed
	local v8 = voiceChatState == Enum.VoiceChatState.Joining or voiceChatState == Enum.VoiceChatState.JoiningRetry

	if v7 then
		v5.activated = fn2
	elseif v8 then
		v5.activated = fn3
	else
		v5.activated = fn
	end
end

if isVoiceChatSupported() then
	if FFlagProactiveVoiceRestrictionsUFR then
		script.Destroying:Once(observeMicPresentation())
	end

	default:asyncInit():andThen(function()
		local service = default:getService()

		if not service then
			return
		end

		service.StateChanged:Connect(updateVoiceState)
		default:SetupParticipantListeners()

		if FFlagMicIndicatorRequiresVoiceDevice then
			default:SubscribeToLocalAudioDeviceChanges(function()
				updateVoiceState(nil, service.VoiceChatState)
			end)
		end

		if v then
			default.showVoiceUI.Event:Connect(applyVoiceUIVisibility)
			default.hideVoiceUI.Event:Connect(applyVoiceUIVisibility)
			applyVoiceUIVisibility()
		else
			if FFlagProactiveVoiceRestrictionsUFR and applyRestrictionState() then -- inferred equivalent call
				return
			end

			if not FFlagMicIndicatorRequiresVoiceDevice then
				v5.availability:pinned()

				return
			end

			if not default:HasLocalVoiceDevice() and not hasNonVoiceMicConsumer() then -- inferred equivalent call
				v5.availability:unavailable()
				return
			end

			v5.availability:pinned()
		end
	end):catch(function() end)
end

if not defineFastFlag2 then
	return v5
end

local micManager = default:GetMicManager()

if not (micManager and micManager.hasConsumersChanged) then
	return v5
end

micManager.hasConsumersChanged.Event:Connect(function()
	updateMicAvailabilityFromConsumers()

	if FFlagHideMicWhileJoinVoiceShown then
		updateMicIndicatorReady() -- inferred equivalent call
	else
		micManager:SetMicIndicatorReady(micManager:GetConsumerCount() > 0)
	end
end)

if FFlagHideMicWhileJoinVoiceShown then
	local JoinVoice = require(Chrome.Integrations.JoinVoice)
	v6 = JoinVoice
	JoinVoice.availability:connect(function()
		updateMicAvailabilityFromConsumers()
		updateMicIndicatorReady() -- inferred equivalent call
	end)
end

updateMicAvailabilityFromConsumers()

if FFlagHideMicWhileJoinVoiceShown then
	updateMicIndicatorReady() -- inferred equivalent call
else
	micManager:SetMicIndicatorReady(micManager:GetConsumerCount() > 0)
end

return v5
