local parent = script:FindFirstAncestor("Moments").Parent

require(parent.MomentsTypes)

local function selectDigestCopy(p, callback)
	local counts = p.counts

	if p.category == "commenter" then
		return {
			titleKey = "Feature.Moments.Title.EngagementLikedCommentsDigest",
			textKey = "Feature.Moments.Description.EngagementLikedCommentsDigest",
			args = {
				likedComments = callback(counts.likedComments or 0)
			}
		}
	end

	if p.category ~= "creator" then
		return nil
	end

	local comments = counts.comments or 0
	local milestone = counts.milestone or 0
	local v = milestone > 1
	local args = { comments = callback(comments), milestone = callback(milestone) }

	if (counts.moments or 1) <= 1 then
		return {
			titleKey = "Feature.Moments.Title.EngagementMomentDigest",
			textKey = comments == 1 and (v and "Feature.Moments.Description.EngagementOneCommentDigest" or "Feature.Moments.Description.EngagementOneCommentFirstReactionDigest") or not v and "Feature.Moments.Description.EngagementMomentFirstReactionDigest" or "Feature.Moments.Description.EngagementMomentDigest",
			args = args
		}
	end

	return {
		titleKey = "Feature.Moments.Title.EngagementMomentsDigest",
		textKey = (comments == 0 or comments == 1 and not v) and "Feature.Moments.Description.EngagementMomentsReactionsDigest" or comments == 1 and "Feature.Moments.Description.EngagementOneCommentDigest" or not v and "Feature.Moments.Description.EngagementMomentsCommentsDigest" or "Feature.Moments.Description.EngagementMomentsDigest",
		args = args
	}
end

local function selectEngagementToastCopy(p, name: string?, callback)
	if p.kind == "comments" then
		if name == nil then
			return nil
		end

		local commenters = p.counts.commenters or 1

		if commenters <= 1 then
			return {
				titleKey = "Feature.Moments.Title.EngagementNewComment",
				textKey = "Feature.Moments.Description.EngagementNewComment",
				args = { name = name }
			}
		end

		if commenters == 2 then
			return {
				titleKey = "Feature.Moments.Title.EngagementNewComments",
				textKey = "Feature.Moments.Description.EngagementNewCommentsOneOther",
				args = { name = name }
			}
		end

		return {
			titleKey = "Feature.Moments.Title.EngagementNewComments",
			textKey = "Feature.Moments.Description.EngagementNewComments",
			args = {
				name = name,
				count = callback(commenters - 1)
			}
		}
	elseif p.kind == "reactionMilestone" then
		local milestone = p.counts.milestone or 1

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
		if p.kind == "likes" then
			return {
				titleKey = "Feature.Moments.Title.EngagementFirstLike",
				textKey = "Feature.Moments.Description.EngagementFirstLike",
				args = {}
			}
		end

		if p.kind == "rollup" then
			return selectDigestCopy(p, callback)
		end

		return nil
	end
end

return selectEngagementToastCopy
