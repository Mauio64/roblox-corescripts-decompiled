local HttpService = game:GetService("HttpService")

local url = require("@luauforge/bundled/hvl").Url
require("@luauforge/bundled/hvm")

local module = require("@luauforge/bundled/hvn")
local module2 = require("@luauforge/bundled/hvU")
local module3 = require("@luauforge/bundled/hvV")

local function startBackgroundUpload(callback, p2, p3)
	local v5, v6 = callback(
		`{url.APIS_URL}{module3.START_BACKGROUND_UPLOAD_BASE_URL}/{p2}/upload`,
		"POST",
		{ postBody = HttpService:JSONEncode(p3) }
	)
	return
		module(v5, module2, {
			modelMismatchCounter = module3.START_BACKGROUND_UPLOAD_MODEL_MISMATCH_COUNTER_NAME,
			latencyCounter = module3.START_BACKGROUND_UPLOAD_LATENCY_COUNTER_NAME
		}),
		v6
end

return startBackgroundUpload
