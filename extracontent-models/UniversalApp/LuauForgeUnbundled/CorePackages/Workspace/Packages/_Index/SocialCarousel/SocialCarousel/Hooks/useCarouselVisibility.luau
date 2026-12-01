local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/React")
local RobloxAppHooks = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/RobloxAppHooks")
local useNavigationFocus = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/Navigation").useNavigationFocus

local fFlagEnableOnScreenAPIIntegration = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SharedFlags").FFlagEnableOnScreenAPIIntegration

local useIsRouteOnScreen = if fFlagEnableOnScreenAPIIntegration then require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/RobloxAppNavigation").useIsRouteOnScreen else nil

local useScreenSize = RobloxAppHooks.useScreenSize

local function useCarouselVisibility(p2, p3)
	local v5 = if fFlagEnableOnScreenAPIIntegration then useIsRouteOnScreen() else useNavigationFocus()
	local v6 = useScreenSize()

	return React.useCallback(function(): boolean
		if not (p2 and v5) then
			return false
		end

		local current = if p3 then p3.current else nil

		if not current then
			return false
		end

		local y = current.AbsolutePosition.Y
		return y + current.AbsoluteSize.Y > 0 and y < v6.Y
	end, { p3, p2, v5, v6 })
end

return useCarouselVisibility
