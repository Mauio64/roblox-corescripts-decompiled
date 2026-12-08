local module = require("@luauforge/bundled/eBG")
local challengeRequestWrapper = require("@luauforge/bundled/eBH").Middleware.ChallengeRequestWrapper

local module2 = require("@luauforge/bundled/eBI")

local myRoduxNetworking = require("@game/CorePackages/Workspace/Packages/_Workspace/UserRelationshipModals/UserRelationshipModals/Networking/myRoduxNetworking")

return (module.config({
	keyPath = `{module2}.NetworkStatus`,
	networkImpl = challengeRequestWrapper(myRoduxNetworking)
}))
