require("@game/CorePackages/Workspace/Packages/_Index/Moments/MomentsTypes")

local function selectDigestCopy(p2, callback)
	local counts = p2.counts

	if p2.category == "commenter" then
		return {
			titleKey = "Feature.Moments.Title.EngagementLikedCommentsDigest",
			textKey = "Feature.Moments.Description.EngagementLikedCommentsDigest",
			args = {
				likedComments = callback(counts.likedComments or 0)
			}
		}
	end

	if p2.category ~= "creator" then
		return nil
	end

	local comments = counts.comments or 0
	local milestone = counts.milestone or 0
	local v5 = milestone > 1
	local v6 = { comments = callback(comments), milestone = callback(milestone) }

	if (counts.moments or 1) <= 1 then
		return {
			titleKey = "Feature.Moments.Title.EngagementMomentDigest",
			textKey = comments == 1 and (v5 and "Feature.Moments.Description.EngagementOneCommentDigest" or "Feature.Moments.Description.EngagementOneCommentFirstReactionDigest") or not v5 and "Feature.Moments.Description.EngagementMomentFirstReactionDigest" or "Feature.Moments.Description.EngagementMomentDigest",
			args = v6
		}
	end

	return {
		titleKey = "Feature.Moments.Title.EngagementMomentsDigest",
		textKey = (comments == 0 or comments == 1 and not v5) and "Feature.Moments.Description.EngagementMomentsReactionsDigest" or comments == 1 and "Feature.Moments.Description.EngagementOneCommentDigest" or not v5 and "Feature.Moments.Description.EngagementMomentsCommentsDigest" or "Feature.Moments.Description.EngagementMomentsDigest",
		args = v6
	}
end

local function selectEngagementToastCopy(p2, p3, callback)
	if p2.kind == "comments" then
		if p3 == nil then
			return nil
		end

		local commenters = p2.counts.commenters or 1

		if commenters <= 1 then
			return {
				titleKey = "Feature.Moments.Title.EngagementNewComment",
				textKey = "Feature.Moments.Description.EngagementNewComment",
				args = { name = p3 }
			}
		end

		if commenters == 2 then
			return {
				titleKey = "Feature.Moments.Title.EngagementNewComments",
				textKey = "Feature.Moments.Description.EngagementNewCommentsOneOther",
				args = { name = p3 }
			}
		end

		return {
			titleKey = "Feature.Moments.Title.EngagementNewComments",
			textKey = "Feature.Moments.Description.EngagementNewComments",
			args = {
				name = p3,
				count = callback(commenters - 1)
			}
		}
	elseif p2.kind == "reactionMilestone" then
		local milestone = p2.counts.milestone or 1

		if milestone <= 1 then
			return {
				titleKey = "Feature.Moments.Title.EngagementFirstReaction",
				textKey = "Feature.Moments.Description.EngagementFirstReaction",
				args = {}
			}
		end

		return {
			titleKey = "Feature.Moments.Title.EngagementReactionMilestone",
			textKey = "Feature.Moments.Description.EngagementReactionMilestone",
			args = { count = callback(milestone) }
		}
	else
		if p2.kind == "likes" then
			return {
				titleKey = "Feature.Moments.Title.EngagementFirstLike",
				textKey = "Feature.Moments.Description.EngagementFirstLike",
				args = {}
			}
		end

		if p2.kind == "rollup" then
			return selectDigestCopy(p2, callback)
		end

		return nil
	end
end

return selectEngagementToastCopy
