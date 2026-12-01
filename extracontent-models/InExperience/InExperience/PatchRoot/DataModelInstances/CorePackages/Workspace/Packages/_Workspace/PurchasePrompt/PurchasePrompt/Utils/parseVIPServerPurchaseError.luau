local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)

local v = {
	[30] = PurchaseError.VIPServerTooManyFreeServersOnGame,
	[31] = PurchaseError.VIPServerTooManyTotalActiveFreeServers
}

local function parseVIPServerPurchaseError(p)
	local errors

	if type(p) == "table" then
		errors = p.errors
	end

	local code = errors and errors[1] and errors[1].code
	return code and v[code] or p
end

return parseVIPServerPurchaseError
