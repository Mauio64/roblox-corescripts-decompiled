local UserTile = script:FindFirstAncestor("UserTile")
local InsigniaType = require(UserTile.Enums.InsigniaType)

local function getInsigniaItems(data)
	local insigniaItems = {}

	if data.isTrustedConnection then
		table.insert(insigniaItems, InsigniaType.Trusted)
	end

	if data.isVerified then
		table.insert(insigniaItems, InsigniaType.Verified)
	end

	if data.isRobloxSubscriber then
		table.insert(insigniaItems, InsigniaType.RobloxPlus)
	end

	if data.isRobloxAdmin then
		table.insert(insigniaItems, InsigniaType.RobloxAdmin)
	end

	return insigniaItems
end

return getInsigniaItems
