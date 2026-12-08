local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/React")

local CommunityVerificationModal = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Components/CommunityVerificationModal/CommunityVerificationModal")
local useCommunityVerificationModalRouteViewModel = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Components/CommunityVerificationModal/useCommunityVerificationModalRouteViewModel")

return function()
	local v5 = useCommunityVerificationModalRouteViewModel()
	return React.createElement(CommunityVerificationModal, v5)
end
