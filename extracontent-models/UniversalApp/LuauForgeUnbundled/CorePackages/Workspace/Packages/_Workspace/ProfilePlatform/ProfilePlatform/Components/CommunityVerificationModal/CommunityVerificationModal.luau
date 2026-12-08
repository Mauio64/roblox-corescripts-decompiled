local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/React")

local Enums = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Common/Enums")
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RobloxAppEnums").AppPage
local UIBlox = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/UIBlox")
local interactiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local buttonType = UIBlox.App.Button.Enum.ButtonType
local useStyle = UIBlox.Core.Style.useStyle
local styledTextLabel = UIBlox.App.Text.StyledTextLabel
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/Localization").Hooks.useLocalization
local RobloxAppNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RobloxAppNavigation")
local useNavigationProps = RobloxAppNavigation.useNavigationProps
local useScreenSize = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RobloxAppHooks").useScreenSize
local urlBuilder = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/UrlBuilder").UrlBuilder
local TextKeys = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Common/TextKeys")
local useDispatch = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RoactUtils").Hooks.RoactRodux.useDispatch
local navigateDown = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/NavigationRodux").Thunks.NavigateDown
local fFlagSignalsNavP3Dispatch = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagSignalsNavP3Dispatch
local navigationCommands = if fFlagSignalsNavP3Dispatch then RobloxAppNavigation.NavigationCommands else nil
local useNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/Navigation").useNavigation
local getProfilePlatform = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Networking/getProfilePlatform")
local useProfileWrapperContext = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Contexts/useProfileWrapperContext")
local getAvailableCommunityComponents = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Hooks/getAvailableCommunityComponents")
local fFlagEnableGroupHeader = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagEnableGroupHeader

return function(p2)
	local v5 = useStyle()
	local v6 = useDispatch()
	local v7 = useNavigation()
	local profileType, profileId

	if fFlagEnableGroupHeader then
		profileType = nil
		profileId = nil
	else
		local v8 = useProfileWrapperContext()
		profileType = v8.profileType
		profileId = v8.profileId
	end

	local v8 = useScreenSize()

	local onClose = if fFlagEnableGroupHeader then p2.onClose else nil

	local v9 = useLocalization({
		continue = TextKeys.Continue,
		cancel = TextKeys.Cancel,
		verificationRequired = TextKeys.VerificationRequired,
		contentTextHigh = TextKeys.ContentTextHigh,
		contentTextMedium = TextKeys.ContentTextMedium,
		contentTextLow = TextKeys.ContentTextLow
	})
	local v10

	if fFlagEnableGroupHeader then
		v10 = { disabledReason = p2.disabledReason }
	else
		v10 = useNavigationProps(function(p3, p4)
			return { disabledReason = p4.disabledReason }
		end)
	end

	local v11 = React.useCallback(function()
		local v12 = {
			name = appPage.GenericWebPage,
			detail = urlBuilder.static.settings.account(),
			extraProps = {
				title = v9.verificationRequired,
				onClose = function()
					v7.goBack()

					if fFlagEnableGroupHeader then
						if onClose then
							onClose()
						end
					else
						v6(getProfilePlatform.API({
							profileType = profileType,
							profileId = profileId,
							components = getAvailableCommunityComponents(),
							includeComponentOrdering = true
						}))
					end
				end
			}
		}

		if fFlagSignalsNavP3Dispatch then
			navigationCommands.down(navigationCommands.fromLegacyPage(v12))
		else
			v6(navigateDown(v12))
		end
	end, { v6, v9, v7, onClose })

	local v12 = React.useCallback(function()
		v7.goBack()
	end, { v7 })

	local v13 = {
		[Enums.DisabledReasons.InsufficientVerificationLevelHigh] = v9.contentTextHigh,
		[Enums.DisabledReasons.InsufficientVerificationLevelMedium] = v9.contentTextMedium,
		[Enums.DisabledReasons.InsufficientVerificationLevelLow] = v9.contentTextLow
	}

	return React.createElement(interactiveAlert, {
		title = v9.verificationRequired,
		screenSize = v8,
		middleContent = function()
			return React.createElement(
				"Frame",
				{ BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.XY },
				{
					Content = React.createElement(styledTextLabel, {
						layoutOrder = 1,
						text = v13[v10.disabledReason],
						fontStyle = v5.Font.Body,
						colorStyle = v5.Theme.TextDefault,
						size = UDim2.fromScale(1, 0),
						automaticSize = Enum.AutomaticSize.Y,
						fluidSizing = false
					})
				}
			)
		end,
		buttonStackInfo = {
			buttons = {
				{
					buttonType = buttonType.Secondary,
					props = { onActivated = v12, text = v9.cancel }
				},
				{
					buttonType = buttonType.PrimarySystem,
					props = { onActivated = v11, text = v9.continue }
				}
			},
			forcedFillDirection = Enum.FillDirection.Horizontal
		}
	})
end
