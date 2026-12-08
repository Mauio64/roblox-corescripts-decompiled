local module = require("@luauforge/bundled/ian")

local rodux = module.Rodux
local roduxNetworking = module.RoduxNetworking
local showContactImporterParams = module.ShowContactImporterParams

return function()
	return rodux.combineReducers({
		Users = require("@luauforge/bundled/iav"),
		Friends = require("@luauforge/bundled/iax"),
		Presence = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Rodux/PresenceReducer"),
		PremiumByUserId = require("@luauforge/bundled/iaz"),
		ShowContactImporterParams = showContactImporterParams,
		NetworkStatus = roduxNetworking.installReducer(),
		UnreadConversationCount = require("@luauforge/bundled/iaA")
	})
end
