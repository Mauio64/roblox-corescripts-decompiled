local HttpService = game:GetService("HttpService")

local Http = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/Http")
local HttpClient = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/HttpClient")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/SharedFlags")
local extractCommentsByFeedItemId = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/Moments/Util/extractCommentsByFeedItemId")
require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/Moments/MomentsStoreTypes")
local constructApiUrl = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/Moments/Util/constructApiUrl")
local convertApiMomentsToMomentItems = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/Moments/Util/convertApiMomentsToMomentItems")
local extractReactionsByMomentId = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/Moments/Util/extractReactionsByMomentId")
local extractShareInfoByMomentId = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/Moments/Util/extractShareInfoByMomentId")

local function fetchSearchMoments(p2, p3, p4)
	local v5, v6 = constructApiUrl("content-captures-api/v2/moments/search-moments")

	local url = Http.Url
	local v7 = { q = HttpService:UrlEncode(p2), paginationContext = 0 }
	local v8 = if p3 then HttpService:UrlEncode(p3) else nil
	v7.paginationContext = v8
	local queryString = url:makeQueryString(v7)

	return HttpClient.fetch({
		method = "GET",
		url = `{v5}?{queryString}`,
		headers = v6,
		analyticsKey = "moments.search-moments",
		network = p4,
		decode = function(p5)
			local v9 = {
				moments = convertApiMomentsToMomentItems(p5.items),
				nextCursor = 0,
				reactionsByMomentId = 0,
				shareInfoByMomentId = 0,
				commentsByFeedItemId = 0
			}
			local v10 = if p5.paginationContext ~= "" then p5.paginationContext else nil
			v9.nextCursor = v10
			v9.reactionsByMomentId = extractReactionsByMomentId(p5.items)
			v9.shareInfoByMomentId = extractShareInfoByMomentId(p5.items)
			local v11 = if SharedFlags.FFlagMomentsComments then extractCommentsByFeedItemId(p5.items) else nil
			v9.commentsByFeedItemId = v11
			return v9
		end
	})
end

return fetchSearchMoments
