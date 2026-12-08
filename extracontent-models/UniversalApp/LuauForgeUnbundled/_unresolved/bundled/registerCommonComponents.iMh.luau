local module = require("@luauforge/bundled/iMi")

local function registerCommonComponents()
	require("@luauforge/bundled/iMj").registerSharedUiComponents()
	require("@luauforge/bundled/iMk").registerDiscoveryUiComponents()
	require("@luauforge/bundled/iMl").registerSocialComponents()
	require("@luauforge/bundled/iMm").registerFoundationComponents()

	if module.FFlagEnableAvatarExperienceSdui then
		require("@luauforge/bundled/iMn").registerAvatarExperienceUiComponents()
	end

	if module.FFlagEnableGroupsSdui then
		require("@luauforge/bundled/iMo").registerGroupsUiComponents()
	end

	if module.FFlagEnableGroupSidebarSdui then
		require("@luauforge/bundled/iMo").registerGroupSidebarUiComponents()
	end

	if module.FFlagSduiCustomFormEnabled then
		require("@luauforge/bundled/iNI").registerCustomFormComponents()
	end

	if
		module.FFlagLuaAppSduiSponsoredTwoByOneTile
		or module.FFlagLuaAppSduiGameTileFeedback
		or module.FFlagSduiPlayWithRewardRefactor
	then
		require("@luauforge/bundled/iNJ").registerAdsComponents()
	end

	if module.FFlagSduiGameItemsComponent or module.FFlagSduiLocalFeedFilter then
		require("@luauforge/bundled/iOn").registerExperienceStoreComponents()
	end
end

return registerCommonComponents
