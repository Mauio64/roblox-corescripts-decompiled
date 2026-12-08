local HttpService = game:GetService("HttpService")

local AppBlox = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/AppBlox")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/Foundation")
local FocusNavigationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/FocusNavigationUtils")
local InputHandlers = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/InputHandlers")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/React")
require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/ReactFocusNavigation")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/Localization").Hooks.useLocalization

local useFocusRoot = FocusNavigationUtils.useFocusRoot
local focusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local navigateBack = FocusNavigationUtils.FocusNavigationEventNameEnum.NavigateBack

local navigateBacks = {
	[Enum.KeyCode.ButtonB] = navigateBack,
	[Enum.KeyCode.Escape] = navigateBack
}

local function PersonalizedRecommendationsHeaderMenu()
	local label = useLocalization({
		label = "Feature.AccountSettings.Heading.Tab.PersonalizedRecommendations"
	}).label
	local v5 = React.useState(function()
		return `dev-store-see-all-personalized-recommendations-{HttpService:GenerateGUID(false)}`
	end)

	local v6 = React.useCallback(function()
		AppBlox.getOverflowMenuSignalStore().closeMenu(v5)
	end, { v5 })

	React.useEffect(function()
		return v6
	end, { v6 })

	local v7 = React.useMemo(function()
		return {
			[navigateBack] = {
				handler = InputHandlers.onRelease(function(object)
					v6()
					object:cancel()
				end)
			}
		}
	end, { v6 })

	local v8 = useFocusRoot({
		surfaceIdentifier = focusNavigableSurfaceIdentifierEnum.ContextualMenu,
		isAutoFocusRoot = true,
		shouldRestoreFocus = false,
		eventMap = navigateBacks,
		eventHandlers = v7
	})

	local v9 = React.useCallback(function(p2)
		if type(v8) == "function" then
			v8(p2)
		end
	end, { v8 })

	return React.createElement(AppBlox.OverflowMenu, {
		hasOverflowButton = true,
		shouldShowAnchor = true,
		menuKey = v5,
		setFocusRef = v9,
		menuItems = {
			{
				id = "personalizedRecommendations",
				icon = Foundation.Enums.IconName.Gear,
				text = label,
				onActivated = function()
					local AccountSettingsEntryPoints = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/AccountSettingsEntryPoints")
					AccountSettingsEntryPoints.openAccountSettings(AccountSettingsEntryPoints.Page.PersonalizedRecommendations, {
						surfaceKey = "ExperienceDetails_Store"
					})
				end
			}
		}
	})
end

return React.memo(PersonalizedRecommendationsHeaderMenu)
