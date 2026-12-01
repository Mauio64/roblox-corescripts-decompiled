local HttpClient = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/HttpClient")
local url = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/Http").Url

local function acknowledgePurchaseWarning(p2, p3)
	return HttpClient.asPromise(HttpClient.fetch({
		network = p3,
		method = "POST",
		url = `{url.APIS_URL}purchase-warning/v1/purchase-warnings/acknowledge`,
		body = { acknowledgement = `Confirmed{p2}` },
		analyticsKey = "purchase-warning.v1.acknowledge",
		decode = function(): nil
			return nil
		end,
		retry = false,
		headers = {}
	}))
end

return acknowledgePurchaseWarning
