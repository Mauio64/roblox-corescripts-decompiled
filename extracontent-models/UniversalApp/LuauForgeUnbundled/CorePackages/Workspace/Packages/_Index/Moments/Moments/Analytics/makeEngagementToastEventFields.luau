require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/MomentsCommon")
require("@game/CorePackages/Workspace/Packages/_Index/Moments/MomentsTypes")

local function getDigestVariant(data): nil | string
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
	local v5

	if data.kind == "rollup" then
		v5 = data.category == "commenter" and "commenterLikedComments"
			or data.category == "creator"
			and ((data.counts.moments or 1) <= 1 and "creatorMoment" or "creatorMoments")
			or nil
	end

	local engagementToastEventFields = {
		kind = data.kind,
		feedItemId = 0,
		commentId = 0,
		actorCount = 0,
		trigger = 0,
		digestVariant = 0
	}

	local v6 = if data.feedItemId ~= "" then data.feedItemId else nil
	engagementToastEventFields.feedItemId = v6
	engagementToastEventFields.commentId = data.commentId
	engagementToastEventFields.actorCount = tostring(commenters)

	if trigger == nil then
		trigger = nil
	end

	engagementToastEventFields.trigger = trigger

	if v5 == nil then
		v5 = nil
	end

	engagementToastEventFields.digestVariant = v5
	return engagementToastEventFields
end

return makeEngagementToastEventFields
