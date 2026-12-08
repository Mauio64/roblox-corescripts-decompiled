local SocialCommon = script:FindFirstAncestor("SocialCommon")
local parent = SocialCommon.Parent

local React = require(parent.React)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local UniversalAppPolicy = require(parent.UniversalAppPolicy)
local useAppPolicy = UniversalAppPolicy.useAppPolicy

local Foundation = require(parent.Foundation)
local IconName = Foundation.Enums.IconName

local SocialPersonalizationSurfaceKeys = require(SocialCommon.Enums.SocialPersonalizationSurfaceKeys)

local Gear = IconName.Gear

local v = {
	[SocialPersonalizationSurfaceKeys.Friends_AddFriends_PeopleYouMayKnow] = function(p)
		return p.getShowInContextPersonalizedRecommendationsFriendsAddFriendsPeopleYouMayKnow()
	end,
	[SocialPersonalizationSurfaceKeys.Home_PeopleYouMayKnow] = function(p)
		return p.getShowInContextPersonalizedRecommendationsHomePeopleYouMayKnow()
	end,
	[SocialPersonalizationSurfaceKeys.Friends_AddFriends_Search] = function(p)
		return p.getShowInContextPersonalizedRecommendationsFriendsAddFriendsSearch()
	end,
	[SocialPersonalizationSurfaceKeys.Search_Omnisearch_People] = function(p)
		return p.getShowInContextPersonalizedRecommendationsSearchOmnisearchPeople()
	end
}

local function useGetPersonalizationSettingItem(p)
	local surfaceKey = p.surfaceKey
	local openPersonalizationSettings = p.openPersonalizationSettings

	local v2 = useAppPolicy(function(p2)
		if not p2.getShowInContextPersonalizedRecommendationsSettings() then
			return false
		end

		local v2 = v[surfaceKey]

		if v2 then
			return (v2(p2))
		end

		return false
	end)

	local personalizationSettingsLabel = useLocalization({
		personalizationSettingsLabel = "Feature.AccountSettings.Heading.Tab.PersonalizedRecommendations"
	}).personalizationSettingsLabel

	return React.useMemo(function()
		if v2 then
			return {
				id = "personalizationSettings",
				icon = Gear,
				text = personalizationSettingsLabel,
				onActivated = function()
					openPersonalizationSettings(surfaceKey)
				end
			}
		end

		return nil
	end, { v2, personalizationSettingsLabel, surfaceKey, openPersonalizationSettings })
end

return useGetPersonalizationSettingItem
