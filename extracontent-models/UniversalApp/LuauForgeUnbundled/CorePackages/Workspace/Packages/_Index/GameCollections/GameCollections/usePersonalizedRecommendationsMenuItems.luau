local React = require("@game/CorePackages/Workspace/Packages/_Workspace/GameCollections/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/GameCollections/Foundation")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/GameCollections/Localization").Hooks.useLocalization

local iconName = Foundation.Enums.IconName

local function usePersonalizedRecommendationsMenuItems(p2)
	local v5 = useLocalization({
		label = "Feature.AccountSettings.Heading.Tab.PersonalizedRecommendations"
	})

	return React.useMemo(function()
		if p2 == nil then
			return nil
		end

		return {
			{
				id = "personalizedRecommendations",
				icon = iconName.Gear,
				text = v5.label,
				onActivated = function()
					local AccountSettingsEntryPoints = require("@game/CorePackages/Workspace/Packages/_Workspace/GameCollections/AccountSettingsEntryPoints")
					AccountSettingsEntryPoints.openAccountSettings(AccountSettingsEntryPoints.Page.PersonalizedRecommendations, {
						surfaceKey = p2
					})
				end
			}
		}
	end, { p2, v5.label })
end

return usePersonalizedRecommendationsMenuItems
