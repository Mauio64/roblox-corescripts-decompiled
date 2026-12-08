local urlBuilder = require("@luauforge/bundled/hmY").UrlBuilder
local urlBase = require("@luauforge/bundled/hmY").UrlBase

local module = require("@luauforge/bundled/hmZ")
require("@luauforge/bundled/hmU")

local v5 = urlBuilder.new({
	base = urlBase.APIS,
	path = "roblox-subscriptions/v1/roblox-plus/benefits"
})

return function(p2)
	return (p2 or module.new()):get(v5())
end
