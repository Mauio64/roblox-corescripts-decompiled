local parent = script:FindFirstAncestor("TrustedFriendCandidates").Parent
local React = require(parent.React)

local TrustedFriendCandidatesSectionView = require(script.Parent.TrustedFriendCandidatesSectionView)
local useTrustedFriendCandidatesSectionViewModel = require(script.Parent.useTrustedFriendCandidatesSectionViewModel)

local function TrustedFriendCandidatesSectionContainer(p)
	local v = useTrustedFriendCandidatesSectionViewModel(p)
	return React.createElement(TrustedFriendCandidatesSectionView, v)
end

return TrustedFriendCandidatesSectionContainer
