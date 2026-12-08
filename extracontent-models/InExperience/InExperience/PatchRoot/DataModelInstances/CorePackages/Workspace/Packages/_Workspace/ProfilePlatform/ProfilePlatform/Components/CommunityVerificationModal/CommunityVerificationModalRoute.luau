local parent = script:FindFirstAncestor("ProfilePlatform").Parent
local React = require(parent.React)

local CommunityVerificationModal = require(script.Parent.CommunityVerificationModal)
local useCommunityVerificationModalRouteViewModel = require(script.Parent.useCommunityVerificationModalRouteViewModel)

return function()
	local v = useCommunityVerificationModalRouteViewModel()
	return React.createElement(CommunityVerificationModal, v)
end
