local url = require("@luauforge/deferred/hmX").Url
require("@luauforge/deferred/hmY")

local module = require("@luauforge/deferred/hmZ")
local module2 = require("@luauforge/deferred/hne")
local module3 = require("@luauforge/deferred/hnf")

local function getGenerationStatus(callback, p2)
	return module(callback(`{url.APIS_URL}{module3.GENERATION_STATUS_BASE_URL}/{p2}`, "GET"), module2, {
		modelMismatchCounter = module3.GET_GENERATION_STATUS_MODEL_MISMATCH_COUNTER_NAME,
		latencyCounter = module3.GET_GENERATION_STATUS_LATENCY_COUNTER_NAME
	})
end

return getGenerationStatus
