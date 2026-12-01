local url = require("@luauforge/deferred/iaW").Url
local urlBuilder = require("@luauforge/deferred/iaX").UrlBuilder.new({
	base = url.APIS_URL,
	path = "landing-page-api/spotlight-collection"
})

local function getSduiLandingPagePostUrl()
	return urlBuilder()
end

return getSduiLandingPagePostUrl
