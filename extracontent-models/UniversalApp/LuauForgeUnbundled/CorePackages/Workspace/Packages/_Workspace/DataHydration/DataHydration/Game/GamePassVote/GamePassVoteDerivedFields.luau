require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/Signals")

require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/Game/GamePassVote/GamePassVoteStoreTypes")
local VotesUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/Game/Votes/VotesUtils")

return {
	calculateDerivedField = function(p2, data, p3)
		if data == nil then
			return nil
		end

		if p2 == "total_up_votes" then
			return data.totalUpVotes
		elseif p2 == "total_down_votes" then
			return data.totalDownVotes
		elseif p2 == "user_vote" then
			return data.userVote
		elseif p2 == "rating_text" then
			return VotesUtils.getRatingDisplayText({
				upVotes = data.totalUpVotes,
				downVotes = data.totalDownVotes,
				rating = VotesUtils.calculateRating(data.totalUpVotes, data.totalDownVotes)
			})
		end

		return nil
	end
}
