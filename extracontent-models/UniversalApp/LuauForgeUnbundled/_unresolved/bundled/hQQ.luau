local module = require("@luauforge/bundled/hQR")

local rodux = module.Rodux
local roduxNetworking = module.RoduxNetworking
local showContactImporterParams = module.ShowContactImporterParams

return function()
	return rodux.combineReducers({
		Users = require("@luauforge/bundled/hQZ"),
		Friends = require("@luauforge/bundled/hRb"),
		Presence = require("@luauforge/bundled/hRc"),
		PremiumByUserId = require("@luauforge/bundled/hRd"),
		ShowContactImporterParams = showContactImporterParams,
		NetworkStatus = roduxNetworking.installReducer(),
		UnreadConversationCount = require("@luauforge/bundled/hRe")
	})
end
