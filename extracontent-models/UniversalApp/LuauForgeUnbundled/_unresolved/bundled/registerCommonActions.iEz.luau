local module = require("@luauforge/bundled/iEb")

local function registerCommonActions()
	require("@luauforge/bundled/iEc").registerSharedActions()
	require("@luauforge/bundled/iEd").registerDiscoveryActions()
	require("@luauforge/bundled/iEe").registerSocialActions()
	require("@luauforge/bundled/iEA").registerVerificationUpsellActions()

	if module.FFlagSduiCustomFormEnabled then
		require("@luauforge/bundled/iEw").registerCustomFormActions()
	end

	if module.FFlagEnableAvatarExperienceSdui then
		require("@luauforge/bundled/iEu").registerAvatarExperienceActions()
	end

	if module.FFlagEnableGroupSidebarSdui then
		require("@luauforge/bundled/iEv").registerGroupsActions()
	end

	if
		module.FFlagLuaAppSduiMovePromptsActions
		or module.FFlagSduiRequestPushNotificationPermissionActionHandler
		or module.FFlagSduiMilestoneCountActions
	then
		require("@luauforge/bundled/iEB").registerPromptsActions()
	end

	if module.FFlagLuaAppSduiGameTileFeedback or module.FFlagSduiPlayWithRewardRefactor then
		require("@luauforge/bundled/iEx").registerAdsActions()
	end

	if
		module.FFlagLuaAppSduiUpdateUserSettingsAction
		and module.FFlagMoveSduiUpdateUserSettingsToAccountManagement
	then
		require("@luauforge/bundled/iEC").registerUserSettingsActions()
	end

	require("@luauforge/bundled/iEy").registerExperienceStoreActions()

	if module.FFlagSduiOpenIncomingTransferUpsellAction then
		require("@luauforge/bundled/iED").registerCurrencyTransferSduiActions()
	end

	if module.FFlagEnableBuyRobuxSdui then
		require("@luauforge/bundled/iEE").registerBuyRobuxSduiActions()
	end

	if module.FFlagSduiOpenAccountSettingsAction then
		require("@luauforge/bundled/iEF").registerAccountSettingsEntryPointsActions()
	end
end

return registerCommonActions
