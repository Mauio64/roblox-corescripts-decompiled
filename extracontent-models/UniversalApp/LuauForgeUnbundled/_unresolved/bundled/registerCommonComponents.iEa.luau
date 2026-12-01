local module = require("@luauforge/bundled/iEb")

local function registerCommonComponents()
	require("@luauforge/bundled/iEc").registerSharedUiComponents()
	require("@luauforge/bundled/iEd").registerDiscoveryUiComponents()
	require("@luauforge/bundled/iEe").registerSocialComponents()
	require("@luauforge/bundled/iEf").registerFoundationComponents()

	if module.FFlagEnableAvatarExperienceSdui then
		require("@luauforge/bundled/iEu").registerAvatarExperienceUiComponents()
	end

	if module.FFlagEnableGroupsSdui then
		require("@luauforge/bundled/iEv").registerGroupsUiComponents()
	end

	if module.FFlagEnableGroupSidebarSdui then
		require("@luauforge/bundled/iEv").registerGroupSidebarUiComponents()
	end

	if module.FFlagSduiCustomFormEnabled then
		require("@luauforge/bundled/iEw").registerCustomFormComponents()
	end

	if
		module.FFlagLuaAppSduiSponsoredTwoByOneTile
		or module.FFlagLuaAppSduiGameTileFeedback
		or module.FFlagSduiPlayWithRewardRefactor
	then
		require("@luauforge/bundled/iEx").registerAdsComponents()
	end

	if module.FFlagSduiGameItemsComponent or module.FFlagSduiLocalFeedFilter then
		require("@luauforge/bundled/iEy").registerExperienceStoreComponents()
	end
end

return registerCommonComponents
