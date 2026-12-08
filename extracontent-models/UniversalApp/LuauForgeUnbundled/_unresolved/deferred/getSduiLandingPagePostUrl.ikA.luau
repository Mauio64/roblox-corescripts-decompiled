local url = require("@luauforge/deferred/ikB").Url
local urlBuilder = require("@luauforge/deferred/ikC").UrlBuilder.new({
	base = url.APIS_URL,
	path = "landing-page-api/spotlight-collection"
})

local function getSduiLandingPagePostUrl()
	return urlBuilder()
end

return getSduiLandingPagePostUrl
