local HttpClient = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/HttpClient")
local module2 = require("@luauforge/bundled/hTq")
local url = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/Http").Url

local function decode(p2): boolean
	return typeof(p2) == "table" and p2.shouldShowFirstTimePurchaseConsent == true
end

local function getFeatureMetadata(p2, p3)
	return HttpClient.asPromise(HttpClient.fetch({
		network = p3,
		method = "GET",
		url = `{url.APIS_URL}payments-gateway/v1/feature/metadata?userId={p2}`,
		analyticsKey = "payments-gateway.v1.feature.metadata",
		decode = decode,
		retry = false,
		headers = {}
	})):catch(function()
		return module2.resolve(false)
	end)
end

return getFeatureMetadata
