local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local parent = FriendsLanding.Parent

local React = require(parent.React)
local IXPServiceWrapper = require(parent.IXPServiceWrapper)
local ixpServiceWrapper = IXPServiceWrapper.IXPServiceWrapper

local FStringTrustedFriendCandidatesSectionIxpLayer = require(FriendsLanding.Flags.FStringTrustedFriendCandidatesSectionIxpLayer)

local function useTrustedFriendCandidatesExposureLogging(flag: boolean?)
	React.useEffect(function()
		if flag then
			ixpServiceWrapper:LogFlagLinkedUserLayerExposure(FStringTrustedFriendCandidatesSectionIxpLayer)
		end
	end, { flag })
end

return useTrustedFriendCandidatesExposureLogging
