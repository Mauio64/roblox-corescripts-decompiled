local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local parent = PeopleReactView.Parent

local CoreScriptsCommon = require(parent.CoreScriptsCommon)
local React = require(parent.React)
local PeopleService = require(parent.PeopleService)
local SignalsReact = require(parent.SignalsReact)
local Signals = require(parent.Signals)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local SharedFlags = require(parent.SharedFlags)
local SwitchServer = require(parent.SwitchServer)

local fFlagEnablePeoplePageButtonOnMount = PeopleService.getService("Flags").FFlagEnablePeoplePageButtonOnMount
local FFlagShowSwitchServerButton = SharedFlags.FFlagShowSwitchServerButton
local FFlagHidePeoplePageInviteFriends = SharedFlags.FFlagHidePeoplePageInviteFriends
local FFlagAddInviteFriendsIntegration = SharedFlags.FFlagAddInviteFriendsIntegration
local FFlagPeopleTabUseSwitchServerModule = require(PeopleReactView.Flags.FFlagPeopleTabUseSwitchServerModule)
local FFlagGameInviteInExpJoinOrInviteLabel = require(parent.GameInvite.FFlagGameInviteInExpJoinOrInviteLabel)
local isSideSheetEnabled = require(parent.InExperienceSideSheetUtils.isSideSheetEnabled)
local isPlatformInviteUIEnabled = require(parent.GameInvite.isPlatformInviteUIEnabled)

local Constants = require(PeopleReactView.Constants)
local STANDARD_SERVER = CoreScriptsCommon.Constants.STANDARD_SERVER
local constants = SwitchServer.Constants

local useSignalBinding = SignalsReact.useSignalBinding
local useSignalState = SignalsReact.useSignalState

local GetSwitchServerStore = SwitchServer.GetSwitchServerStore
local SwitchServerTelemetry = SwitchServer.SwitchServerTelemetry

local v = false
local function sendSwitchServerButtonImpressionOnce()
	if not v then
		v = true
		SwitchServerTelemetry.sendSwitchServerButtonActions({ event_type = "impression" })
	end
end

