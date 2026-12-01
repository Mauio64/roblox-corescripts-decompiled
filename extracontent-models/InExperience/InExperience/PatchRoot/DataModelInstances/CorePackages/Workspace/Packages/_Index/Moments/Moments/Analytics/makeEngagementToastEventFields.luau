local parent = script:FindFirstAncestor("Moments").Parent

require(parent.MomentsCommon)
require(parent.MomentsTypes)

local function getDigestVariant(data): nil | string -- 1 equivalent call inferred from this helper
	if data.kind ~= "rollup" then
		return nil
	end

	if data.category == "commenter" then
		return "commenterLikedComments"
	end

	if data.category ~= "creator" then
		return nil
	end

	if (data.counts.moments or 1) <= 1 then
		return "creatorMoment"
	end

	return "creatorMoments"
end

local function makeEngagementToastEventFields(data, trigger)
	local commenters = data.counts.commenters or #data.actorUserIds
	local digestVariant = getDigestVariant(data) -- inferred equivalent call
	local engagementToastEventFields = {
		kind = data.kind,
		feedItemId = 0,
		commentId = 0,
		actorCount = 0,
		trigger = 0,
		digestVariant = 0
	}
	local feedItemId

	if data.feedItemId ~= "" then
		feedItemId = data.feedItemId
	end

	engagementToastEventFields.feedItemId = feedItemId
	engagementToastEventFields.commentId = data.commentId
	engagementToastEventFields.actorCount = tostring(commenters)

	if trigger == nil then
		trigger = nil
	end

	engagementToastEventFields.trigger = trigger

	if digestVariant == nil then
		digestVariant = nil
	end

	engagementToastEventFields.digestVariant = digestVariant
	return engagementToastEventFields
end

return makeEngagementToastEventFields
