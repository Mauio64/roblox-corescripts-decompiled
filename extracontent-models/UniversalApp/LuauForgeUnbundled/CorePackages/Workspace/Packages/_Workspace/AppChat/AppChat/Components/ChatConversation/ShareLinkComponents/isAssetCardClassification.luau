local ShareLinkClassification = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/Utils/RobloxUrlUtils/ShareLinkClassification")

local FFlagAppChatPlusReferralAssetCard = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatPlusReferralAssetCard")
local FFlagAppChatMomentAssetCard = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatMomentAssetCard")
local FFlagAppChatGenericShareLinkCard = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatGenericShareLinkCard")

local function isAssetCardClassification(p2)
	if p2 == nil then
		return false
	end

	if FFlagAppChatPlusReferralAssetCard and p2.type == ShareLinkClassification.PlusReferral or FFlagAppChatMomentAssetCard and p2.type == ShareLinkClassification.Moment then
		return true
	end

	return FFlagAppChatGenericShareLinkCard and (p2.type == ShareLinkClassification.Unhandled or p2.type == ShareLinkClassification.Invalid)
end

return isAssetCardClassification
