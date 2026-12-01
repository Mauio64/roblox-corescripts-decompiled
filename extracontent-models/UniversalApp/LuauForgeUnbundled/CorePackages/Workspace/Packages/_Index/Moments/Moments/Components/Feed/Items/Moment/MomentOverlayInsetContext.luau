local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")

local FFlagMomentsHideNavBarOnScroll = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsHideNavBarOnScroll")

local context = React.createContext(0)

local v5 = if FFlagMomentsHideNavBarOnScroll then React.createContext(nil) else nil

return {
	Context = context,
	RatioContext = v5,
	useMomentOverlayInset = function()
		return React.useContext(context)
	end,
	useMomentOverlayInsetRatio = function()
		if v5 == nil then
			return nil
		end

		return React.useContext(v5)
	end,
	mapSlidingInsetPadding = function(object, p2, p3)
		return object:map(function(p4)
			return UDim.new(0, p3 + math.round(p2 * p4))
		end)
	end
}
