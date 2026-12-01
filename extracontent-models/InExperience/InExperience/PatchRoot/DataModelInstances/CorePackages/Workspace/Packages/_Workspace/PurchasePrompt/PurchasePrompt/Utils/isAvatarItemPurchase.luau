local parent = script.Parent.Parent
local RequestType = require(parent.Enums.RequestType)

local set = {
	[RequestType.Asset] = true,
	[RequestType.Bundle] = true,
	[RequestType.Look] = true,
	[RequestType.RobuxUpsell] = true
}

local function isAvatarItemPurchase(p): boolean
	return set[p] == true
end

return isAvatarItemPurchase
