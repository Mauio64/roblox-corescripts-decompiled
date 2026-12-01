local RequestType = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePrompt/PurchasePrompt/Enums/RequestType")

local set = {
	[RequestType.Asset] = true,
	[RequestType.Bundle] = true,
	[RequestType.Look] = true,
	[RequestType.RobuxUpsell] = true
}

local function isAvatarItemPurchase(p2): boolean
	return set[p2] == true
end

return isAvatarItemPurchase
