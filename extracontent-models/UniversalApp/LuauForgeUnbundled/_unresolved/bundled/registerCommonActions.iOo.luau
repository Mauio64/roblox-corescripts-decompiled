local module = require("@luauforge/bundled/iMi")

local function registerCommonActions()
	require("@luauforge/bundled/iMj").registerSharedActions()
	require("@luauforge/bundled/iMk").registerDiscoveryActions()
	require("@luauforge/bundled/iMl").registerSocialActions()
	require("@luauforge/bundled/iOp").registerVerificationUpsellActions()

	if module.FFlagSduiCustomFormEnabled then
		require("@luauforge/bundled/iNI").registerCustomFormActions()
	end

	if module.FFlagEnableAvatarExperienceSdui then
		require("@luauforge/bundled/iMn").registerAvatarExperienceActions()
	end

	if module.FFlagEnableGroupSidebarSdui then
		require("@luauforge/bundled/iMo").registerGroupsActions()
	end

	if
		module.FFlagLuaAppSduiMovePromptsActions
		or module.FFlagSduiRequestPushNotificationPermissionActionHandler
		or module.FFlagSduiMilestoneCountActions
	then
		require("@luauforge/bundled/iOG").registerPromptsActions()
	end

	if module.FFlagEventRsvpPushUpsellEnabled then
		require("@luauforge/bundled/iOH").registerPromptsTriggerActions()
	end

	if module.FFlagLuaAppSduiGameTileFeedback or module.FFlagSduiPlayWithRewardRefactor then
		require("@luauforge/bundled/iNJ").registerAdsActions()
	end

	if
		module.FFlagLuaAppSduiUpdateUserSettingsAction
		and module.FFlagMoveSduiUpdateUserSettingsToAccountManagement
	then
		require("@luauforge/bundled/iOI").registerUserSettingsActions()
	end

	require("@luauforge/bundled/iOn").registerExperienceStoreActions()

	if module.FFlagSduiOpenIncomingTransferUpsellAction then
		require("@luauforge/bundled/iOJ").registerCurrencyTransferSduiActions()
	end

	if module.FFlagEnableBuyRobuxSdui then
		require("@luauforge/bundled/iOK").registerBuyRobuxSduiActions()
	end

	if module.FFlagSduiOpenAccountSettingsAction then
		require("@luauforge/bundled/iOL").registerAccountSettingsEntryPointsActions()
	end
end

return registerCommonActions
