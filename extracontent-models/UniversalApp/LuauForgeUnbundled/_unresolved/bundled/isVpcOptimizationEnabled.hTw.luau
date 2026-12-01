local HttpClient = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/HttpClient")
local module2 = require("@luauforge/bundled/hTq")
local url = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/Http").Url

local function decode(p2): boolean
	return typeof(p2) == "table"
		and p2.texasU18VPCOptimizationEnabled == true
		and p2.texasU18VPCOptimizationEnabledForEveryone == true
end

local function isVpcOptimizationEnabled(p2)
	return HttpClient.asPromise(HttpClient.fetch({
		network = p2,
		method = "GET",
		url = `{url.APIS_URL}guac-v2/v1/bundles/texas-u18-vpc-optimization`,
		analyticsKey = "guac-v2.v1.bundles.texas-u18-vpc-optimization",
		decode = decode,
		retry = false,
		headers = {}
	})):catch(function()
		return module2.resolve(false)
	end)
end

return isVpcOptimizationEnabled
