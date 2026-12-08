local url = require("@luauforge/deferred/gQy").Url
local urlBuilder = require("@luauforge/deferred/gQz").UrlBuilder

return function(callback, p2)
	return callback(urlBuilder.new({
		base = url.APIS_URL,
		path = "parental-controls-api/v1/parental-controls/consents",
		query = {
			childUserId = p2,
			consentStatus = "Pending",
			consentType = "LiftRestriction"
		}
	})(), "GET")
end
