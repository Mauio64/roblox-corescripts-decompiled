local HttpService = game:GetService("HttpService")

local url = require("@luauforge/bundled/dEw").Url
local urlBuilder = require("@luauforge/bundled/dGf").UrlBuilder
local module = require("@luauforge/bundled/dDj")

local v5 = urlBuilder.new({
	base = url.APIS_URL,
	path = "discovery-api/omni-recommendation-metadata"
})

return function(callback, p2)
	local v6 = {
		contents = module.List.map(p2, function(p3)
			return { contentType = p3.contentType, contentId = p3.contentId }
		end),
		sessionId = "sessionId"
	}

	return callback(v5(), "POST", { postBody = HttpService:JSONEncode(v6) })
end
