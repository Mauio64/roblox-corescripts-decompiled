local url = require("@luauforge/bundled/dLs").Url
local urlBuilder = require("@luauforge/bundled/dLt").UrlBuilder.new({
	base = url.APIS_URL,
	path = "community-links/v1/universes/{universeId}/community"
})

return function(callback, p2)
	return callback(urlBuilder({ universeId = p2 }), "GET")
end
