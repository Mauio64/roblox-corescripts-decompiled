local React = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedFriendCandidates/React")

local TrustedFriendCandidatesSectionView = require("@game/CorePackages/Workspace/Packages/_Index/TrustedFriendCandidates/TrustedFriendCandidates/Components/TrustedFriendCandidatesSection/TrustedFriendCandidatesSectionView")
local useTrustedFriendCandidatesSectionViewModel = require("@game/CorePackages/Workspace/Packages/_Index/TrustedFriendCandidates/TrustedFriendCandidates/Components/TrustedFriendCandidatesSection/useTrustedFriendCandidatesSectionViewModel")

local function TrustedFriendCandidatesSectionContainer(p2)
	local v5 = useTrustedFriendCandidatesSectionViewModel(p2)
	return React.createElement(TrustedFriendCandidatesSectionView, v5)
end

return TrustedFriendCandidatesSectionContainer
