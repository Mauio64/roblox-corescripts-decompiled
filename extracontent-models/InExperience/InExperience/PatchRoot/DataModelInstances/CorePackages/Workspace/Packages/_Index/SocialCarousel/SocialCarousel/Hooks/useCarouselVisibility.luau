local parent = script:FindFirstAncestor("SocialCarousel").Parent

local React = require(parent.React)
local RobloxAppHooks = require(parent.RobloxAppHooks)
local Navigation = require(parent.Navigation)
local useNavigationFocus = Navigation.useNavigationFocus

local SharedFlags = require(parent.SharedFlags)
local FFlagEnableOnScreenAPIIntegration = SharedFlags.FFlagEnableOnScreenAPIIntegration
local useIsRouteOnScreen

if FFlagEnableOnScreenAPIIntegration then
	local RobloxAppNavigation = require(parent.RobloxAppNavigation)
	useIsRouteOnScreen = RobloxAppNavigation.useIsRouteOnScreen
else
	useIsRouteOnScreen = nil
end

local useScreenSize = RobloxAppHooks.useScreenSize

local function useCarouselVisibility(flag: boolean, p)
	local v

	if FFlagEnableOnScreenAPIIntegration then
		v = useIsRouteOnScreen()
	else
		v = useNavigationFocus()
	end

	local v2 = useScreenSize()

	return React.useCallback(function(): boolean
		if not (flag and v) then
			return false
		end

		local current

		if p then
			current = p.current
		end

		if not current then
			return false
		end

		local y = current.AbsolutePosition.Y
		return y + current.AbsoluteSize.Y > 0 and y < v2.Y
	end, { p, flag, v, v2 })
end

return useCarouselVisibility