local function useCoreButtonConfigs(flag: boolean, p)
	local v2

	if FFlagShowSwitchServerButton and not FFlagPeopleTabUseSwitchServerModule then
		v2 = React.useMemo(function()
			local signal, v3 = Signals.createSignal(nil)

			local getServerType = not RunService:IsStudio() and RobloxReplicatedStorage:WaitForChild("GetServerType", 2)

			if getServerType then
				local success, result = pcall(function()
					return getServerType:InvokeServer()
				end)

				if success then
					v3(result)
				end
			end

			return signal
		end, {})
	end

	local v3

	if FFlagShowSwitchServerButton and not FFlagPeopleTabUseSwitchServerModule then
		v3 = useSignalState(v2)
	else
		v3 = nil
	end

	local v4

	if FFlagShowSwitchServerButton and FFlagPeopleTabUseSwitchServerModule then
		v4 = useSignalState(GetSwitchServerStore(false).shouldEnableSwitchServer)
	else
		v4 = false
	end

	local v5 = {
		inviteFriends = Constants.PEOPLEPAGE.CORE_BUTTONS.LOCALIZED_STRINGS.INVITE_FRIENDS,
		joinOrInvite = 0,
		muteAll = 0,
		unmuteAll = 0,
		switchServer = 0,
		muteSelf = 0,
		unmuteSelf = 0
	}
	local joinOrInvite

	if FFlagGameInviteInExpJoinOrInviteLabel then
		joinOrInvite = Constants.PEOPLEPAGE.CORE_BUTTONS.LOCALIZED_STRINGS.JOIN_OR_INVITE
	end

	v5.joinOrInvite = joinOrInvite

	v5.muteAll = Constants.PEOPLEPAGE.CORE_BUTTONS.LOCALIZED_STRINGS.MUTE_ALL
	v5.unmuteAll = Constants.PEOPLEPAGE.CORE_BUTTONS.LOCALIZED_STRINGS.UNMUTE_ALL
	v5.switchServer = constants.BUTTON.LABEL
	v5.muteSelf = Constants.PEOPLEPAGE.CORE_BUTTONS.LOCALIZED_STRINGS.MUTE_SELF
	v5.unmuteSelf = Constants.PEOPLEPAGE.CORE_BUTTONS.LOCALIZED_STRINGS.UNMUTE_SELF
	local v6 = useLocalization(v5)

	local service = PeopleService.getService("PeopleVoiceChatStore")
	local service2 = PeopleService.getService("PeopleAnalyticsManager")
	local service3 = PeopleService.getService("SettingsHubService")

	local voiceChatServiceConnected = service.voiceChatServiceConnected
	local v7 = useSignalState(service.voiceUIVisible)
	local allPlayersMuted = service.allPlayersMuted
	local v8 = useSignalBinding(allPlayersMuted)
	local localMuted = service.localMuted
	local v9 = useSignalBinding(localMuted)

	local mapped = v8:map(function(p2)
		return p2 and v6.unmuteAll or v6.muteAll
	end)

	local mapped2 = v9:map(function(p2)
		local v10

		if p2 == nil then
			return v6.muteSelf
		end

		v10 = p2 and v6.unmuteSelf
		return v10 or v6.muteSelf
	end)

	return (React.useMemo(function()
		local v10 = {}

		if not (FFlagHidePeoplePageInviteFriends and FFlagAddInviteFriendsIntegration and isSideSheetEnabled) then
			local text

			if FFlagGameInviteInExpJoinOrInviteLabel and not isPlatformInviteUIEnabled() then
				text = v6.joinOrInvite
			else
				text = v6.inviteFriends
			end

			local v11 = {
				id = "inviteFriends",
				text = text,
				onIcon = Constants.PEOPLEPAGE.CORE_BUTTONS.ICON.INVITE_FRIENDS_NEW,
				isNewIcon = true,
				shouldShow = function()
					local v11 = not RunService:IsStudio()

					if v11 then
						if Players.LocalPlayer == nil then
							return false
						end

						return Players.LocalPlayer.UserId > 0
					end

					return v11
				end,
				onActivated = function()
					local hubRef = service3.hubRef()

					if hubRef then
						service2:trackGameInviteEntryPoint()

						hubRef:InviteToGame()
					end
				end,
				layoutOrder = 1
			}
			table.insert(v10, v11)
		end

		table.insert(v10, {
			id = "muteAll",
			text = mapped,
			onIcon = Constants.PEOPLEPAGE.CORE_BUTTONS.ICON.HEADPHONE_NEW,
			offIcon = Constants.PEOPLEPAGE.CORE_BUTTONS.ICON.HEADPHONE_MUTED_NEW,
			buttonState = allPlayersMuted,
			isNewIcon = true,
			shouldShow = function()
				return v7
			end,
			onActivated = function()
				service2:trackToggleMuteAll((v8:getValue()))

				service.toggleMuteAll()
			end,
			layoutOrder = 2
		})

		if FFlagShowSwitchServerButton and not isSideSheetEnabled then
			table.insert(v10, {
				id = "switchServer",
				text = v6.switchServer,
				onIcon = constants.BUTTON.ICON,
				isNewIcon = true,
				shouldShow = function()
					if FFlagPeopleTabUseSwitchServerModule then
						return v4
					end

					local v11 = game:GetEngineFeature("GameIdToExcludeAvailable")

					if v11 then
						if v3 == STANDARD_SERVER then
							return Players.MaxPlayers > 1
						end

						return false
					end

					return v11
				end,
				onActivated = p[Constants.PEOPLEPAGE.BUTTON_ACTIVATED_TABLE_KEYS.SWITCH_SERVER],
				layoutOrder = 3,
				onMount = fFlagEnablePeoplePageButtonOnMount and function()
					if not v then
						v = true
						SwitchServerTelemetry.sendSwitchServerButtonActions({
							event_type = "impression"
						})
					end
				end or nil
			})
		end

		table.insert(v10, {
			id = "muteSelf",
			text = mapped2,
			onIcon = Constants.PEOPLEPAGE.CORE_BUTTONS.ICON.MICROPHONE,
			offIcon = Constants.PEOPLEPAGE.CORE_BUTTONS.ICON.MICROPHONE_MUTED,
			animatedIcon = service.getMuteSelfIcon(),
			buttonState = localMuted,
			isNewIcon = false,
			shouldShow = function()
				return v7 and not flag
			end,
			onActivated = function()
				service2:trackToggleMuteSelf(v9:getValue() or false)

				service.toggleMuteSelf()
			end,
			layoutOrder = FFlagShowSwitchServerButton and 4 or 3
		})

		return v10
	end, { v7, voiceChatServiceConnected, v2 }))
end

return useCoreButtonConfigs
