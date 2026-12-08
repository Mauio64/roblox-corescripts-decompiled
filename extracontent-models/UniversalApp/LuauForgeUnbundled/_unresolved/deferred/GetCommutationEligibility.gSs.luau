local url = require("@luauforge/deferred/gSq").Url

local function GetCommutationEligibility(callback)
	return callback(
		url.APIS_URL .. "moderation-appeal-service/v2/consequence-commutation-eligibility",
		"GET"
	)
end

return GetCommutationEligibility
