local DataHydration = script:FindFirstAncestor("DataHydration")
local parent = DataHydration.Parent
local HttpService = game:GetService("HttpService")

local Http = require(parent.Http)
local HttpClient = require(parent.HttpClient)
local SharedFlags = require(parent.SharedFlags)
local extractCommentsByFeedItemId = require(DataHydration.Moments.Util.extractCommentsByFeedItemId)
require(DataHydration.Moments.MomentsStoreTypes)
local constructApiUrl = require(DataHydration.Moments.Util.constructApiUrl)
local convertApiMomentsToMomentItems = require(DataHydration.Moments.Util.convertApiMomentsToMomentItems)
local extractReactionsByMomentId = require(DataHydration.Moments.Util.extractReactionsByMomentId)
local extractShareInfoByMomentId = require(DataHydration.Moments.Util.extractShareInfoByMomentId)

local function fetchSearchMoments(p: string, p2: string?, network)
	local v, headers = constructApiUrl("content-captures-api/v2/moments/search-moments")

	local url = Http.Url
	local v2 = { q = HttpService:UrlEncode(p), paginationContext = 0 }
	local paginationContext

	if p2 then
		paginationContext = HttpService:UrlEncode(p2)
	end

	v2.paginationContext = paginationContext
	local queryString = url:makeQueryString(v2)

	return HttpClient.fetch({
		method = "GET",
		url = `{v}?{queryString}`,
		headers = headers,
		analyticsKey = "moments.search-moments",
		network = network,
		decode = function(p3)
			local v3 = {
				moments = convertApiMomentsToMomentItems(p3.items),
				nextCursor = 0,
				reactionsByMomentId = 0,
				shareInfoByMomentId = 0,
				commentsByFeedItemId = 0
			}
			local nextCursor

			if p3.paginationContext ~= "" then
				nextCursor = p3.paginationContext
			end

			v3.nextCursor = nextCursor
			v3.reactionsByMomentId = extractReactionsByMomentId(p3.items)
			v3.shareInfoByMomentId = extractShareInfoByMomentId(p3.items)
			local commentsByFeedItemId

			if SharedFlags.FFlagMomentsComments then
				commentsByFeedItemId = extractCommentsByFeedItemId(p3.items)
			end

			v3.commentsByFeedItemId = commentsByFeedItemId
			return v3
		end
	})
end

return fetchSearchMoments
