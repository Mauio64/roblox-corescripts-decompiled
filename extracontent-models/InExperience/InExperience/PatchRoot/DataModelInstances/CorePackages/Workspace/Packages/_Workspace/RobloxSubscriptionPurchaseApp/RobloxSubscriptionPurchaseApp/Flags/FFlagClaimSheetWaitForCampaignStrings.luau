local parent = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp").Parent
local FFlagTTOnboardingSheet = require(script.Parent.FFlagTTOnboardingSheet)
local SharedFlags = require(parent.SharedFlags)
local FFlagAppIaHomeShowCampaignTab = SharedFlags.FFlagAppIaHomeShowCampaignTab

return game:DefineFastFlag("ClaimSheetWaitForCampaignStrings", false)
	and FFlagTTOnboardingSheet
	and FFlagAppIaHomeShowCampaignTab
