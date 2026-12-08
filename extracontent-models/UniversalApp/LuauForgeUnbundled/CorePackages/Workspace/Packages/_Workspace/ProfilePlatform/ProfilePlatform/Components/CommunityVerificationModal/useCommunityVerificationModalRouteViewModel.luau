local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/React")

local useDispatch = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RoactUtils").Hooks.RoactRodux.useDispatch
local useNavigationProps = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/RobloxAppNavigation").useNavigationProps
local getProfilePlatform = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Networking/getProfilePlatform")
local useProfileWrapperContext = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Contexts/useProfileWrapperContext")
local getAvailableCommunityComponents = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Hooks/getAvailableCommunityComponents")

require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Components/CommunityVerificationModal/CommunityVerificationModal")

local function useCommunityVerificationModalRouteViewModel()
	local v5 = useDispatch()
	local v6 = useProfileWrapperContext()
	local profileType = v6.profileType
	local profileId = v6.profileId

	local v7 = useNavigationProps(function(p2, p3)
		return { disabledReason = p3.disabledReason }
	end)

	local v8 = React.useCallback(function()
		v5(getProfilePlatform.API({
			profileType = profileType,
			profileId = profileId,
			components = getAvailableCommunityComponents(),
			includeComponentOrdering = true
		}))
	end, { v5, profileType, profileId })

	return { disabledReason = v7.disabledReason, onClose = v8 }
end

return useCommunityVerificationModalRouteViewModel
