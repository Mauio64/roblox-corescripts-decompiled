local parent = script:FindFirstAncestor("DataHydration").Parent

local Http = require(parent.Http)
local UrlBuilder = require(parent.UrlBuilder)
local urlBuilder = UrlBuilder.UrlBuilder

local Url = Http.Url

local buildGamePassesUrl = urlBuilder.new({
	base = Url.APIS_URL,
	path = "game-passes/v1/universes/{universeId}/game-passes",
	query = "pageSize=50&passView=Full"
})

local v = urlBuilder.new({ base = Url.APIS_URL, path = "game-passes/v1/game-passes/{gamePassId}" })

return {
	buildGamePassesUrl = buildGamePassesUrl,
	buildRevokeOwnershipUrl = function(gamePassId: string)
		return v({ gamePassId = gamePassId }) .. ":revokeOwnership"
	end,
	REVOKE_OWNERSHIP_ENDPOINT = "game-passes/v1/game-passes/...:revokeOwnership"
}
