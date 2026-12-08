local url = require("@luauforge/bundled/hvl").Url
require("@luauforge/bundled/hvm")

local module = require("@luauforge/bundled/hvn")
local module2 = require("@luauforge/bundled/hvs")
local module3 = require("@luauforge/bundled/hvt")

local function getGenerationStatus(callback, p2)
	return module(callback(`{url.APIS_URL}{module3.GENERATION_STATUS_BASE_URL}/{p2}`, "GET"), module2, {
		modelMismatchCounter = module3.GET_GENERATION_STATUS_MODEL_MISMATCH_COUNTER_NAME,
		latencyCounter = module3.GET_GENERATION_STATUS_LATENCY_COUNTER_NAME
	})
end

return getGenerationStatus
