local HttpService = game:GetService("HttpService")

local url = require("@luauforge/bundled/hvl").Url
require("@luauforge/bundled/hvm")

local module = require("@luauforge/bundled/hvn")
local module2 = require("@luauforge/bundled/hvo")
local module3 = require("@luauforge/bundled/hvp")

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
