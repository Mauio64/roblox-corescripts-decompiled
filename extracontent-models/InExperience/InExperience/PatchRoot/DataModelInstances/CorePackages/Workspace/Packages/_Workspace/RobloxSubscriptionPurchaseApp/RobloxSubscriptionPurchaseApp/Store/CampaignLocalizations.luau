local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local parent = RobloxSubscriptionPurchaseApp.Parent
require(parent.Signals)
local SignalsUtils = require(parent.SignalsUtils)
local CampaignStringsLoadingStatus = require(RobloxSubscriptionPurchaseApp.Enums.CampaignStringsLoadingStatus)
local FFlagClaimSheetWaitForCampaignStrings = require(RobloxSubscriptionPurchaseApp.Flags.FFlagClaimSheetWaitForCampaignStrings)

local sessionScopedSignal, setCampaignLocalizations = SignalsUtils.createSessionScopedSignal({})
local getStringsLoadingStatus, setStringsLoadingStatus

if FFlagClaimSheetWaitForCampaignStrings then
	getStringsLoadingStatus, setStringsLoadingStatus = SignalsUtils.createSessionScopedSignal(CampaignStringsLoadingStatus.Idle)
end

return {
	getCampaignLocalizations = sessionScopedSignal,
	setCampaignLocalizations = setCampaignLocalizations,
	getStringsLoadingStatus = getStringsLoadingStatus,
	setStringsLoadingStatus = setStringsLoadingStatus
}
