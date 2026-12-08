local HttpService = game:GetService("HttpService")

local parent = script:FindFirstAncestor("ExperienceStoreServerDrivenUi").Parent

local AppBlox = require(parent.AppBlox)
local Foundation = require(parent.Foundation)
local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local InputHandlers = require(parent.InputHandlers)
local React = require(parent.React)
require(parent.ReactFocusNavigation)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization

local useFocusRoot = FocusNavigationUtils.useFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local NavigateBack = FocusNavigationUtils.FocusNavigationEventNameEnum.NavigateBack

local navigateBacks = {
	[Enum.KeyCode.ButtonB] = NavigateBack,
	[Enum.KeyCode.Escape] = NavigateBack
}

local function PersonalizedRecommendationsHeaderMenu()
	local label = useLocalization({
		label = "Feature.AccountSettings.Heading.Tab.PersonalizedRecommendations"
	}).label
	local menuKey = React.useState(function()
		return `dev-store-see-all-personalized-recommendations-{HttpService:GenerateGUID(false)}`
	end)

	local v = React.useCallback(function()
		AppBlox.getOverflowMenuSignalStore().closeMenu(menuKey)
	end, { menuKey })

	React.useEffect(function()
		return v
	end, { v })

	local eventHandlers = React.useMemo(function()
		return {
			[NavigateBack] = {
				handler = InputHandlers.onRelease(function(object)
					v()
					object:cancel()
				end)
			}
		}
	end, { v })

	local v2 = useFocusRoot({
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
		isAutoFocusRoot = true,
		shouldRestoreFocus = false,
		eventMap = navigateBacks,
		eventHandlers = eventHandlers
	})

	local setFocusRef = React.useCallback(function(p)
		if type(v2) == "function" then
			v2(p)
		end
	end, { v2 })

	return React.createElement(AppBlox.OverflowMenu, {
		hasOverflowButton = true,
		shouldShowAnchor = true,
		menuKey = menuKey,
		setFocusRef = setFocusRef,
		menuItems = {
			{
				id = "personalizedRecommendations",
				icon = Foundation.Enums.IconName.Gear,
				text = label,
				onActivated = function()
					local AccountSettingsEntryPoints = require(parent.AccountSettingsEntryPoints)
					AccountSettingsEntryPoints.openAccountSettings(
						AccountSettingsEntryPoints.Page.PersonalizedRecommendations,
						{ surfaceKey = "ExperienceDetails_Store" }
					)
				end
			}
		}
	})
end

return React.memo(PersonalizedRecommendationsHeaderMenu)
