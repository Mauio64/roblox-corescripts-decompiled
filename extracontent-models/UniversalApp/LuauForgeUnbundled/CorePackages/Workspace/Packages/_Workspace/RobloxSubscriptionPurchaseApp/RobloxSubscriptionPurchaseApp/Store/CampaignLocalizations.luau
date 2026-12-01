require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/Signals")
local SignalsUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/SignalsUtils")
local CampaignStringsLoadingStatus = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Enums/CampaignStringsLoadingStatus")
local FFlagClaimSheetWaitForCampaignStrings = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Flags/FFlagClaimSheetWaitForCampaignStrings")

local sessionScopedSignal, v5 = SignalsUtils.createSessionScopedSignal({})
local v6, v7

if FFlagClaimSheetWaitForCampaignStrings then
	v6, v7 = SignalsUtils.createSessionScopedSignal(CampaignStringsLoadingStatus.Idle)
end

return {
	getCampaignLocalizations = sessionScopedSignal,
	setCampaignLocalizations = v5,
	getStringsLoadingStatus = v6,
	setStringsLoadingStatus = v7
}
