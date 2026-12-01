local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/React")
local ixpServiceWrapper = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/IxpServiceWrapper").IXPServiceWrapper

local FStringTrustedFriendCandidatesSectionIxpLayer = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/Flags/FStringTrustedFriendCandidatesSectionIxpLayer")

local function useTrustedFriendCandidatesExposureLogging(p2)
	React.useEffect(function()
		if p2 then
			ixpServiceWrapper:LogFlagLinkedUserLayerExposure(FStringTrustedFriendCandidatesSectionIxpLayer)
		end
	end, { p2 })
end

return useTrustedFriendCandidatesExposureLogging
