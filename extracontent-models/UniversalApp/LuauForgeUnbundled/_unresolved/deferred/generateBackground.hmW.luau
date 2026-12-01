local HttpService = game:GetService("HttpService")

local url = require("@luauforge/deferred/hmX").Url
require("@luauforge/deferred/hmY")

local module = require("@luauforge/deferred/hmZ")
local module2 = require("@luauforge/deferred/hna")
local module3 = require("@luauforge/deferred/hnb")

local function generateBackground(callback, p2)
	return module(
		callback(`{url.APIS_URL}{module3.GENERATE_BACKGROUND_URL}`, "POST", {
			postBody = HttpService:JSONEncode(p2)
		}),
		module2,
		{
			modelMismatchCounter = module3.GENERATE_BACKGROUND_MODEL_MISMATCH_COUNTER_NAME,
			latencyCounter = module3.GENERATE_BACKGROUND_LATENCY_COUNTER_NAME
		}
	)
end

return generateBackground
