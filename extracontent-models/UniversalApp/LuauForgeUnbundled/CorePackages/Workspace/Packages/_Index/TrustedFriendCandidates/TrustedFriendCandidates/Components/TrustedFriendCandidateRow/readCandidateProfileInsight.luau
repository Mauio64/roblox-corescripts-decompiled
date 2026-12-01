local profileInsightsStore = require("@game/CorePackages/Workspace/Packages/_Index/TrustedFriendCandidates/DataHydration/ProfileInsights").ProfileInsightsStore

local function readCandidateProfileInsight(p2)
	return profileInsightsStore.get().GetProfileInsight(p2, {
		rankingStrategy = "tf_candidates"
	})
end

return readCandidateProfileInsight
