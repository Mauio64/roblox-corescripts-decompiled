local Http = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/Http")
local urlBuilder = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/UrlBuilder").UrlBuilder

local url = Http.Url

local v5 = urlBuilder.new({
	base = url.APIS_URL,
	path = "game-passes/v1/universes/{universeId}/game-passes",
	query = "pageSize=50&passView=Full"
})

local v6 = urlBuilder.new({
	base = url.APIS_URL,
	path = "game-passes/v1/game-passes/{gamePassId}"
})

return {
	buildGamePassesUrl = v5,
	buildRevokeOwnershipUrl = function(p2)
		return v6({ gamePassId = p2 }) .. ":revokeOwnership"
	end,
	REVOKE_OWNERSHIP_ENDPOINT = "game-passes/v1/game-passes/...:revokeOwnership"
}
