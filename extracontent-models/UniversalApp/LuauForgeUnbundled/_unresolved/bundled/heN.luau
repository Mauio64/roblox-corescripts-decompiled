local urlBuilder = require("@luauforge/bundled/heK").UrlBuilder
local urlBase = require("@luauforge/bundled/heK").UrlBase

local module = require("@luauforge/bundled/heL")
require("@luauforge/bundled/heG")

local v5 = urlBuilder.new({
	base = urlBase.APIS,
	path = "subscriptions/v2/referral-links"
})

return function(p2)
	return (p2 or module.new()):post(v5(), {})
end
