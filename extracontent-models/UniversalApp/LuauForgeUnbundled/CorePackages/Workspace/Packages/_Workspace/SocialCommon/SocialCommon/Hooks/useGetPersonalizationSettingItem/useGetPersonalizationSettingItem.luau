local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCommon/React")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCommon/Localization").Hooks.useLocalization
local useAppPolicy = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCommon/UniversalAppPolicy").useAppPolicy

local iconName = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCommon/Foundation").Enums.IconName

local SocialPersonalizationSurfaceKeys = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCommon/SocialCommon/Enums/SocialPersonalizationSurfaceKeys")

local gear = iconName.Gear

local v5 = {
	[SocialPersonalizationSurfaceKeys.Friends_AddFriends_PeopleYouMayKnow] = function(p2)
		return p2.getShowInContextPersonalizedRecommendationsFriendsAddFriendsPeopleYouMayKnow()
	end,
	[SocialPersonalizationSurfaceKeys.Home_PeopleYouMayKnow] = function(p2)
		return p2.getShowInContextPersonalizedRecommendationsHomePeopleYouMayKnow()
	end,
	[SocialPersonalizationSurfaceKeys.Friends_AddFriends_Search] = function(p2)
		return p2.getShowInContextPersonalizedRecommendationsFriendsAddFriendsSearch()
	end,
	[SocialPersonalizationSurfaceKeys.Search_Omnisearch_People] = function(p2)
		return p2.getShowInContextPersonalizedRecommendationsSearchOmnisearchPeople()
	end
}

local function useGetPersonalizationSettingItem(p2)
	local surfaceKey = p2.surfaceKey
	local openPersonalizationSettings = p2.openPersonalizationSettings

	local v6 = useAppPolicy(function(p3)
		if not p3.getShowInContextPersonalizedRecommendationsSettings() then
			return false
		end

		local v7 = v5[surfaceKey]

		if v7 then
			return (v7(p3))
		end

		return false
	end)

	local personalizationSettingsLabel = useLocalization({
		personalizationSettingsLabel = "Feature.AccountSettings.Heading.Tab.PersonalizedRecommendations"
	}).personalizationSettingsLabel

	return React.useMemo(function()
		if v6 then
			return {
				id = "personalizationSettings",
				icon = gear,
				text = personalizationSettingsLabel,
				onActivated = function()
					openPersonalizationSettings(surfaceKey)
				end
			}
		end

		return nil
	end, { v6, personalizationSettingsLabel, surfaceKey, openPersonalizationSettings })
end

return useGetPersonalizationSettingItem
