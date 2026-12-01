local parent = script:FindFirstAncestor("GameCollections").Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization

local IconName = Foundation.Enums.IconName

local function usePersonalizedRecommendationsMenuItems(surfaceKey: string?)
	local v = useLocalization({
		label = "Feature.AccountSettings.Heading.Tab.PersonalizedRecommendations"
	})

	return React.useMemo(function()
		if surfaceKey == nil then
			return nil
		end

		return {
			{
				id = "personalizedRecommendations",
				icon = IconName.Gear,
				text = v.label,
				onActivated = function()
					local AccountSettingsEntryPoints = require(parent.AccountSettingsEntryPoints)
					AccountSettingsEntryPoints.openAccountSettings(
						AccountSettingsEntryPoints.Page.PersonalizedRecommendations,
						{ surfaceKey = surfaceKey }
					)
				end
			}
		}
	end, { surfaceKey, v.label })
end

return usePersonalizedRecommendationsMenuItems
