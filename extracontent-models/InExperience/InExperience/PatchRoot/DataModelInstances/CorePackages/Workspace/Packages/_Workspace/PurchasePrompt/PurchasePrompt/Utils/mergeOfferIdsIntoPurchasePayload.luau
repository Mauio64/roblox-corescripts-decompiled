local HttpService = game:GetService("HttpService")

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local parent = PurchasePrompt.Parent
require(PurchasePrompt.types)
local SharedFlags = require(parent.SharedFlags)
local FFlagEnableNotificationsBuyModalSurface = SharedFlags.FFlagEnableNotificationsBuyModalSurface

local function appendDiscountsToObjectText(value: string, p)
	local v = string.match(value, "^%s*({.*)}%s*$")

	if v == nil then
		return nil
	end

	local success, result = pcall(HttpService.JSONEncode, HttpService, p)

	if success and type(result) == "string" then
		return v .. (string.match(v, "^{%s*$") ~= nil and "" or ",") .. "\"discounts\":" .. result .. "}"
	end

	return nil
end

local function mergeOfferIdsIntoPurchasePayload(value: string?, p)
	if p == nil or p.Offers == nil then
		return value
	end

	local discounts = {}

	for _, offer in p.Offers do
		if not (type(offer) == "table" and type(offer.Id) == "string" and offer.Id ~= "") then
			continue
		end

		table.insert(discounts, { source = "Offer", discountId = offer.Id })
	end

	if #discounts == 0 then
		return value
	end

	local result

	if type(value) == "string" and value ~= "" then
		local success
		success, result = pcall(HttpService.JSONDecode, HttpService, value)

		if not success or type(result) ~= "table" then
			return value
		end

		if FFlagEnableNotificationsBuyModalSurface and result.discounts == nil then
			local v = appendDiscountsToObjectText(value, discounts)

			if v ~= nil then
				return v
			end
		end
	else
		result = {}
	end

	result.discounts = discounts

	local success, result2 = pcall(HttpService.JSONEncode, HttpService, result)

	if success and type(result2) == "string" then
		return result2
	end

	return value
end

return mergeOfferIdsIntoPurchasePayload
