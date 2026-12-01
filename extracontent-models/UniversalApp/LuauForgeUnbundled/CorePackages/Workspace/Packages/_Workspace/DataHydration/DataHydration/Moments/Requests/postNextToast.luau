local HttpClient = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/HttpClient")
require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/MomentsTypes")
require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/Moments/MomentsStoreTypes")
local constructApiUrl = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/Moments/Util/constructApiUrl")

local v5 = { comments = true, reactionMilestone = true, likes = true, rollup = true }

local v6 = { creator = true, commenter = true }

local function optionalNumber(value)
	if type(value) == "number" then
		return value
	end

	return nil
end

local function asObject(p2)
	if type(p2) == "table" then
		return p2
	end

	return {}
end

local function decodeToast(toast)
	assert(type(toast) == "table", "postNextToast: toast was not an object")

	local kind = toast.kind
	local v7 = type(kind) == "string" and v5[kind]
	assert(v7, `postNextToast: unknown toast kind {tostring(kind)}`)
	local feedItemId = toast.feedItemId
	assert(type(feedItemId) == "string", "postNextToast: toast had no feedItemId")

	local actorUserIds = {}
	local actorUserIds2 = toast.actorUserIds

	if type(actorUserIds2) == "table" then
		for k, actorUserId in actorUserIds2 do
			if type(actorUserId) == "number" then
				table.insert(actorUserIds, actorUserId)
			end
		end
	end

	local category = toast.category

	if type(category) ~= "string" or not v6[category] then
		category = nil
	end

	local counts = toast.counts
	local v8 = type(counts) ~= "table" and {} or counts

	local comments = v8.comments

	if type(comments) ~= "number" then
		comments = nil
	end

	local commenters = v8.commenters

	if type(commenters) ~= "number" then
		commenters = nil
	end

	local milestone = v8.milestone

	if type(milestone) ~= "number" then
		milestone = nil
	end

	local moments = v8.moments

	if type(moments) ~= "number" then
		moments = nil
	end

	local reactionMilestones = v8.reactionMilestones

	if type(reactionMilestones) ~= "number" then
		reactionMilestones = nil
	end

	local likedComments = v8.likedComments

	if type(likedComments) ~= "number" then
		likedComments = nil
	end

	local commentId = toast.commentId

	if type(commentId) ~= "string" then
		commentId = nil
	end

	return {
		kind = kind,
		category = category,
		feedItemId = feedItemId,
		commentId = commentId,
		actorUserIds = actorUserIds,
		counts = {
			comments = comments,
			commenters = commenters,
			milestone = milestone,
			moments = moments,
			reactionMilestones = reactionMilestones,
			likedComments = likedComments
		},
		truncated = toast.truncated == true
	}
end

local function postNextToast(p2, p3)
	local v7, v8 = constructApiUrl("engagement-activity-api/v1/activity/next-toast")

	return HttpClient.fetch({
		method = "POST",
		url = v7,
		headers = v8,
		body = p2,
		analyticsKey = "moments.next-toast",
		network = p3,
		retry = false,
		decode = function(p4)
			local v9 = type(p4) ~= "table" and {} or p4

			local v11 = if v9.toast ~= nil then decodeToast(v9.toast) else nil
			local retryAfter = v9.retryAfter

			if type(retryAfter) ~= "number" then
				retryAfter = nil
			end

			return { toast = v11, retryAfter = retryAfter }
		end
	})
end

return postNextToast
