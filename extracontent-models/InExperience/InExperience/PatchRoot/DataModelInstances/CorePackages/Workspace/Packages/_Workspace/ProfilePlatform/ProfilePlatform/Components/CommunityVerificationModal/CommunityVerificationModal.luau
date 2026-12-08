local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local parent = ProfilePlatform.Parent
local React = require(parent.React)

local Enums = require(ProfilePlatform.Common.Enums)
local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local UIBlox = require(parent.UIBlox)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local useStyle = UIBlox.Core.Style.useStyle
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local RobloxAppNavigation = require(parent.RobloxAppNavigation)
local useNavigationProps = RobloxAppNavigation.useNavigationProps
local RobloxAppHooks = require(parent.RobloxAppHooks)
local useScreenSize = RobloxAppHooks.useScreenSize
local UrlBuilder = require(parent.UrlBuilder)
local urlBuilder = UrlBuilder.UrlBuilder
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local RoactUtils = require(parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local NavigationRodux = require(parent.NavigationRodux)
local NavigateDown = NavigationRodux.Thunks.NavigateDown
local SharedFlags = require(parent.SharedFlags)
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local navigationCommands

if FFlagSignalsNavP3Dispatch then
	navigationCommands = RobloxAppNavigation.NavigationCommands
else
	navigationCommands = nil
end

local Navigation = require(parent.Navigation)
local useNavigation = Navigation.useNavigation
local getProfilePlatform = require(ProfilePlatform.Networking.getProfilePlatform)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local getAvailableCommunityComponents = require(ProfilePlatform.Hooks.getAvailableCommunityComponents)
local SharedFlags2 = require(parent.SharedFlags)
local FFlagEnableGroupHeader = SharedFlags2.FFlagEnableGroupHeader

return function(p)
	local v = useStyle()
	local v2 = useDispatch()
	local v3 = useNavigation()
	local profileType, profileId

	if FFlagEnableGroupHeader then
		profileType = nil
		profileId = nil
	else
		local v4 = useProfileWrapperContext()
		profileType = v4.profileType
		profileId = v4.profileId
	end

	local screenSize = useScreenSize()
	local onClose

	if FFlagEnableGroupHeader then
		onClose = p.onClose
	else
		onClose = nil
	end

	local v4 = useLocalization({
		continue = TextKeys.Continue,
		cancel = TextKeys.Cancel,
		verificationRequired = TextKeys.VerificationRequired,
		contentTextHigh = TextKeys.ContentTextHigh,
		contentTextMedium = TextKeys.ContentTextMedium,
		contentTextLow = TextKeys.ContentTextLow
	})
	local v5

	if FFlagEnableGroupHeader then
		v5 = { disabledReason = p.disabledReason }
	else
		v5 = useNavigationProps(function(_, p2)
			return { disabledReason = p2.disabledReason }
		end)
	end

	local onActivated = React.useCallback(function()
		local v6 = {
			name = AppPage.GenericWebPage,
			detail = urlBuilder.static.settings.account(),
			extraProps = {
				title = v4.verificationRequired,
				onClose = function()
					v3.goBack()

					if FFlagEnableGroupHeader then
						if onClose then
							onClose()
						end
					else
						v2(getProfilePlatform.API({
							profileType = profileType,
							profileId = profileId,
							components = getAvailableCommunityComponents(),
							includeComponentOrdering = true
						}))
					end
				end
			}
		}

		if FFlagSignalsNavP3Dispatch then
			navigationCommands.down(navigationCommands.fromLegacyPage(v6))
		else
			v2(NavigateDown(v6))
		end
	end, { v2, v4, v3, onClose })

	local onActivated2 = React.useCallback(function()
		v3.goBack()
	end, { v3 })

	local v6 = {
		[Enums.DisabledReasons.InsufficientVerificationLevelHigh] = v4.contentTextHigh,
		[Enums.DisabledReasons.InsufficientVerificationLevelMedium] = v4.contentTextMedium,
		[Enums.DisabledReasons.InsufficientVerificationLevelLow] = v4.contentTextLow
	}

	return React.createElement(InteractiveAlert, {
		title = v4.verificationRequired,
		screenSize = screenSize,
		middleContent = function()
			return React.createElement("Frame", {
				BackgroundTransparency = 1,
				AutomaticSize = Enum.AutomaticSize.XY
			}, {
				Content = React.createElement(StyledTextLabel, {
					layoutOrder = 1,
					text = v6[v5.disabledReason],
					fontStyle = v.Font.Body,
					colorStyle = v.Theme.TextDefault,
					size = UDim2.fromScale(1, 0),
					automaticSize = Enum.AutomaticSize.Y,
					fluidSizing = false
				})
			})
		end,
		buttonStackInfo = {
			buttons = {
				{
					buttonType = ButtonType.Secondary,
					props = { onActivated = onActivated2, text = v4.cancel }
				},
				{
					buttonType = ButtonType.PrimarySystem,
					props = { onActivated = onActivated, text = v4.continue }
				}
			},
			forcedFillDirection = Enum.FillDirection.Horizontal
		}
	})
end
