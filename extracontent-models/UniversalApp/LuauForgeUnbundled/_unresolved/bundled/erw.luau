local module = require("@luauforge/bundled/erx")
local challengeRequestWrapper = require("@luauforge/bundled/ery").Middleware.ChallengeRequestWrapper

local module2 = require("@luauforge/bundled/erz")

local myRoduxNetworking = require("@game/CorePackages/Workspace/Packages/_Workspace/UserRelationshipModals/UserRelationshipModals/Networking/myRoduxNetworking")

return (module.config({
	keyPath = `{module2}.NetworkStatus`,
	networkImpl = challengeRequestWrapper(myRoduxNetworking)
}))
