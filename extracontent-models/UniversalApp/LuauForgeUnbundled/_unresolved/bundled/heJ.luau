local urlBuilder = require("@luauforge/bundled/heK").UrlBuilder
local urlBase = require("@luauforge/bundled/heK").UrlBase

local module = require("@luauforge/bundled/heL")
require("@luauforge/bundled/heG")

local v5 = urlBuilder.new({
	base = urlBase.APIS,
	path = "roblox-subscriptions/v1/roblox-plus/benefits"
})

return function(p2)
	return (p2 or module.new()):get(v5())
end
