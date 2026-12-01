local DataHydration = script:FindFirstAncestor("DataHydration")
local parent = DataHydration.Parent

local HttpClient = require(parent.HttpClient)
require(parent.MomentsTypes)
require(DataHydration.Moments.MomentsStoreTypes)
local constructApiUrl = require(DataHydration.Moments.Util.constructApiUrl)

local v = { comments = true, reactionMilestone = true, likes = true, rollup = true }

local v2 = { creator = true, commenter = true }

local function optionalNumber(value) -- 7 equivalent calls inferred from this helper
	return if type(value) == "number" then value else nil
end

local function asObject(p) -- 2 equivalent calls inferred from this helper
	if type(p) == "table" then
		return p
	end

	return {}
end

local function decodeToast(toast)
	assert(type(toast) == "table", "postNextToast: toast was not an object")

	local kind = toast.kind
	local v3 = type(kind) == "string" and v[kind]
	assert(v3, `postNextToast: unknown toast kind {tostring(kind)}`)
	local feedItemId = toast.feedItemId
	assert(type(feedItemId) == "string", "postNextToast: toast had no feedItemId")

	local actorUserIds = {}
	local actorUserIds2 = toast.actorUserIds

	if type(actorUserIds2) == "table" then
		for _, actorUserId in actorUserIds2 do
			if type(actorUserId) == "number" then
				table.insert(actorUserIds, actorUserId)
			end
		end
	end

	local category = toast.category

	if type(category) ~= "string" or not v2[category] then
		category = nil
	end

	local object = asObject(toast.counts) -- inferred equivalent call
	local counts = {
		comments = optionalNumber(object.comments), -- inferred equivalent call
		commenters = optionalNumber(object.commenters), -- inferred equivalent call
		milestone = optionalNumber(object.milestone), -- inferred equivalent call
		moments = optionalNumber(object.moments), -- inferred equivalent call
		reactionMilestones = optionalNumber(object.reactionMilestones), -- inferred equivalent call
		likedComments = optionalNumber(object.likedComments) -- inferred equivalent call
	}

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
		counts = counts,
		truncated = toast.truncated == true
	}
end

local function postNextToast(body, network)
	local url, headers = constructApiUrl("engagement-activity-api/v1/activity/next-toast")

	return HttpClient.fetch({
		method = "POST",
		url = url,
		headers = headers,
		body = body,
		analyticsKey = "moments.next-toast",
		network = network,
		retry = false,
		decode = function(p)
			local object = asObject(p) -- inferred equivalent call
			local toast

			if object.toast ~= nil then
				toast = decodeToast(object.toast)
			end

			return {
				toast = toast,
				retryAfter = optionalNumber(object.retryAfter) -- inferred equivalent call
			}
		end
	})
end

return postNextToast
