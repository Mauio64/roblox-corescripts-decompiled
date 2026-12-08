local module = require("@luauforge/bundled/gWH")
local module2 = require("@luauforge/bundled/gWI")
local module3 = require("@luauforge/bundled/gWJ")

local v5 = module2.Logger.new(nil, "InviteLinkExpiredModal"):new("InviteLinkExpiredModal Networking")
local defineFastInt = game:DefineFastInt("InviteLinkExpiredModalHttpRetryCount", 3)

local httpRequest = module.httpRequest
local config = httpRequest.config({
	requestFunction = function(p2, p3, p4)
		v5:info("Fetching: {}", string.format("[ requestMethod = %q, url = %q ]", p3, p2))
		return httpRequest.requestFunctions.HttpRbxApi(p2, p3, p4)
	end,
	postRequestFunction = function(p2, p3)
		v5:debug(
			"Returned: {}",
			string.format(
				"[ requestMethod = %q, url = %q, statusCode = %s, body = %s ]",
				p3.requestMethod,
				p3.url,
				p2.StatusCode,
				p2.Body
			)
		)
	end,
	maxRetryCount = defineFastInt
})

local config2 = module.RoduxNetworking.config({
	keyPath = "InviteLinkExpiredModal.NetworkStatus",
	networkImpl = config
})

return {
	Dash = require("@luauforge/bundled/gWK"),
	Roact = require("@luauforge/bundled/gWL"),
	RoactRodux = require("@luauforge/bundled/gWM"),
	RoactNavigation = require("@luauforge/bundled/gWN"),
	Rodux = require("@luauforge/bundled/gWO"),
	t = require("@luauforge/bundled/gWP"),
	UIBlox = require("@luauforge/bundled/gWQ"),
	Foundation = require("@luauforge/bundled/gWR"),
	LocalizationProvider = require("@luauforge/bundled/gWS").LocalizationProvider,
	withLocalization = require("@luauforge/bundled/gWS").withLocalization,
	llama = module.llama,
	SocialLibraries = module.SocialLibraries.config({}),
	RoduxGames = module.RoduxGames.config({ keyPath = "InviteLinkExpiredModal.Games" }),
	ShareLinksRodux = module3.config({ keyPath = "InviteLinkExpiredModal.ShareLinks" }),
	RoduxNetworking = config2,
	NetworkingGames = module.NetworkingGames.config({ roduxNetworking = config2 })
}
