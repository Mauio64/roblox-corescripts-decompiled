local urlBuilder = require("@luauforge/bundled/dDa").UrlBuilder
local url = require("@luauforge/bundled/dBr").Url

local v5 = urlBuilder.new({
	base = url.APIS_URL,
	path = "/charts-api/v1/get-sorts-metadata"
})

return function(callback, p2)
	return callback(urlBuilder.addQueryString(v5(), { sessionId = p2 }), "GET")
end
