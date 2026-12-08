local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local parent = ProfilePlatform.Parent
local React = require(parent.React)

local RoactUtils = require(parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local RobloxAppNavigation = require(parent.RobloxAppNavigation)
local useNavigationProps = RobloxAppNavigation.useNavigationProps
local getProfilePlatform = require(ProfilePlatform.Networking.getProfilePlatform)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local getAvailableCommunityComponents = require(ProfilePlatform.Hooks.getAvailableCommunityComponents)

require(script.Parent.CommunityVerificationModal)

local function useCommunityVerificationModalRouteViewModel()
	local v = useDispatch()
	local v2 = useProfileWrapperContext()
	local profileType = v2.profileType
	local profileId = v2.profileId

	local v3 = useNavigationProps(function(_, p)
		return { disabledReason = p.disabledReason }
	end)

	local onClose = React.useCallback(function()
		v(getProfilePlatform.API({
			profileType = profileType,
			profileId = profileId,
			components = getAvailableCommunityComponents(),
			includeComponentOrdering = true
		}))
	end, { v, profileType, profileId })

	return { disabledReason = v3.disabledReason, onClose = onClose }
end

return useCommunityVerificationModalRouteViewModel
