local PurchaseError = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePrompt/PurchasePrompt/Enums/PurchaseError")

local v5 = {
	[30] = PurchaseError.VIPServerTooManyFreeServersOnGame,
	[31] = PurchaseError.VIPServerTooManyTotalActiveFreeServers
}

local function parseVIPServerPurchaseError(p2)
	local errors = if type(p2) == "table" then p2.errors else nil
	local code = errors and errors[1] and errors[1].code
	return code and v5[code] or p2
end

return parseVIPServerPurchaseError
