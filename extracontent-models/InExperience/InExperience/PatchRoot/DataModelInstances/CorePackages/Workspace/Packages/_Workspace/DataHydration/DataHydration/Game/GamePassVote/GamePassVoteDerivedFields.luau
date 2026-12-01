local DataHydration = script:FindFirstAncestor("DataHydration")
local parent = DataHydration.Parent

require(parent.Signals)

require(script.Parent.GamePassVoteStoreTypes)
local VotesUtils = require(DataHydration.Game.Votes.VotesUtils)

return {
	calculateDerivedField = function(p: string, data, _)
		if data == nil then
			return nil
		end

		if p == "total_up_votes" then
			return data.totalUpVotes
		elseif p == "total_down_votes" then
			return data.totalDownVotes
		elseif p == "user_vote" then
			return data.userVote
		elseif p == "rating_text" then
			return VotesUtils.getRatingDisplayText({
				upVotes = data.totalUpVotes,
				downVotes = data.totalDownVotes,
				rating = VotesUtils.calculateRating(data.totalUpVotes, data.totalDownVotes)
			})
		end

		return nil
	end
}
