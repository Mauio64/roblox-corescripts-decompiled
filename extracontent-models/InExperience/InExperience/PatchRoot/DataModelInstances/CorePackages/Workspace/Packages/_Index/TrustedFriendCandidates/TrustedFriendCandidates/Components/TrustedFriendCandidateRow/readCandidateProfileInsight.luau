local parent = script:FindFirstAncestor("TrustedFriendCandidates").Parent

local ProfileInsights = require(parent.DataHydration.ProfileInsights)
local ProfileInsightsStore = ProfileInsights.ProfileInsightsStore

local function readCandidateProfileInsight(p: string)
	return ProfileInsightsStore.get().GetProfileInsight(p, { rankingStrategy = "tf_candidates" })
end

return readCandidateProfileInsight
