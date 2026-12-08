local url = require("@luauforge/bundled/hvl").Url
require("@luauforge/bundled/hvm")

local module = require("@luauforge/bundled/hvn")
local module2 = require("@luauforge/bundled/hvY")
local module3 = require("@luauforge/bundled/hvZ")

local function getBackgroundUploadStatus(callback, p2, p3)
	local v5, v6 = callback(
		`{url.APIS_URL}{module3.GET_BACKGROUND_UPLOAD_STATUS_BASE_URL}/{p2}/uploads/{p3}`,
		"GET"
	)

	return
		module(v5, module2, {
			modelMismatchCounter = module3.GET_BACKGROUND_UPLOAD_STATUS_MODEL_MISMATCH_COUNTER_NAME,
			latencyCounter = module3.GET_BACKGROUND_UPLOAD_STATUS_LATENCY_COUNTER_NAME
		}),
		v6
end

return getBackgroundUploadStatus
